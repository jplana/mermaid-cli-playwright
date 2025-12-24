FROM node:18.20-alpine3.19

ENV CHROME_BIN="/usr/bin/chromium-browser" \
    PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD="true" 

ARG VERSION

ADD install-dependencies.sh install-dependencies.sh
RUN chmod 755 install-dependencies.sh && /bin/sh install-dependencies.sh

RUN adduser -D mermaidcli
USER mermaidcli
WORKDIR /home/mermaidcli
RUN npm install @mermaid-js/mermaid-cli@$VERSION

ADD playwright-config-docker.json  /playwright-config.json

WORKDIR /data
ENTRYPOINT ["/home/mermaidcli/node_modules/.bin/mmdc", "-p", "/playwright-config.json"]
CMD [ "--help" ]
