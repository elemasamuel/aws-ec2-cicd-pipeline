# Deploy runbook

## How a deploy happens
1. Push to `main`.
2. Jenkins bumps the patch version in `app/package.json`, runs `npm test`, and builds/pushes
   `elemasamuel/sam-repo:nodejs-cicd-jenkins-pipeline-project-<version>`.
3. If the `deploy` parameter is true, Jenkins copies `docker-compose.yaml` to the EC2 host and runs
   `IMAGE_TAG=<version> docker-compose up -d` over ssh.
4. Jenkins commits the version bump back to `main`.

## Check that it worked
```sh
ssh ec2-user@<ec2-host>
docker ps                      # container should show "(healthy)" after ~30s
curl -s localhost:3000/health
```

## Roll back
Images are tagged per version, so a rollback is a redeploy of an older tag:
```sh
ssh ec2-user@<ec2-host>
IMAGE_TAG=<previous-version> docker-compose up -d
```
Find the previous version in the git history of `app/package.json`.

## Notes
- `restart: unless-stopped` restarts a crashed container, but it does **not** restart an
  `unhealthy` one. If the healthcheck fails, restart or roll back by hand.
