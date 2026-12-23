module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"
  region  = "ap-southeast-2"

  name               = "task-tracker-my-cluster"
  kubernetes_version = "1.33"

  addons = {
    coredns = { before_compute = true }
    eks-pod-identity-agent = {
      before_compute = true
    }
    kube-proxy = { before_compute = true }
    vpc-cni = {
      before_compute = true
    }
  }

  # Optional    
  # EKS API endpoint configuration
  endpoint_public_access  = true
  endpoint_private_access = true

  # allow only my IP
  #endpoint_public_access_cidrs = [var.my_public_ip]

  # Optional: Adds the current caller identity as an administrator via cluster access entry
  enable_cluster_creator_admin_permissions = true

  vpc_id     = var.vpc_id
  subnet_ids = var.subnet_ids

  # EKS Managed Node Group(s)
  eks_managed_node_groups = {
    public_nodes = {
      # Starting on 1.30, AL2023 is the default AMI type for EKS managed node groups
      ami_type               = "AL2023_x86_64_STANDARD"
      instance_types         = ["t3.small"]
      vpc_security_group_ids = [aws_security_group.all_worker_mgmt.id]
      subnet_ids             = var.subnet_ids

      min_size     = 3
      max_size     = 3
      desired_size = 3
    }

    /* # One worker node in private subnet
    private_nodes = {
      name                   = "private-node-group"
      ami_type               = "AL2023_x86_64_STANDARD"
      instance_types         = ["t3.small"]
      vpc_security_group_ids = [aws_security_group.eks_nodes_sg.id]

      subnet_ids = var.subnet_id_private

      instance_types = ["t3.small"]

      min_size     = 1
      max_size     = 1
      desired_size = 1

      associate_public_ip_address = false
    }*/

  }

  tags = {
    Environment = "dev"
    Terraform   = "true"

  }

}

