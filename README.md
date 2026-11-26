# Tu Mejor Precio

Comparador de precios en tiempo real en supermercados cercanos (Mercadona, Dia, Consum, Alcampo, Eroski y Lidl) con geolocalización y optimizador de lista de la compra.

## Despliegue en la nube (gratis con HTTPS para usar desde cualquier móvil)

### Opción recomendada: Render.com (con `render.yaml`)
1. Crea un repositorio nuevo en **GitHub** y sube los archivos de esta carpeta (sin `node_modules`).
2. Entra en [render.com](https://render.com) (puedes iniciar sesión con GitHub).
3. Pulsa **New + → Blueprint** (o **Web Service**) y selecciona tu repositorio.
4. Render detectará automáticamente [`render.yaml`](./render.yaml) configurado en Europa (**Frankfurt**), con:
   - **Build Command:** `npm install --prefix server && npm install --prefix client && npm run build`
   - **Start Command:** `npm start`
   - **Health Check:** `/api/health`
5. En unos 2 minutos tendrás tu URL `https://tu-mejor-precio.onrender.com` accesible desde cualquier móvil (con GPS activo y opción de añadir a la pantalla de inicio).

> Nota sobre el plan gratuito de Render: tras 15 minutos sin tráfico el servidor entra en reposo y tarda ~30 segundos en despertar en la primera visita del día.

### Alternativa con contenedor (`Dockerfile`)
Compatible con **Railway**, **Fly.io**, **Koyeb** o cualquier servidor Docker:
```bash
docker build -t tu-mejor-precio .
docker run -p 3001:3001 tu-mejor-precio
```
