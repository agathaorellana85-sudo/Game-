# Publicar para que Jenn juegue (desde una computadora)
## A. Solo jugar (sin mensajes)
1. Pon index.html en una carpeta llamada juego.
2. Arrastra la carpeta a https://app.netlify.com/drop
3. Crea la cuenta gratis y reclama el sitio ("claim") para que no caduque. Ese enlace es el de Jenn.
## B. Con código, mensajes y guardado compartido
1. En supabase.com crea un proyecto.
2. Authentication > Users > Add user (marca Auto Confirm): april@example.com con tu contraseña, y jenn@example.com con el código de Jenn. Usa 8 caracteres o más.
3. En Authentication desactiva los registros nuevos (Allow new users to sign up).
4. SQL Editor: pega todo supabase.sql y pulsa Run.
5. Carta (opcional): Table Editor > letter > Insert row, id 1, body = tu carta.
6. Copia Project URL y la clave pública (anon o publishable). Abre index.html con el Bloc de notas, busca SB_URL y SB_KEY y pégalas entre las comillas. NUNCA la clave secreta.
7. Vuelve a arrastrar la carpeta a tu sitio de Netlify (Deploys).
## Problemas
- No entra: revisa correos, contraseña y Auto Confirm.
- Error al ejecutar SQL con profiles vacío: los usuarios se crean antes del SQL.
- Actualizar el juego: sube el index.html nuevo con tus dos datos; el progreso queda en Supabase.
