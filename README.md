# Project Bedrock - Cloud Engineering Capstone

## Architecture

Project Bedrock deploys Google Online Boutique on Amazon EKS in us-east-1.

Infrastructure includes:
- VPC project-bedrock-vpc with public and private subnets across two Availability Zones.
- One NAT Gateway.
- Application Load Balancer.
- EKS cluster project-bedrock-cluster running Kubernetes 1.37.
- Managed node group bedrock-nodes.
- 11 Amazon ECR application repositories.
- Amazon ElastiCache Redis for cart storage.
- AWS Secrets Manager for Redis connection configuration.
- GitHub Actions using AWS IAM OIDC.
- Prometheus and Grafana monitoring using kube-prometheus-stack.

The shopping assistant service is excluded. Redis runs externally through ElastiCache.

Terraform state is stored in the encrypted S3 bucket bedrock-tfstate-altsoebar0260269, using key project-bedrock/terraform.tfstate and S3 state locking.

## Prerequisites

Required tools:
- Terraform 1.5 or later.
- AWS CLI.
- Docker.
- kubectl.
- Helm.
- Git.

Deployment region: us-east-1.
Expected AWS account: 113903681932.

Verify the AWS identity before deployment:

```powershell
aws sts get-caller-identity
aws configure get region

```powershell
aws sts get-caller-identity
aws configure get region
Rehearsal on the AWS Emulator
The emulator rehearsal uses a separate local Terraform state and emulator-specific provider endpoints. It must not use or modify the production S3 backend.

From the terraform directory, use the emulator configuration and credentials supplied for the assessment. Set the emulator-specific TF_DATA_DIR before initialization.

The rehearsal evidence is saved in:
- evidence/emulator-apply.txt
- evidence/emulator-replan.txt
The apply log records successful resource creation. The re-plan log confirms that no further changes are required.
Deploy
The production infrastructure is managed with Terraform in the terraform directory and deployed to AWS in us-east-1.

The production Terraform backend uses the encrypted S3 state bucket and S3 lockfile. Do not use the emulator override when accessing production state.

The Online Boutique application is deployed to the EKS cluster using the Helm chart and the EKS values file. Redis cart storage is provided by Amazon ElastiCache.
Pipeline
GitHub Actions provides the CI/CD workflows.
- The deployment workflow builds and pushes the 11 required service images to Amazon ECR.
- Images are built for linux/amd64 and tagged with the Git commit SHA.
- The workflow deploys the application to Amazon EKS using Helm.
- AWS access uses GitHub Actions OIDC and the bedrock-github-actions IAM role.
- The Terraform workflow validates and plans infrastructure changes on pull requests and applies changes after merges to the main branch.
Teardown
Follow the assessment teardown order:
1. Delete the Kubernetes ingress and wait for the Application Load Balancer to be removed.
2. Uninstall the monitoring, Online Boutique, and AWS Load Balancer Controller Helm releases.
3. Run terraform destroy from the production Terraform configuration after ensuring the emulator override is not active.
4. After grading is published, remove any remaining grader access keys and empty and delete the Terraform state bucket as required.
Do not destroy the deployed resources before the grading period has ended.


```powershell
aws sts get-caller-identity
aws configure get region
```

## Rehearsal on the AWS Emulator

The emulator rehearsal uses a separate local Terraform state and emulator-specific provider endpoints. It must not use or modify the production S3 backend.

From the `terraform` directory, use the emulator configuration and credentials supplied for the assessment. Set the emulator-specific `TF_DATA_DIR` before initialization.

The rehearsal evidence is saved in:
- `evidence/emulator-apply.txt`
- `evidence/emulator-replan.txt`

The apply log records successful resource creation. The re-plan log confirms that no further changes are required.

## Deploy

The production infrastructure is managed with Terraform in the `terraform` directory and deployed to AWS in `us-east-1`.

The production Terraform backend uses the encrypted S3 state bucket and S3 lockfile. Do not use the emulator override when accessing production state.

The Online Boutique application is deployed to the EKS cluster using the Helm chart and the EKS values file. Redis cart storage is provided by Amazon ElastiCache.

## Pipeline

GitHub Actions provides the CI/CD workflows.

- The deployment workflow builds and pushes the 11 required service images to Amazon ECR.
- Images are built for linux/amd64 and tagged with the Git commit SHA.
- The workflow deploys the application to Amazon EKS using Helm.
- AWS access uses GitHub Actions OIDC and the `bedrock-github-actions` IAM role.
- The Terraform workflow validates and plans infrastructure changes on pull requests and applies changes after merges to the main branch.

## Teardown

Follow the assessment teardown order:

1. Delete the Kubernetes ingress and wait for the Application Load Balancer to be removed.
2. Uninstall the monitoring, Online Boutique, and AWS Load Balancer Controller Helm releases.
3. Run `terraform destroy` from the production Terraform configuration after ensuring the emulator override is not active.
4. After grading is published, remove any remaining grader access keys and empty and delete the Terraform state bucket as required.

Do not destroy the deployed resources before the grading period has ended.
