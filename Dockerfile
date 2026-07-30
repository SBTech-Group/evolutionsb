FROM evoapicloud/evolution-api:v2.3.7

USER root
WORKDIR /evolution

RUN npm install baileys@7.0.0-rc13 \
    --save-exact \
    --ignore-scripts \
    --no-audit \
    --no-fund \
    && node -e "const version = require('./node_modules/baileys/package.json').version; if (version !== '7.0.0-rc13') { throw new Error('Versão incorreta do Baileys: ' + version); } console.log('Baileys instalado:', version);"