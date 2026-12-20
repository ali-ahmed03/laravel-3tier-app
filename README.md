# Laravel 3-Tier Task Manager – DevOps Final Lab Project

## 1. Project Overview

This project demonstrates the implementation of a DevOps workflow for a Laravel-based Task Manager application using containerization, CI/CD automation, cloud deployment, infrastructure management, container orchestration, security scanning, automated testing, and monitoring.

The application follows a three-tier architecture consisting of:

- **Presentation Layer:** Nginx web server.
- **Application Layer:** Laravel running on PHP-FPM.
- **Database Layer:** MySQL relational database.

The project integrates multiple DevOps technologies to automate application builds, publish Docker images, deploy the application to AWS EC2, manage infrastructure, orchestrate containers using Kubernetes, and monitor system resources.

## 2. Technology Stack

| Category | Technologies |
|---|---|
| Application | Laravel 13, PHP 8.4 |
| Database | MySQL 8.4 |
| Web Server | Nginx 1.28 |
| Containerization | Docker, Docker Compose |
| Container Registry | Docker Hub |
| CI/CD | GitHub Actions |
| Automated Testing | Playwright |
| Security Scanning | Trivy |
| Cloud Infrastructure | AWS EC2, VPC, EBS, Security Groups |
| Configuration Management | Ansible |
| Infrastructure Management | Terraform |
| Container Orchestration | Kubernetes, Minikube, kubectl |
| Monitoring | Prometheus, Grafana |
| Metrics Collection | Node Exporter, cAdvisor |
| Development Environment | Windows 11, WSL2, Ubuntu, Docker Desktop |

## 3. System Architecture

The project combines application deployment, automation, infrastructure management, orchestration, and monitoring.

### Application Architecture

```text
                  User Browser
                       |
                       | HTTP
                       v
                  Nginx Web Server
                       |
                       | FastCGI
                       v
                 Laravel PHP-FPM
                       |
                       | MySQL
                       v
                   MySQL Database
```

### DevOps Workflow

```text
                  GitHub Repository
                         |
                         v
                   GitHub Actions
                         |
              Docker Build and Push
                         |
                         v
                     Docker Hub
                         |
                         v
                    AWS EC2
                         |
                  Docker Compose
                         |
                         v
                 Laravel Application
```

Additional project components:

- **Playwright:** End-to-end browser testing.
- **Trivy:** Filesystem and Docker image security scanning.
- **Ansible:** Automated deployment and server inspection.
- **Terraform:** Importing and tracking existing AWS infrastructure.
- **Kubernetes:** Local container orchestration using Minikube.
- **Prometheus and Grafana:** Local metrics collection and visualization.

## 4. Repository Structure

```text
laravel-3tier-app/
│
├── .github/
│   └── workflows/
│       ├── docker-build-push.yml
│       ├── playwright.yml
│       └── trivy-security-scan.yml
│
├── ansible/
│   ├── ansible.cfg
│   ├── inventory/
│   └── playbooks/
│       ├── deploy.yml
│       └── inspect-server.yml
│
├── docker/
│   └── nginx/
│       ├── Dockerfile
│       └── default.conf
│
├── k8s/
│   ├── namespace.yaml
│   ├── configmap.yaml
│   ├── mysql-pvc.yaml
│   ├── mysql.yaml
│   ├── migration-job.yaml
│   ├── app.yaml
│   └── nginx.yaml
│
├── monitoring/
│   ├── docker-compose.yml
│   ├── README.md
│   └── prometheus/
│       └── prometheus.yml
│
├── terraform/
│   ├── main.tf
│   ├── providers.tf
│   ├── variables.tf
│   ├── ec2_instances.tf
│   ├── security_groups.tf
│   ├── outputs.tf
│   └── README.md
│
├── tests/
│   └── playwright/
│
├── Dockerfile
├── compose.yaml
└── README.md
```

## 5. Application Features

The Laravel Task Manager provides:

- Create new tasks.
- View existing tasks.
- Mark tasks as completed.
- Mark completed tasks as pending.
- Delete tasks.
- Persist task information in MySQL.

## 6. Docker and Docker Compose

The application is containerized using Docker.

### Application Containers

| Container | Technology | Responsibility |
|---|---|---|
| App | PHP 8.4-FPM, Laravel | Application processing |
| Web | Nginx | HTTP requests and web serving |
| Database | MySQL 8.4 | Persistent application data |

