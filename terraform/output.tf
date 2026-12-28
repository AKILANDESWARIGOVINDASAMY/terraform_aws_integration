output "ecr_repository_url" {
  description = "ECR repository URL"
  value       = aws_ecr_repository.tasktracker.repository_url
}

output "ecr_repository_name" {
  description = "ECR repository name"
  value       = aws_ecr_repository.tasktracker.name
}

output "cluster_name" {
  description = "clustername to show"
  value       = module.eks.cluster_name
}
output "node_group_name" {
  value = module.eks.node_group_name # print map details as list
}

output "vpc_id" {
  description = "vpc id"
  value       = module.vpc.vpc_id
}

output "subnet_ids" {
  description = "my subnet ids both"
  value       = module.vpc.subnet_ids
}

output "subnet_id_private" {
  description = "my subnet ids both"
  value       = module.vpc.subnet_id_private
}

output "internet_gateway_id" {
  value = module.vpc.internet_gateway_id
}
