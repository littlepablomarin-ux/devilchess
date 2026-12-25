# DEVIL CHESS — Supabase

Proyecto conectado: `devilchess1234` (Frankfurt, Europa).

## Archivos
- `supabase-config.js`: URL y clave publicable del proyecto (segura para el navegador con RLS).
- `supabase/schema.sql`: tablas, políticas RLS, perfiles y código de invitación de administrador.
- `index.html`: registro e inicio de sesión en Supabase, guardado de intentos y nivel actual.
- `admin.html`: dashboard privada y editor de entradas de progreso.

## Configuración necesaria en Supabase
En **Authentication → Providers → Email**, desactiva **Confirm email** para que el registro con alias interno funcione sin pedir un correo real. El juego convierte cada nombre (2–16 caracteres ASCII: letras, números, guion o guion bajo) en un alias interno; los jugadores solo ven usuario y contraseña. Usa contraseñas de al menos 8 caracteres.

## Código de administrador
El código de un solo uso se valida mediante `redeem_admin_code`. Solo se almacena su hash SHA-256 en una tabla con RLS y sin acceso directo desde el navegador. La función consume el código y asigna el rol admin a la cuenta autenticada. Nunca compartas el código en el repositorio ni en capturas públicas.

## Dashboard
Abre `https://littlepablomarin-ux.github.io/devilchess/admin.html`. Inicia sesión con el mismo usuario y contraseña que usaste en el juego. La dashboard consulta perfiles, fechas de alta, última actividad, pieza/nivel actual, intentos, tiempos y muertes. El editor permite crear, modificar y borrar entradas de progreso.

## Privacidad y seguridad
Solo se guardan datos necesarios para el juego. No se registra GPS ni ubicación física. RLS limita la lectura de jugadores e intentos a cada usuario y a administradores. La clave `service_role` nunca debe incluirse en HTML, JavaScript público o GitHub.

## Cuentas antiguas
Las cuentas creadas antes de esta conexión se guardaban solo en el navegador. Crea una cuenta nueva en el sistema conectado; si hay datos locales con el mismo nombre en ese navegador, el juego intenta importar sus intentos al crear la cuenta.