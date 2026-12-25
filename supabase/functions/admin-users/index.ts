import "jsr:@supabase/functions-js/edge-runtime.d.ts";
import { createClient } from "npm:@supabase/supabase-js@2";

const cors = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), { status, headers: { ...cors, "Content-Type": "application/json" } });

Deno.serve(async (req: Request) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });
  if (req.method !== "POST") return json({ error: "Method not allowed" }, 405);

  try {
    const url = Deno.env.get("SUPABASE_URL")!;
    const anonKey = Deno.env.get("SUPABASE_ANON_KEY") || Deno.env.get("SUPABASE_PUBLISHABLE_KEY")!;
    const secretKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") || Deno.env.get("SUPABASE_SECRET_KEY");
    if (!url || !anonKey || !secretKey) return json({ error: "Faltan secretos de Supabase en la Edge Function." }, 500);

    const authHeader = req.headers.get("Authorization");
    if (!authHeader) return json({ error: "No autorizado." }, 401);
    const authClient = createClient(url, anonKey, { global: { headers: { Authorization: authHeader } } });
    const { data: authData, error: authError } = await authClient.auth.getUser();
    if (authError || !authData.user) return json({ error: "Sesión no válida." }, 401);

    const admin = createClient(url, secretKey, { auth: { autoRefreshToken: false, persistSession: false } });
    const body = await req.json();
    const action = String(body.action || "");
    const targetId = String(body.userId || "");
    if (action === "get_my_messages") {
      const {data:messages,error}=await admin.from("player_messages").select("id,sent_by,message,created_at,read_at").eq("user_id",authData.user.id).order("created_at",{ascending:true}).limit(100);
      if(error)throw error;
      const senderIds=[...new Set((messages||[]).map(m=>m.sent_by).filter(Boolean))];
      const {data:senders,error:sendersError}=senderIds.length?await admin.from("profiles").select("id,username").in("id",senderIds):{data:[],error:null};
      if(sendersError)throw sendersError;
      const names=new Map((senders||[]).map(p=>[p.id,p.username==="PMS"?"El Creador":p.username]));
      return json({messages:(messages||[]).map(m=>({...m,author_name:m.sent_by?(names.get(m.sent_by)||"Administrador"):null}))});
    }
    const { data: actor, error: actorError } = await admin.from("profiles").select("role,username").eq("id", authData.user.id).single();
    if (actorError || !actor || !["admin","central_admin"].includes(actor.role)) return json({ error: "Solo ADMIN y ADMIN CENTRAL pueden acceder." }, 403);
    const isCentral = actor.role === "central_admin";
    const audit = async (name: string, details: Record<string, unknown> = {}) => {
      await admin.from("admin_audit").insert({ actor_id: authData.user.id, target_id: targetId || null, action: name, details });
    };
    if (action === "get_me") return json({role:actor.role,username:actor.username});

    if (action === "get_cosmetic_catalog") {
      const {data,error}=await admin.from("cosmetic_catalog").select("item_id,kind,name,price,preview").order("kind").order("price");
      if(error)throw error;
      return json({items:data||[]});
    }
    if (action === "set_devils") {
      if (!isCentral) return json({error:"Solo ADMIN CENTRAL puede modificar devils."},403);
      const amount=Number(body.amount);
      if(!Number.isSafeInteger(amount)||amount<0||amount>1000000000)return json({error:"Introduce una cantidad entera entre 0 y 1.000.000.000."},400);
      const {data:target,error:targetError}=await admin.from("profiles").select("username").eq("id",targetId).single();
      if(targetError)throw targetError;
      const {error}=await admin.from("profiles").update({devils:amount,updated_at:new Date().toISOString()}).eq("id",targetId);
      if(error)throw error;
      await audit("set_devils",{username:target.username,amount});
      return json({success:true,amount,username:target.username});
    }
    if (action === "grant_cosmetic" || action === "revoke_cosmetic") {
      if (!isCentral) return json({error:"Solo ADMIN CENTRAL puede gestionar cosméticos."},403);
      const itemId=String(body.itemId||"");
      const {data:item,error:itemError}=await admin.from("cosmetic_catalog").select("item_id,kind").eq("item_id",itemId).maybeSingle();
      if(itemError)throw itemError;
      if(!item)return json({error:"Cosmético no válido."},400);
      const {data:target,error:targetError}=await admin.from("profiles").select("username,owned_cosmetics").eq("id",targetId).single();
      if(targetError)throw targetError;
      const owned=Array.isArray(target.owned_cosmetics)?target.owned_cosmetics:[];
      const next=action==="grant_cosmetic"?(owned.includes(itemId)?owned:[...owned,itemId]):owned.filter(x=>x!==itemId);
      const patch:any={owned_cosmetics:next,updated_at:new Date().toISOString()};
      if(action==="revoke_cosmetic" && item.kind==="skin") {
        const {data:profile}=await admin.from("profiles").select("equipped_skin").eq("id",targetId).single();
        if(profile?.equipped_skin===itemId.split(":")[1])patch.equipped_skin="default";
      }
      if(action==="revoke_cosmetic" && item.kind==="background") {
        const {data:profile}=await admin.from("profiles").select("equipped_background").eq("id",targetId).single();
        if(profile?.equipped_background===itemId.split(":")[1])patch.equipped_background="default";
      }
      const {error}=await admin.from("profiles").update(patch).eq("id",targetId);
      if(error)throw error;
      await audit(action,{username:target.username,itemId});
      return json({success:true,owned:next});
    }
    if (action === "set_cosmetic_price") {
      if (!isCentral) return json({error:"Solo ADMIN CENTRAL puede cambiar precios."},403);
      const itemId=String(body.itemId||""),price=Number(body.price);
      if(!Number.isSafeInteger(price)||price<0||price>1000000)return json({error:"El precio debe ser un entero entre 0 y 1.000.000."},400);
      const {data:item,error:itemError}=await admin.from("cosmetic_catalog").select("item_id").eq("item_id",itemId).maybeSingle();
      if(itemError)throw itemError;
      if(!item)return json({error:"Cosmético no válido."},400);
      const {error}=await admin.from("cosmetic_catalog").update({price}).eq("item_id",itemId);
      if(error)throw error;
      await audit("set_cosmetic_price",{itemId,price});
      return json({success:true,itemId,price});
    }

    if (action === "create_admin") {
      if (!isCentral) return json({error:"Solo ADMIN CENTRAL puede crear administradores."},403);
      const username=String(body.username||"").trim(), password=String(body.password||""), role=String(body.role||"");
      if(!/^[a-zA-Z0-9_-]{2,16}$/.test(username)) return json({error:"Usuario inválido: usa 2–16 letras, números, guion o guion bajo."},400);
      if(password.length<8) return json({error:"La contraseña debe tener al menos 8 caracteres."},400);
      if(!["admin","central_admin"].includes(role)) return json({error:"Elige ADMIN o ADMIN CENTRAL."},400);
      if(username.toLowerCase()==="pms") return json({error:"PMS está reservado."},400);
      const bytes=new TextEncoder().encode(username.toLowerCase());
      const alias="u-"+Array.from(bytes,b=>b.toString(16).padStart(2,"0")).join("")+"@players.devilchess.app";
      const {data:created,error:createError}=await admin.auth.admin.createUser({email:alias,password,email_confirm:true,user_metadata:{username}});
      if(createError) throw createError;
      const {error:roleError}=await admin.from("profiles").update({username,role,updated_at:new Date().toISOString()}).eq("id",created.user.id);
      if(roleError){await admin.auth.admin.deleteUser(created.user.id);throw roleError;}
      await admin.from("admin_audit").insert({actor_id:authData.user.id,target_id:created.user.id,action:"create_admin",details:{username,role}});
      return json({success:true,username,role,loginId:"ADMIN_DC_"+username});
    }
    if (action === "dashboard_stats") {
      const [{count:users},{count:attempts},{count:progress}] = await Promise.all([
        admin.from("profiles").select("*",{count:"exact",head:true}),
        admin.from("attempts").select("*",{count:"exact",head:true}),
        admin.from("progress_entries").select("*",{count:"exact",head:true})
      ]);
      return json({users:users||0,attempts:attempts||0,progress:progress||0});
    }
    if (action === "list_audit") {
      if (!isCentral) return json({error:"Solo ADMIN CENTRAL puede consultar la auditoría."},403);
      const {data,error}=await admin.from("admin_audit").select("*").order("created_at",{ascending:false}).limit(500);
      if(error)throw error;
      return json({audit:data||[]});
    }

    if (action === "list_users") {
      if (!["admin","central_admin"].includes(actor.role)) return json({error:"No tienes permiso para consultar las cuentas."},403);
      const [{ data: authUsers, error: usersError }, { data: profiles, error: profilesError }, { count: totalAttempts, error: attemptsError }] = await Promise.all([
        admin.auth.admin.listUsers({ page: 1, perPage: 1000 }),
        admin.from("profiles").select("*").order("created_at", { ascending: false }),
        admin.from("attempts").select("*", {count:"exact",head:true}),
      ]);
      if (usersError || profilesError || attemptsError) throw usersError || profilesError || attemptsError;
      const rows = profiles || [];
      const users = authUsers.users.map((u) => {
        const profile = rows.find((p) => p.id === u.id);
        return {
          id: u.id, email: u.email, created_at: u.created_at, last_sign_in_at: u.last_sign_in_at,
          email_confirmed_at: u.email_confirmed_at, banned_until: u.banned_until,
          username: profile?.username || u.user_metadata?.username || "Sin perfil",
          role: profile?.role || "player", last_seen: profile?.last_seen,
          current_piece: profile?.current_piece, current_level: profile?.current_level,
          current_diff: profile?.current_diff, is_banned: Boolean(profile?.is_banned), devils: profile?.devils || 0,
          attempts: null, deaths: null,
        };
      });
      // Los ADMIN normales no pueden consultar cuentas de ADMIN CENTRAL.
      const visibleUsers = isCentral ? users : users.filter((u) => u.role !== "central_admin");
      return json({ users: visibleUsers, totalAttempts: totalAttempts || 0 });
    }

    if (action === "delete_world_record") {
      if (!isCentral) return json({error:"Solo ADMIN CENTRAL puede borrar registros del ranking."},403);
      const recordId=Number(body.recordId);
      if(!Number.isSafeInteger(recordId)||recordId<=0)return json({error:"Identificador de registro no válido."},400);
      const {data:deleted,error}=await admin.from("world_records").delete().eq("id",recordId).select("id").maybeSingle();
      if(error)throw error;
      if(!deleted)return json({error:"Ese registro ya no existe."},404);
      await audit("delete_world_record",{recordId});
      return json({success:true,recordId});
    }

    if (!targetId && action !== "set_admin_by_username") return json({ error: "Falta el identificador de la cuenta." }, 400);

    if (action === "get_user") {
      if (!["admin","central_admin"].includes(actor.role)) return json({error:"No tienes permiso para consultar fichas."},403);
      const [{ data: userData, error: userError }, { data: profile, error: profileError }, { data: attempts, error: attemptsError }, { data: auditRows }, { data: messages, error: messagesError }] = await Promise.all([
        admin.auth.admin.getUserById(targetId),
        admin.from("profiles").select("*").eq("id", targetId).single(),
        admin.from("attempts").select("*").eq("user_id", targetId).order("created_at", { ascending: false }).limit(10000),
        admin.from("admin_audit").select("*").eq("target_id", targetId).order("created_at", { ascending: false }).limit(100),
        admin.from("player_messages").select("id,sent_by,message,created_at,read_at").eq("user_id", targetId).order("created_at", { ascending: true }).limit(100),
      ]);
      if (userError || profileError || attemptsError || messagesError) throw userError || profileError || attemptsError || messagesError;
      if (!isCentral && profile.role === "central_admin") {
        return json({ error: "Los ADMIN normales no pueden consultar cuentas de ADMIN CENTRAL." }, 403);
      }
      let visibleAuditRows = auditRows || [];
      let visibleMessages = messages || [];
      if (!isCentral) {
        const { data: centralProfiles, error: centralProfilesError } = await admin.from("profiles").select("id").eq("role", "central_admin");
        if (centralProfilesError) throw centralProfilesError;
        const centralIds = new Set((centralProfiles || []).map((p) => p.id));
        visibleAuditRows = visibleAuditRows.filter((a) => !centralIds.has(a.actor_id));
        visibleMessages = visibleMessages.filter((m) => !m.sent_by || !centralIds.has(m.sent_by));
      }
      const list = attempts || [];
      const senderIds=[...new Set(visibleMessages.map(m=>m.sent_by).filter(Boolean))];
      const {data:senders,error:sendersError}=senderIds.length?await admin.from("profiles").select("id,username").in("id",senderIds):{data:[],error:null};
      if(sendersError)throw sendersError;
      const senderNames=new Map((senders||[]).map(p=>[p.id,p.username==="PMS"?"El Creador":p.username]));
      const namedMessages=visibleMessages.map(m=>({...m,author_name:m.sent_by?(senderNames.get(m.sent_by)||"Administrador"):null}));
      return json({
        user: {
          id: userData.user.id, email: userData.user.email, created_at: userData.user.created_at,
          last_sign_in_at: userData.user.last_sign_in_at, email_confirmed_at: userData.user.email_confirmed_at,
          banned_until: userData.user.banned_until,
        },
        profile, attempts: list, audit: visibleAuditRows, messages: namedMessages,
        stats: {
          total: list.length, deaths: list.reduce((n, a) => n + Number(a.deaths || 0), 0),
          bestTime: list.length ? Math.min(...list.map((a) => Number(a.time_seconds))) : null,
          pieces: [...new Set(list.map((a) => a.piece))],
          maxLevel: list.reduce((n, a) => Math.max(n, Number(a.level || 0)), 0),
        },
      });
    }

    if (action === "set_admin_by_username") {
      if (!isCentral) return json({error:"Solo ADMIN CENTRAL puede asignar rangos."},403);
      const username=String(body.username||"").trim();
      const password=String(body.password||"");
      const role=String(body.role||"");
      if(!/^[a-zA-Z0-9_-]{2,16}$/.test(username))return json({error:"Escribe un nombre de usuario válido."},400);
      if(username.toLowerCase()==="pms")return json({error:"La cuenta PMS está protegida."},403);
      if(!["admin","central_admin","privileged"].includes(role))return json({error:"Selecciona ADMIN, ADMIN CENTRAL o PRIVILEGIADO."},400);
      if(role!=="privileged" && password.length<8)return json({error:"La contraseña debe tener al menos 8 caracteres para un administrador."},400);
      const {data:target,error:targetError}=await admin.from("profiles").select("id,username,role").ilike("username",username).maybeSingle();
      if(targetError)throw targetError;
      if(!target)return json({error:"No existe una cuenta registrada con ese usuario. Comprueba el nombre."},404);
      // Actualiza el rango usando la sesión autenticada de PMS para que el trigger
      // protect_profile_role() pueda verificar is_central_admin(). La clave secreta
      // de servidor no representa auth.uid() y el trigger la rechaza.
      const {error:profileUpdateError}=await authClient.from("profiles").update({role,updated_at:new Date().toISOString()}).eq("id",target.id);
      if(profileUpdateError)throw profileUpdateError;
      if(role!=="privileged"){
        const {error:authUpdateError}=await admin.auth.admin.updateUserById(target.id,{password});
        if(authUpdateError){
          await authClient.from("profiles").update({role:target.role,updated_at:new Date().toISOString()}).eq("id",target.id);
          throw authUpdateError;
        }
      }
      await admin.from("admin_audit").insert({actor_id:authData.user.id,target_id:target.id,action:"set_admin_by_username",details:{username:target.username,role,passwordChanged:true}});
      return json({success:true,role,username:target.username,loginId:"ADMIN_DC_"+target.username});
    }
    if (action === "set_admin_credentials") {
      if (!isCentral) return json({error:"Solo ADMIN CENTRAL puede asignar rangos."},403);
      const role=String(body.role||"");
      const password=String(body.password||"");
      if(!["admin","central_admin"].includes(role))return json({error:"Selecciona ADMIN o ADMIN CENTRAL."},400);
      if(password.length<8)return json({error:"La contraseña debe tener al menos 8 caracteres."},400);
      const {data:target,error:targetError}=await admin.from("profiles").select("role,username").eq("id",targetId).single();
      if(targetError)throw targetError;
      if(target.username==="PMS")return json({error:"La cuenta PMS está protegida."},403);
      const {error:authUpdateError}=await admin.auth.admin.updateUserById(targetId,{password});
      if(authUpdateError)throw authUpdateError;
      const {error:profileUpdateError}=await admin.from("profiles").update({role,updated_at:new Date().toISOString()}).eq("id",targetId);
      if(profileUpdateError)throw profileUpdateError;
      await audit("set_admin_credentials",{role,username:target.username,passwordChanged:true});
      return json({success:true,role,username:target.username,loginId:"ADMIN_DC_"+target.username});
    }
    if (action === "set_role") {
      if (!isCentral) return json({error:"Solo PMS puede asignar rangos."},403);
      const role = ["player","admin","privileged","central_admin"].includes(body.role) ? body.role : "player";
      const {data:target,error:targetError}=await admin.from("profiles").select("id,role,username").eq("id",targetId).maybeSingle();
      if(targetError)throw targetError;
      if(!target)return json({error:"No se encontró la cuenta."},404);
      if(target.username==="PMS")return json({error:"PMS está protegido."},403);
      // Usar el JWT del ADMIN CENTRAL: el trigger protect_profile_role()
      // valida auth.uid() y rechaza cambios hechos con service_role.
      const {error:roleError}=await authClient.from("profiles").update({role,updated_at:new Date().toISOString()}).eq("id",targetId);
      if(roleError)throw roleError;
      const {data:updated,error:verifyError}=await admin.from("profiles").select("role").eq("id",targetId).single();
      if(verifyError)throw verifyError;
      if(updated.role!==role)return json({error:"No se pudo confirmar el cambio de rango."},500);
      await audit("set_role", { username:target.username, previousRole:target.role, role });
      return json({success:true,role,username:target.username});
    }

    if (action === "ban" || action === "unban") {
      if (!isCentral) return json({error:"Solo ADMIN CENTRAL puede gestionar cuentas."},403);
      const banned = action === "ban";
      const { error: authUpdateError } = await admin.auth.admin.updateUserById(targetId, {
        ban_duration: banned ? "876000h" : "none",
      });
      if (authUpdateError) throw authUpdateError;
      const { error } = await admin.from("profiles").update({ is_banned: banned, updated_at: new Date().toISOString() }).eq("id", targetId);
      if (error) throw error;
      await audit(action);
      return json({ success: true });
    }

    if (action === "edit_profile") {
      if (!isCentral) return json({error:"Solo ADMIN CENTRAL puede gestionar cuentas."},403);
      const username = String(body.username || "").trim();
      if (!/^[a-zA-Z0-9_-]{2,16}$/.test(username)) return json({ error: "El nombre debe tener 2–16 caracteres: letras, números, guion o guion bajo." }, 400);
      const { data: oldProfile, error: oldProfileError } = await admin.from("profiles").select("username").eq("id", targetId).single();
      if (oldProfileError) throw oldProfileError;
      const { error: profileEditError } = await admin.from("profiles").update({ username, updated_at: new Date().toISOString() }).eq("id", targetId);
      if (profileEditError) throw profileEditError;
      const bytes = new TextEncoder().encode(username.toLowerCase());
      const alias = "u-" + Array.from(bytes, (b) => b.toString(16).padStart(2, "0")).join("") + "@players.devilchess.app";
      const { error: authEditError } = await admin.auth.admin.updateUserById(targetId, { email: alias, email_confirm: true });
      if (authEditError) {
        await admin.from("profiles").update({ username: oldProfile.username, updated_at: new Date().toISOString() }).eq("id", targetId);
        throw authEditError;
      }
      await audit("edit_profile", { username });
      return json({ success: true });
    }

    if (action === "send_message") {
      if (!isCentral) return json({error:"Solo ADMIN CENTRAL puede gestionar cuentas."},403);
      const message = String(body.message || "").trim();
      if (!message || message.length > 2000) return json({ error: "El mensaje debe tener entre 1 y 2000 caracteres." }, 400);
      const { error } = await admin.from("player_messages").insert({ user_id: targetId, sent_by: authData.user.id, message });
      if (error) throw error;
      await audit("send_message", { length: message.length });
      return json({ success: true });
    }

    if (action === "reset_password") {
      if (!isCentral) return json({error:"Solo ADMIN CENTRAL puede gestionar cuentas."},403);
      const { data: target, error: targetError } = await admin.auth.admin.getUserById(targetId);
      if (targetError || !target.user.email) throw targetError || new Error("La cuenta no tiene correo asociado.");
      const { data, error } = await admin.auth.admin.generateLink({ type: "recovery", email: target.user.email });
      if (error) throw error;
      await audit("reset_password_link", {});
      return json({ success: true, action_link: data.properties?.action_link || null });
    }

    if (action === "delete_user") {
      if (!isCentral) return json({error:"Solo ADMIN CENTRAL puede gestionar cuentas."},403);
      const {data:target}=await admin.from("profiles").select("role,username").eq("id",targetId).maybeSingle();
      if(target?.role==="central_admin"||target?.username==="PMS")return json({error:"No se puede eliminar PMS."},403);
      if (targetId === authData.user.id) return json({ error: "No puedes borrar tu propia cuenta desde esta sesión." }, 400);
      await audit("delete_user", {});
      const { error } = await admin.auth.admin.deleteUser(targetId);
      if (error) throw error;
      return json({ success: true });
    }

    return json({ error: "Acción desconocida." }, 400);
  } catch (error) {
    return json({ error: error instanceof Error ? error.message : "Error interno." }, 500);
  }
});