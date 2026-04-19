FROM nginx:1.27-alpine

COPY index.html /usr/share/nginx/html/index.html

# Nginx default config serves /usr/share/nginx/html on :80. We don't need anything more.
EXPOSE 80
