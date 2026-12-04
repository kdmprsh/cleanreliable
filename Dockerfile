FROM nginx:1.27-alpine

# Render provides $PORT at runtime (default 10000); nginx template substitutes it
ENV PORT=10000
COPY nginx.conf.template /etc/nginx/templates/default.conf.template
COPY index.html /usr/share/nginx/html/index.html

EXPOSE 10000
