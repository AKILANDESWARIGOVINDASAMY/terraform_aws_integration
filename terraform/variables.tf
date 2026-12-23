variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-southeast-2"
}

variable "ecr_repository_name" {
  description = "aws ECR repo name"
  type        = string
  default     = "tasktracker"
}
/*variable "my_public_ip" {
  description = "Trusted public IP for EKS API access"
  type        = string
}*/
