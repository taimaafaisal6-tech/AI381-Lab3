# AI381 – Machine Learning Operations
## Lab 3 & Lab 4 · JUST · Fall 2026/27

**Instructor:** Dr. Tariq Al-Omari

---

# Lab 3 – Production-Grade ML Service

This project extends the Lab 2 machine learning service with experiment tracking, model evaluation, promotion gates, containerization, and automated deployment workflows.

### Features

- FastAPI service with `/health` and `/predict` endpoints.
- Automated testing using Pytest.
- Docker-based application deployment.
- MLflow experiment tracking and model registry.
- Model comparison and promotion gate.
- GitHub Actions workflows for CI/CD.
- Model lineage from image tag to commit SHA and MLflow run ID.

### Main Components

| File | Description |
|---|---|
| `docker-compose.mlflow.yml` | Runs the MLflow tracking server |
| `src/train/train_mlflow.py` | Trains and tracks candidate models |
| `scripts/promote.py` | Evaluates whether a model can be promoted |
| `.github/workflows/train.yml` | Automates training and promotion checks |
| `docker-compose.deploy.yml` | Runs the local deployment |
| `MODEL_SELECTION.md` | Documents model selection decisions |

### Run the Service

```bash
python -m venv .venv
pip install -r requirements-dev.txt
python -m src.train.train
pytest -q
uvicorn src.app.main:app --port 8000
```

---

# Lab 4 – Infrastructure as Code with Terraform

## Overview

Lab 4 extends the Lab 3 deployment by managing infrastructure using Terraform.

For this implementation, a local infrastructure approach was used instead of Azure, with Docker as the infrastructure provider.

The infrastructure is defined as code, allowing it to be created, inspected, updated, and destroyed through Terraform commands.

## Technologies Used

- Terraform
- Docker Desktop
- Docker Provider (`kreuzwerker/docker`)
- GitHub Actions
- GitHub Self-hosted Runner
- Git and GitHub Pull Requests

## Infrastructure Resources

Terraform manages the following Docker resources:

| Resource | Description |
|---|---|
| Docker Image | Pulls the Lab 3 API image from GHCR |
| Docker Network | Creates a dedicated network for the application |
| Docker Container | Runs the API service and exposes it on port `8001` |

**Application URL:** `http://localhost:8001`

**Health Endpoint:** `http://localhost:8001/health`

## Terraform Configuration

The Terraform configuration is stored in the `infra/` directory.

| File | Description |
|---|---|
| `main.tf` | Defines the Docker image, network, and container |
| `versions.tf` | Defines Terraform requirements, Docker provider, and local backend |
| `variables.tf` | Defines infrastructure variables |
| `outputs.tf` | Displays useful deployment outputs |
| `terraform.tfvars.example` | Example Terraform variable values |
| `backend.hcl.example` | Example backend configuration |

## Terraform Commands

The following commands were used to manage the infrastructure:

```powershell
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan
terraform apply
terraform state list
terraform destroy
```

Terraform state is stored locally at:

```text
C:\terraform-state\ai381-lab4.tfstate
```

This provides persistent state management across Terraform executions.

## Infrastructure Verification

The deployment was verified through the following checks:

- Confirmed that Terraform created the Docker image, network, and container.
- Accessed the API through `http://localhost:8001`.
- Verified the `/health` endpoint returned a successful response.
- Tested infrastructure drift by stopping the managed container manually and checking that Terraform detected the difference.
- Used `terraform apply` to restore the infrastructure.
- Tested destroying and rebuilding the Terraform-managed resources without affecting the existing Lab 3 services.

## GitHub Actions Automation

Two GitHub Actions workflows were configured.

### 1. Terraform CI

Workflow: `.github/workflows/terraform.yml`

Runs on pushes to the `lab4` branch and pull requests targeting `main`.

It performs:

- Terraform formatting checks.
- Terraform initialization.
- Terraform validation.
- Infrastructure security scanning using Trivy.

### 2. Terraform Local Deploy

Workflow: `.github/workflows/terraform-deploy.yml`

Uses a GitHub self-hosted runner on the local Windows machine.

It performs:

1. Repository checkout.
2. Terraform initialization using the persistent local state file.
3. Terraform formatting checks.
4. Terraform validation.
5. Terraform plan.
6. Terraform apply automatically when changes are pushed to `main`.

The deployment workflow uses a self-hosted Windows runner with Docker Desktop running locally.

## Pull Request and Deployment

The Lab 4 changes were submitted through a pull request from `lab4` to `main`.

The GitHub Actions checks completed successfully, and the pull request was merged.

The Terraform Local Deploy workflow then executed successfully on `main`.

---

## Final Result

Lab 4 successfully demonstrated local Infrastructure as Code using Terraform, Docker, and GitHub Actions.

The infrastructure can be recreated, inspected, repaired, and destroyed using Terraform, while the existing Lab 3 ML service remains available.