Docker Compose manages the application services, their networking, dependencies, health checks, and persistent volumes.

### Run Locally

Prerequisites:

- Docker Desktop
- Docker Compose
- WSL2 with Ubuntu

Configure the required root `.env` file with the Laravel application key and database credentials before starting the application.

Validate the Compose configuration:

```bash
docker compose config -q
```

Start the application:

```bash
docker compose up -d --build
```

Check container status:

```bash
docker compose ps
```

View application logs:

```bash
docker compose logs -f
```

Access the application:

```text
http://localhost
```

Stop the application:

```bash
docker compose down
```

Database and Laravel storage data are maintained using Docker named volumes.

## 7. Docker Hub

The application and web server images are published to Docker Hub.

| Image | Repository |
|---|---|
| Laravel Application | `aliahmed313/laravel-3tier-app` |
| Nginx Web Server | `aliahmed313/laravel-3tier-web` |

Images are tagged with both `latest` and the corresponding Git commit SHA by the GitHub Actions build workflow.

## 8. CI/CD with GitHub Actions

The project uses three GitHub Actions workflows.

### 8.1 Docker Build, Push and Deploy

Workflow: `.github/workflows/docker-build-push.yml`

Trigger:
- Push to the `main` branch.
- Manual workflow dispatch.

Workflow stages:

1. Check out the repository.
2. Configure Docker Buildx.
3. Authenticate with Docker Hub.
4. Build the Laravel application image.
5. Build the Nginx image.
6. Push both images to Docker Hub.
7. Connect to AWS EC2 using SSH.
8. Pull updated application and web images.
9. Recreate the application and web containers.
10. Perform an HTTP health check.

### 8.2 Playwright End-to-End Testing

Workflow: `.github/workflows/playwright.yml`

Trigger:
- Manual workflow dispatch.

The workflow:

1. Checks out the repository.
2. Configures Node.js 22.
3. Installs Playwright dependencies.
4. Installs Chromium.
5. Runs browser-based end-to-end tests against the deployed application.
6. Uploads available test results as GitHub Actions artifacts.

### 8.3 Trivy Security Scanning

Workflow: `.github/workflows/trivy-security-scan.yml`

Trigger:
- Manual workflow dispatch.

Security scanning includes:

- Filesystem vulnerability scanning.
- Misconfiguration scanning.
- Secret detection.
- Docker image vulnerability scanning.
- Security report generation and artifact upload.

The scans focus on HIGH and CRITICAL severity findings.

## 9. AWS EC2 Deployment

The Laravel application is deployed to an AWS EC2 instance.

The production deployment uses Docker Compose with:

- Laravel PHP-FPM application container.
- Nginx web container.
- MySQL database container.

The application and web images are pulled from Docker Hub.

GitHub Actions automates application and web image updates through SSH.

An HTTP health check verifies that the application responds successfully after deployment.

## 10. Ansible Configuration Management

Ansible is used to automate deployment and inspect the AWS application server.

Directory:

```text
ansible/
├── ansible.cfg
├── inventory/
│   └── hosts.ini
└── playbooks/
    ├── deploy.yml
    └── inspect-server.yml
```

Implemented capabilities:

- Server inventory management.
- Docker Compose configuration validation.
- Pulling updated application and Nginx images.
- Recreating application and web containers.
- Waiting for successful HTTP health checks.
- Inspecting remote deployment status.

Example commands:

```bash
ansible-inventory --graph
```

```bash
ansible-playbook playbooks/deploy.yml
```

```bash
ansible-playbook playbooks/inspect-server.yml
```

Run these commands from the Ansible project directory with the configured inventory and SSH access.

## 11. Kubernetes Deployment

Kubernetes is used to orchestrate the Laravel application locally through Minikube.

The deployment includes:

- Dedicated application namespace.
- ConfigMap for non-sensitive configuration.
- Kubernetes Secrets for sensitive configuration.
- MySQL StatefulSet and Service.
- PersistentVolumeClaim for database storage.
- Laravel application Deployment and Service.
- Nginx Deployment and Service.
- Database migration Job.

### Main Kubernetes Commands

Start Minikube:

```bash
minikube start
```

Verify the cluster:

```bash
minikube status
kubectl get nodes
```

Deploy the manifests:

```bash
kubectl apply -f k8s/
```

Inspect resources:

```bash
kubectl get all -n laravel-task-manager
```

