data "aws_caller_identity" "current" {}

output "region" {
  description = "AWS deployment region."
  value       = var.aws_region
}

output "cluster_name" {
  description = "EKS cluster name."
  value       = aws_eks_cluster.bedrock.name
}

output "cluster_endpoint" {
  description = "EKS cluster API endpoint."
  value       = aws_eks_cluster.bedrock.endpoint
}

output "vpc_id" {
  description = "Project Bedrock VPC ID."
  value       = aws_vpc.bedrock.id
}

output "ecr_repository_prefix" {
  description = "Full ECR repository prefix."
  value       = "${data.aws_caller_identity.current.account_id}.dkr.ecr.${var.aws_region}.amazonaws.com/project-bedrock"
}

output "redis_endpoint" {
  description = "Redis endpoint address."
  value       = aws_elasticache_cluster.bedrock.cache_nodes[0].address
}

output "redis_secret_name" {
  description = "Redis connection secret name."
  value       = aws_secretsmanager_secret.cart_redis.name
}

output "github_actions_role_arn" {
  description = "GitHub Actions IAM role ARN."
  value       = aws_iam_role.bedrock_github_actions.arn
}
