# Frontend de Microservicios (Despachos y Ventas)

Este proyecto contiene un frontend escrito en HTML y JavaScript puro diseñado para consumir de forma dinámica dos microservicios.

## ✨ Características

- **Diseño Premium**: Interfaz moderna, dark mode, fuentes agradables (Inter) y animaciones sutiles.
- **Sin IPs Hardcodeadas**: Utiliza inyección de variables de entorno mediante un script Bash en el arranque del contenedor, cumpliendo con los estándares de despliegue dinámico.
- **Nginx Ligero**: Empaquetado usando la imagen `nginx:alpine` para máxima eficiencia y rapidez.

## 🚀 Cómo funciona la Inyección de Entorno

A diferencia de las aplicaciones Node.js (donde puedes usar `process.env`), el HTML/JS estático se ejecuta en el navegador del cliente y no tiene acceso a las variables del servidor Docker.

**La solución implementada es la siguiente:**
1. Al arrancar el contenedor, se ejecuta el script `env.sh`.
2. El script lee las variables de entorno de Docker (`API_VENTAS_URL` y `API_DESPACHOS_URL`).
3. Genera un archivo estático llamado `/usr/share/nginx/html/env-config.js` inyectando esas variables en el objeto global `window`.
4. Finalmente, arranca `Nginx` y sirve el `index.html`.
5. El HTML carga `env-config.js` y obtiene las URLs correctas de forma dinámica antes de hacer los `fetch()`.

## 🐳 Despliegue con Docker

### 1. Construir la imagen

```bash
docker build -t front-despachos .
```

### 2. Ejecutar inyectando las URLs de los microservicios

Al ejecutar el contenedor, **debes** pasarle las URLs de tus APIs backend a través de las variables correspondientes.

```bash
docker run -d -p 80:80 \
  -e API_VENTAS_URL="http://tu-ip-o-dominio:8081/api/ventas" \
  -e API_DESPACHOS_URL="http://tu-ip-o-dominio:8082/api/despachos" \
  --name app-front-despachos \
  front-despachos
```

> **Nota:** Si accedes al puerto 80 en tu navegador, podrás ver las URLs reales inyectadas en la parte inferior de la pantalla en la sección de depuración.

## 🛠️ Desarrollo Local (Sin Docker)

Si abres el archivo `index.html` directamente en tu navegador, la aplicación funcionará utilizando endpoints de fallback por defecto (`http://localhost:8081/api/ventas` y `http://localhost:8082/api/despachos`).