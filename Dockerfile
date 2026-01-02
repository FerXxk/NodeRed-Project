FROM nodered/node-red

# Install additional nodes
RUN npm install node-red-contrib-telegrambot node-red-contrib-home-assistant-websocket
