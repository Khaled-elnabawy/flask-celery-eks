# Flask Celery EKS Project

A cloud-native asynchronous task processing system built with Flask and Celery, deployed on AWS EKS using Terraform.

## Overview

This project demonstrates how to handle background tasks efficiently using asynchronous processing. Instead of executing long-running operations inside the main application, tasks are delegated to Celery workers to improve performance and responsiveness.

## Architecture

- Flask: Web API
- Celery: Background task processing
- Redis / RabbitMQ: Message broker
- Flower: Task monitoring
- Docker: Containerization
- Amazon ECR: Image registry
- Kubernetes (EKS): Orchestration
- Terraform: Infrastructure provisioning

## Tech Stack

- Python (Flask)
- Celery
- Redis / RabbitMQ
- Docker
- Kubernetes (EKS)
- Terraform
- AWS (ECR, VPC, IAM)

## Infrastructure

Provisioned with Terraform:
- VPC (public and private subnets)
- EKS cluster
- Managed node group
- IAM roles and policies

## Deployment Flow

1. Build Docker images
2. Push images to Amazon ECR
3. Provision infrastructure with Terraform
4. Configure kubectl to connect to EKS
5. Deploy using Kubernetes manifests

## Project Structure


.
├── terraform/
├── k8s/
├── compose/
├── app/
└── requirements/


## Key Learnings

- Deploying applications on Kubernetes (EKS)
- Infrastructure as Code with Terraform
- Container-based architecture
- Asynchronous processing with Celery
- Cloud-native system design
