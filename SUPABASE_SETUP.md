# DEVIL CHESS — conectar Supabase

El juego actual guarda usuarios y partidas en el almacenamiento local del navegador. La dashboard global necesita que el juego y la página admin usen el mismo proyecto Supabase. Los archivos de esta carpeta preparan la base de datos y la interfaz, pero no se deben considerar activados hasta completar estos pasos.

## 1. Crear y conectar el proyecto
1. Crea un proyecto en https://supabase.com/.
2. En **Project Settings → API** copia la Project URL y la publishable/anon key.
3. Edita `supabase-config.js` y sustituye los dos textos `PEGA_AQUI...`.
4. No copies nunca la `service_role` key al navegador ni a GitHub.

## 2. Crear tablas y permisos
1. Abre **SQL Editor** en Supabase.
2. Pega y ejecuta todo el contenido de `supabase/schema.sql`.

## 3. Crear la cuenta de administrador
1. En **Authentication → Users**, crea tu usuario con el correo y una contraseña que solo tú conozcas.
2. Copia el UUID de ese usuario.
3. Ejecuta en SQL Editor, sustituyendo el UUID:

```sql
update public.profiles
set role = 'admin'
where id = 'PEGA-AQUI-EL-UUID';
```

4. Comprueba que la consulta actualizó exactamente una fila.

## 4. Importante: sincronización del juego
La página admin puede autenticarse y leer perfiles, intentos y progreso cuando el proyecto esté conectado. El juego todavía usa su sistema local antiguo; hay que migrar el registro/inicio de sesión y el guardado de partidas a Supabase antes de que aparezcan usuarios reales y estadísticas globales. No borres los datos locales hasta terminar esa migración.

## Privacidad
La dashboard solo debe mostrar datos de juego: nombre de usuario, fecha de alta, última actividad, pieza/nivel actual, tiempos y muertes. No se recopila GPS ni ubicación física. Las políticas RLS restringen la lectura global a administradores.
