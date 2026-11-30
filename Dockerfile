# Hardened Frontend Image (Unprivileged Nginx + Build-Time Env Args = Rebuild Mode)
FROM nginxinc/nginx-unprivileged:1.27-alpine

ARG APP_ENV=dev
ARG APP_VERSION=v1.0.0
ARG API_URL=http://demo-be-api.dev.svc.cluster.local:3000
ARG APP_BANNER="Telehealth FE Initial Release"

USER root
RUN apk update && apk upgrade --no-cache

COPY index.html.tpl /tmp/index.html.tpl
RUN sed \
      -e "s|__APP_ENV__|${APP_ENV}|g" \
      -e "s|__APP_VERSION__|${APP_VERSION}|g" \
      -e "s|__API_URL__|${API_URL}|g" \
      -e "s|__APP_BANNER__|${APP_BANNER}|g" \
      /tmp/index.html.tpl > /usr/share/nginx/html/index.html \
    && rm -f /tmp/index.html.tpl \
    && chown 101:101 /usr/share/nginx/html/index.html

# สลับกลับเป็น non-root UID 101 (ฟังพอร์ต 8080)
USER 101:101
EXPOSE 8080
