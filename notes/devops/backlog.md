# DevOps backlog

Follow-ups collected from the daily notes. Tick items off here when they land.

## Build / image
- [ ] Copy `app/package-lock.json` into the image and use `npm ci` instead of `npm install`.
- [ ] Move off `node:18-alpine` (EOL) to a current LTS; bump CI `node-version` at the same time.
- [ ] Run the container as a non-root user (`USER node`).

## Deploy
- [ ] Add a post-deploy `/health` check after `docker-compose up -d` (Jenkinsfile change — needs sign-off).
- [ ] Stop using `StrictHostKeyChecking=no`; pin the EC2 host key (Jenkinsfile change — needs sign-off).
- [ ] Move the hardcoded EC2 address into a Jenkins parameter/credential or DNS name (Jenkinsfile change — needs sign-off).
- [ ] Give `IMAGE_TAG` a default or fail fast in `docker-compose.yaml`.
- [ ] Drop the obsolete `version:` key from `docker-compose.yaml`.

## Process
- [ ] Decide whether Jenkins or GitHub Actions is the source of truth for tests.
