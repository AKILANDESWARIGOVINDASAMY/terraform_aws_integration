variable "kubernetes_version" {
  description = "kubernetes version"
  default     = 1.33
}
variable "vpc_id" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "subnet_id_private" {
  type = list(string)
}

/*variable "my_public_ip" {
  description = "Trusted public IP for EKS API access"
  type        = string
}

variable "application_ports" {
  description = "Application Pod target ports"
  type        = set(string)
  default     = [3000, 5000, 9090]
}
*/
