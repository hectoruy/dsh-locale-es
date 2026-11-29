# Contexto — Web Deshollinadores del Este

## Qué es
Landing estática (un solo `index.html`, sin dependencias ni build) para "Deshollinadores del Este" (Uruguay, zona Este).
Datos del negocio (de su perfil): limpieza de estufas, mantenimiento de parrilleros, chisperos a medida, limpieza de ductos de ventilación. Tel/WhatsApp 091 773 933 (wa.me/59891773933).
La carpeta vive dentro del repo `hectoruy/dsh-locale-es` (repo ajeno al sitio) en el branch `ccr-e183a506-04mkfl`, PR #1 (draft).

## Estado
- Sitio terminado y probado en local con Playwright (1366px y 390px): sin errores consola/red, sin scroll horizontal, formulario → WhatsApp verificado.
- Zona de trabajo listada (Maldonado, Punta del Este, San Carlos, La Barra, Manantiales, José Ignacio, Piriápolis, Pan de Azúcar) es una suposición: confirmar con el cliente.
- Vercel: equipo `mia-2389` (team_R9TGLvrjt7nZtA7EZKXwo3aT), proyecto `deshollinadores-del-este` (prj_ceHOMmyECyBKfH3jzCOdBmy08jsR), dominio `deshollinadores-del-este.vercel.app`, rootDirectory `deshollinadores-del-este`.
- **Pendiente: primer deploy exitoso.** Deploy por gitSource falló (`git_info_fail`): la cuenta de Vercel no tiene GitHub conectado. Subir binarios en base64 por MCP es muy costoso.
  Opciones: (a) deploy con archivos + build que baja `img/` del commit público de GitHub, (b) conectar GitHub en Vercel, (c) Netlify (conector no conectado).
- og:image y JSON-LD usan URL absoluta del dominio vercel.app; actualizar si cambia el dominio.
- Revisar `ssoProtection` del proyecto (por defecto `all_except_custom_domains`) para que la URL pública sea accesible.