Inspect persistent storage:

```bash
kubectl get pvc -n laravel-task-manager
```

Access the application through the configured port-forwarding or service exposure.

Detailed deployment instructions and configuration are available in `k8s/README.md`.

## 12. Terraform Infrastructure Management

Terraform is used to import, track, and inventory existing AWS infrastructure in the `eu-north-1` region.

The implementation covers:

- Existing VPC and subnets.
- Internet Gateway.
- Route table.
- Security Groups.
- EC2 instances.
- EBS volumes.

### Verification Commands

```bash
terraform fmt -check
terraform validate
terraform plan
```

The final Terraform plan reported:

```text
No changes. Your infrastructure matches the configuration.
```

### Scope

This implementation demonstrates Terraform infrastructure import, state management, and infrastructure inventory.

It is not a complete from-scratch AWS provisioning template.

The Terraform state is maintained separately on the management EC2 instance and is not committed to GitHub.

Further details are available in `terraform/README.md`.

## 13. Monitoring with Prometheus and Grafana

The project includes a separate local monitoring stack using Docker Compose.

### Monitoring Components

| Component | Responsibility |
|---|---|
| Prometheus | Metrics collection and storage |
| Grafana | Monitoring dashboards |
| Node Exporter | Host/system metrics |
| cAdvisor | Docker container metrics |

### Start Monitoring

From the project root:

```bash
docker compose -f monitoring/docker-compose.yml up -d
```

Verify services:

```bash
docker compose -f monitoring/docker-compose.yml ps
```

### Monitoring URLs

| Service | URL |
|---|---|
| Prometheus | http://localhost:9090 |
| Grafana | http://localhost:3000 |
| Node Exporter | http://localhost:9100 |
| cAdvisor | http://localhost:8085 |

### Grafana Dashboard

Dashboard:

**Laravel 3-Tier Application – System Monitoring**

The dashboard contains:

1. Container CPU Usage (%).
2. Container Memory Usage (MB).
3. Monitoring Targets Status.

Prometheus monitors three scrape targets:

- Prometheus.
- Node Exporter.
- cAdvisor.

This monitoring environment runs locally and is separate from the AWS production deployment. Node Exporter metrics reflect the Docker Desktop Linux environment rather than necessarily representing the physical Windows host.

Detailed monitoring instructions are available in `monitoring/README.md`.

## 14. Security Practices

Security-related measures implemented in the project include:

- Trivy filesystem and Docker image scanning.
- GitHub Actions secrets for CI/CD credentials.
- SSH-based EC2 deployment.
- Kubernetes Secrets for sensitive application configuration.
- Terraform state exclusion through `.gitignore`.
- Separation of application and database services through Docker networking.

Never commit private SSH keys, access tokens, database passwords, application keys, or Terraform state files to GitHub.

## 15. Verification and Testing

The project includes several verification mechanisms:

| Area | Verification |
|---|---|
| Docker | Container status and Compose configuration |
| Docker Hub | Published application and Nginx images |
| GitHub Actions | Build, push, and deployment workflow |
| Playwright | Browser-based application tests |
| Trivy | Filesystem and image security scans |
| AWS EC2 | Container health and HTTP response |
| Ansible | Deployment and server inspection |
| Kubernetes | Pods, Services, Jobs, and PVCs |
| Terraform | Format, validation, and plan |
| Prometheus | Scrape target status |
| Grafana | CPU, memory, and target-status dashboards |

## 16. Project Scope and Deployment Environments

The project uses different environments for different purposes:

| Component | Environment |
|---|---|
| Local Docker application | WSL2 / Docker Desktop |
| Production application | AWS EC2 |
| Kubernetes deployment | Local Minikube |
| Terraform management | AWS management EC2 |
| Prometheus and Grafana | Local Docker Compose |
| CI/CD automation | GitHub Actions |

This separation allows the project to demonstrate multiple DevOps practices without requiring every component to run simultaneously on AWS.

## 17. Conclusion

This DevOps Final Lab Project demonstrates the practical implementation of containerization, CI/CD, automated deployment, cloud infrastructure management, configuration management, container orchestration, security scanning, automated testing, and monitoring.

The integration of Docker, GitHub Actions, AWS, Ansible, Kubernetes, Terraform, Prometheus, and Grafana provides hands-on experience with an end-to-end DevOps workflow for a three-tier web application.