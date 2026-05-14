# Simple CI/CD App

This repository contains a React frontend built with Docker and a GitHub Actions workflow to deploy to AWS EC2.

## Local development

1. Install Docker Desktop.
2. From the repo root (where `docker-compose.yml` lives):

```bash
cd d:\cicdprj
./deploy.sh
```

3. Open your browser at `http://localhost`.

## GitHub Actions deployment

The workflow is defined in `.github/workflows/deploy.yml`.

### Required repository secrets

- `EC2_HOST`: public IP or hostname of your EC2 instance
- `EC2_SSH_KEY`: private SSH key for `ubuntu` user

### What the workflow does

- checks out the repo
- connects to your EC2 host over SSH
- changes to `~/deploy`
- pulls latest `main`
- runs `docker-compose down`
- runs `docker-compose up --build -d`

## EC2 setup notes

On your EC2 instance, keep the project at `~/deploy` or `~/deploy1/cicd1`, or update the workflow path.

Example commands on EC2:

```bash
cd ~
git clone https://github.com/<your-org>/<your-repo>.git deploy
cd deploy
./deploy.sh
```

If you see `no configuration file provided: not found`, verify the current directory contains `docker-compose.yml`:

```bash
pwd
ls -la docker-compose.yml
```

If the frontend folder contains its own `.git` directory, remove it before pushing from the root repository:

```bash
rm -rf simple-cicd-app/frontend/.git
```

Make sure Docker is installed on the EC2 instance and the `ubuntu` user can run `docker-compose`.
