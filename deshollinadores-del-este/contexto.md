# Contexto — Web Deshollinadores del Este

## Qué es
Landing estática (un solo `index.html`, sin dependencias ni build) para "Deshollinadores del Este" (Uruguay, zona Este).
Datos del negocio (de su perfil): limpieza de estufas, mantenimiento de parrilleros, chisperos a medida, limpieza de ductos de ventilación. Tel/WhatsApp 091 773 933 (wa.me/59891773933).
La carpeta vive dentro del repo `hectoruy/dsh-locale-es` (repo ajeno al sitio) en el branch `ccr-e183a506-04mkfl`, PR #1 (draft).

## Estado
- Sitio terminado y probado en local con Playwright (1366px y 390px): sin errores consola/red, sin scroll horizontal, formulario → WhatsApp verificado.
- Zona de trabajo listada (Maldonado, Punta del Este, San Carlos, La Barra, Manantiales, José Ignacio, Piriápolis, Pan de Azúcar) es una suposición: confirmar con el cliente.
- Vercel: equipo `mia-2389` (team_R9TGLvrjt7nZtA7EZKXwo3aT), proyecto `deshollinadores-del-este` (prj_ceHOMmyECyBKfH3jzCOdBmy08jsR), dominio `deshollinadores-del-este.vercel.app`.
- **Publicado en producción: https://deshollinadores-del-este.vercel.app** (deploy dpl_7cgPTXQZsy6raS4aLmrDZSgbV5BP, READY). Protección de Vercel (SSO) desactivada para que sea público.
- Cómo se despliega: la cuenta de Vercel NO tiene GitHub conectado, así que el deploy se crea por API (MCP `create_deployment`) subiendo solo `deploy-vercel/build.sh` + `deploy-vercel/vercel.json`. Settings del proyecto: rootDirectory null, installCommand "", buildCommand `bash build.sh`, outputDirectory `public`.
  `build.sh` baja la carpeta del sitio desde el tarball público de GitHub en un commit fijo (`SHA=`). Para publicar cambios: commit+push, actualizar `SHA` en build.sh y volver a crear el deploy con esos 2 archivos (target production).
  Alternativa más simple a futuro: conectar GitHub en Vercel y usar deploy por git (rootDirectory `deshollinadores-del-este`).
- El sandbox de Claude no tiene salida directa a *.vercel.app (proxy 403); verificar con `web_fetch_vercel_url`.
- og:image y JSON-LD usan URL absoluta del dominio vercel.app; actualizar si cambia el dominio.
