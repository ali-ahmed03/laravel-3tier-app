# Laravel Task Manager – Kubernetes Deployment

## 1. Overview

This directory contains the Kubernetes configuration files for deploying the Laravel Task Manager application using **Kubernetes, Minikube, and Docker Desktop**.

The application uses a three-tier architecture consisting of:

- **Nginx:** Web server and HTTP entry point.
- **Laravel PHP-FPM:** Application and business logic layer.
- **MySQL:** Relational database for persistent task storage.

Kubernetes manages application deployments, service discovery, configuration, secrets, persistent storage, health checks, and automatic pod recovery.

## 2. Technology Stack

| Technology | Purpose |
|---|---|
| Kubernetes v1.37.0 | Container orchestration |
| Minikube v1.39.0 | Local Kubernetes cluster |
| Docker Desktop | Container runtime |
| Docker | Container images |
| Laravel 13 | Backend application |
| PHP 8.4-FPM | PHP application runtime |
| Nginx 1.28 | Web server |
| MySQL 8.4 | Relational database |
| kubectl v1.36.1 | Kubernetes CLI |
| PersistentVolumeClaim | Persistent database storage |

## 3. Architecture

The application follows a three-tier architecture:

```text
                  Browser
                     |
                     | HTTP :8080
                     |
              Port Forwarding
                     |
                     v
                Nginx Service
                  NodePort
                     |
                     v
                 Nginx Pod
                     |
                     | FastCGI :9000
                     |
                     v
                 App Service
                  ClusterIP
                     |
                     v
               Laravel App Pod
                     |
                     | MySQL :3306
                     |
                     v
                MySQL Service
                     |
                     v
                  MySQL Pod
                     |
                     v
               MySQL PVC (2Gi)
                     |
                     v
              Persistent Volume
```

### Component responsibilities

**Nginx**
- Receives HTTP requests.
- Serves the Laravel application through PHP-FPM.
- Forwards PHP requests to the Laravel application Service.

**Laravel Application**
- Handles task creation, viewing, completion, and deletion.
- Processes application requests.
- Communicates with MySQL through its Kubernetes Service.

**MySQL**
- Stores application tasks and other Laravel database tables.
- Uses persistent storage to retain database data across pod restarts.

## 4. Kubernetes Resources

The `k8s/` directory contains the following manifests:

| File | Kubernetes Resource | Description |
|---|---|---|
| `namespace.yaml` | Namespace | Isolates application resources |
| `configmap.yaml` | ConfigMap | Stores non-sensitive configuration |
| `mysql-pvc.yaml` | PersistentVolumeClaim | Requests 2Gi database storage |
| `mysql.yaml` | StatefulSet, Service | Deploys MySQL |
| `migration-job.yaml` | Job | Runs Laravel database migrations |
| `app.yaml` | Deployment, Service | Deploys Laravel PHP-FPM |
| `nginx.yaml` | Deployment, Service | Deploys Nginx and exposes HTTP |

Additional resource:
- `laravel-secrets`: Kubernetes Secret containing the application key and database credentials.

## 5. Docker Images

The Kubernetes deployment uses the following published Docker Hub images:

- `aliahmed313/laravel-3tier-app:latest`
- `aliahmed313/laravel-3tier-web:latest`
- `mysql:8.4`

The Laravel and Nginx images are reused from the Docker build and publishing workflow.

## 6. Prerequisites

Before deploying the application, install and configure:

- Windows 11
- WSL2
- Ubuntu 24.04
- Docker Desktop with WSL2 integration enabled
- Minikube
- kubectl

Ensure Docker Desktop is running before starting Minikube.

## 7. Start the Kubernetes Cluster

Start Minikube using the Docker driver:

```bash
minikube start --driver=docker --cpus=2 --memory=3072
```

Verify cluster status:

```bash
minikube status
kubectl get nodes
kubectl get pods -A
```

The Minikube node should report `Ready`.

## 8. Configure the Application

Navigate to the project root directory.

Create the namespace:

```bash
kubectl apply -f k8s/namespace.yaml
```

Apply the ConfigMap:

```bash
kubectl apply -f k8s/configmap.yaml
```

### Kubernetes Secrets

The application uses a Kubernetes Secret named `laravel-secrets`.

It contains:

- `APP_KEY`
- `DB_PASSWORD`
- `DB_ROOT_PASSWORD`

For a fresh deployment, generate credentials:

```bash
export APP_KEY="base64:$(openssl rand -base64 32 | tr -d '\n')"
export DB_PASSWORD="$(openssl rand -hex 24)"
export DB_ROOT_PASSWORD="$(openssl rand -hex 24)"
```

Create the Secret:

```bash
kubectl create secret generic laravel-secrets \
  --namespace laravel-task-manager \
  --from-literal=APP_KEY="$APP_KEY" \
  --from-literal=DB_PASSWORD="$DB_PASSWORD" \
  --from-literal=DB_ROOT_PASSWORD="$DB_ROOT_PASSWORD"
```

Clear the temporary shell variables:

```bash
unset APP_KEY DB_PASSWORD DB_ROOT_PASSWORD
```

**Security considerations:**
- Never commit Secret values or database credentials to Git.
- Do not recreate the Secret when deploying an existing installation.
- Kubernetes Secrets are base64-encoded by default; base64 encoding is not encryption.
- Production deployments should configure encryption at rest and appropriate RBAC permissions.

