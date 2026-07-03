FROM nginx:alpine

# Copiar los archivos estáticos
COPY index.html /usr/share/nginx/html/

# Copiar el script de inyección de entorno
COPY env.sh /docker-entrypoint.sh
RUN chmod +x /docker-entrypoint.sh

# Exponer el puerto 80
EXPOSE 80

# Ejecutar el script que crea env-config.js y luego levanta Nginx
CMD ["/docker-entrypoint.sh"]
