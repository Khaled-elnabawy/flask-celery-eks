# Flask-Celery EKS Project

A cloud-native asynchronous task processing system based on a Flask and Celery application, deployed on AWS EKS using Terraform.

## Overview

This project demonstrates how to handle background tasks efficiently using asynchronous processing. Instead of executing long-running operations inside the main application, tasks are delegated to Celery workers to improve performance and responsiveness.

This project focuses on containerizing and deploying an existing Flask + Celery application using Kubernetes and Infrastructure as Code principles.

## Architecture

- **Flask** - Web API
- **Celery** - Background task processing
- **Redis / RabbitMQ** - Message broker
- **Flower** - Task monitoring
- **Docker** - Containerization
- **Amazon ECR** - Image registry
- **Kubernetes (EKS)** - Orchestration
- **Terraform** - Infrastructure provisioning

## Tech Stack

| Component       | Technology                          |
|----------------|-------------------------------------|
| Backend        | Python 3.11, Flask 3.0              |
| Task Queue     | Celery 5.4, Redis 5.0               |
| Message Broker | RabbitMQ, Redis                     |
| Database       | PostgreSQL 16                       |
| Container      | Docker                              |
| Orchestration  | Kubernetes (EKS)                    |
| Infrastructure | AWS (EKS, ECR, VPC, IAM)            |
| IaC            | Terraform                           |

## Features

- Asynchronous task processing with Celery  
- Real-time task monitoring with Flower  
- Automatic task scheduling with Celery Beat  
- Multi-environment support (dev, production)  
- Infrastructure as Code with Terraform  
- Kubernetes deployment manifests  
- Health checks (readiness & liveness probes)  

## Project Structure


.
├── app.py # Flask entry point
├── celery_app.py # Celery configuration
├── requirements.txt
├── project/ # Application modules
│ ├── config.py
│ ├── celery_utils.py
│ ├── users/
│ └── tdd/
├── compose/ # Docker configurations
│ ├── local/
│ └── production/
├── infra-k8s/
│ ├── eks-terraform/ # Terraform config
│ └── k8s/ # Kubernetes manifests
└── migrations/ # Database migrations


## Quick Start

### Local Development

```bash
pip install -r requirements.txt
docker-compose up -d
python app.py
AWS EKS Deployment
# Build and push Docker image
docker build -f compose/production/flask/Dockerfile -t flask-celery:latest .
docker tag flask-celery:latest <ECR_URL>/flask-celery/flask-app:latest
docker push <ECR_URL>/flask-celery/flask-app:latest

# Provision infrastructure
cd infra-k8s/eks-terraform
terraform init && terraform apply

# Configure kubectl
aws eks update-kubeconfig --region <REGION> --name flask-celery-eks

# Deploy
kubectl apply -f ../k8s/
Key Learnings
Deploying applications on Kubernetes (EKS)
Infrastructure as Code with Terraform
Container-based architecture
Asynchronous processing with Celery
Cloud-native system design
Common Commands
# Check pods
kubectl get pods -n flask-celery

# Describe pod (debugging)
kubectl describe pod -n flask-celery <pod-name>

# View logs
kubectl logs -n flask-celery <pod-name>

# Port forward
kubectl port-forward -n flask-celery svc/flask-web 5000:5000
kubectl port-forward -n flask-celery svc/flower 5555:5555

# Monitor
kubectl top pods -n flask-celery
