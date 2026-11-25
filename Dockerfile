FROM node:22-alpine

WORKDIR /usr/app

# Copy dependency manifests first so the npm ci layer is cached
# and only re-runs when dependencies change
COPY app/package.json app/package-lock.json /usr/app/
RUN npm ci

COPY app/images/* /usr/app/images/
COPY app/index.html /usr/app/
COPY app/server*.js /usr/app/

EXPOSE 3000

# Run as the unprivileged user that ships with the node image
USER node

CMD ["node", "server.js"]