## 9. Deploy MySQL and Persistent Storage

Create the database PersistentVolumeClaim:

```bash
kubectl apply -f k8s/mysql-pvc.yaml
```

Deploy MySQL:

```bash
kubectl apply -f k8s/mysql.yaml
```

Wait for the MySQL pod:

```bash
kubectl wait --for=condition=Ready pod/mysql-0 \
  -n laravel-task-manager --timeout=180s
```

Verify:

```bash
kubectl get statefulset,pods,pvc -n laravel-task-manager
```

The MySQL database uses the `mysql-pvc` claim, mounted at `/var/lib/mysql`.

## 10. Run Laravel Database Migrations

Create the migration Job:

```bash
kubectl apply -f k8s/migration-job.yaml
```

Wait for migration completion:

```bash
kubectl wait --for=condition=complete job/laravel-migrations \
  -n laravel-task-manager --timeout=180s
```

View migration logs:

```bash
kubectl logs job/laravel-migrations -n laravel-task-manager
```

The Job creates the required Laravel database tables, including the tasks table.

## 11. Deploy Laravel and Nginx

Deploy the Laravel application:

```bash
kubectl apply -f k8s/app.yaml
```

Verify deployment:

```bash
kubectl rollout status deployment/app -n laravel-task-manager
```

Deploy Nginx:

```bash
kubectl apply -f k8s/nginx.yaml
```

Verify deployment:

```bash
kubectl rollout status deployment/nginx -n laravel-task-manager
```

## 12. Access the Application

Forward local port 8080 to the Nginx Service:

```bash
kubectl port-forward service/nginx 8080:80 \
  -n laravel-task-manager
```

Keep the terminal running while accessing the application.

Open the browser:

**http://localhost:8080**

The application supports:

- Adding tasks
- Viewing tasks
- Completing tasks
- Undoing task completion
- Deleting tasks

If port 8080 is already occupied, stop the existing port-forward process with `Ctrl+C` before starting another one.

## 13. Verification and Health Checks

Check Kubernetes resources:

```bash
kubectl get all -n laravel-task-manager
```

Check persistent storage:

```bash
kubectl get pvc -n laravel-task-manager
```

Check ConfigMap and Secret metadata:

```bash
kubectl get configmap,secret -n laravel-task-manager
```

Check application logs:

```bash
kubectl logs deployment/app -n laravel-task-manager
kubectl logs deployment/nginx -n laravel-task-manager
kubectl logs mysql-0 -n laravel-task-manager
```

## 14. Persistence and Recovery Testing

The Kubernetes deployment was tested by manually deleting individual pods and verifying that Kubernetes recreated them.

### Laravel Application Recovery

```bash
kubectl delete pod -l app=laravel-app -n laravel-task-manager
kubectl get pods -n laravel-task-manager -w
```

The Deployment automatically creates a replacement application pod.

### MySQL Recovery and Data Persistence

```bash
kubectl delete pod mysql-0 -n laravel-task-manager
kubectl get pods -n laravel-task-manager -w
```

The StatefulSet recreates the MySQL pod and reattaches its persistent volume.

The existing task `Kubernetes Persistence Test` was verified after the MySQL pod restart.

### Nginx Recovery

Identify the current Nginx pod:

```bash
kubectl get pods -n laravel-task-manager
```

Delete the current pod using its actual name:

```bash
kubectl delete pod <nginx-pod-name> -n laravel-task-manager
```

The Deployment automatically creates a replacement Nginx pod.

**Result:** All three individual pod recovery tests completed successfully.

## 15. Troubleshooting

### Check Pod Status

```bash
kubectl get pods -n laravel-task-manager
```

### Inspect a Pod

```bash
kubectl describe pod <pod-name> -n laravel-task-manager
```

### View Pod Logs

```bash
kubectl logs <pod-name> -n laravel-task-manager
```

### Check Services and Endpoints

```bash
kubectl get services,endpoints -n laravel-task-manager
```

### Restart Port Forwarding

If port forwarding reports a lost connection, stop the existing process using `Ctrl+C` and run:

```bash
kubectl port-forward service/nginx 8080:80 \
  -n laravel-task-manager
```

### Stop and Restart Minikube

Stop the cluster:

```bash
minikube stop
```

Restart it later:

```bash
minikube start
```

## 16. Cleanup

To stop the local Kubernetes cluster without deleting its resources:

```bash
minikube stop
```

To delete the entire application namespace:

```bash
kubectl delete namespace laravel-task-manager
```

**Warning:** Deleting the namespace also deletes its PVC. The Minikube storage class uses a `Delete` reclaim policy, so the associated database volume and its data may also be permanently deleted.

Do not delete the namespace or PVC if you want to preserve database data.

## 17. Project Notes

- Kubernetes runs locally using Minikube and Docker Desktop.
- This deployment is separate from the Laravel production deployment on AWS EC2.
- Existing Docker Hub images are used.
- MySQL data is stored using a PersistentVolumeClaim.
- ConfigMaps and Secrets separate application configuration from sensitive credentials.
- Resource requests and limits are configured for a laptop development environment.
- The deployment was tested for application functionality, pod recovery, and database persistence.