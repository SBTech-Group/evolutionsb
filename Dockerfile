FROM evoapicloud/evolution-api:latest

WORKDIR /evolution
RUN npm install baileys@7.0.0-rc13 --save --no-package-lock
