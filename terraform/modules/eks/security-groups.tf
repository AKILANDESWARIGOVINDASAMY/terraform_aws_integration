resource "aws_security_group" "all_worker_mgmt" {
  vpc_id = var.vpc_id
}

resource "aws_security_group_rule" "all_worker_mgmt_ingress" {
  description       = "allow inbound traffic from eks"
  from_port         = 0
  protocol          = "-1"
  to_port           = 0
  security_group_id = aws_security_group.all_worker_mgmt.id
  type              = "ingress"
  cidr_blocks = [
    "10.0.0.0/16",
    "172.16.0.0/12",
    "192.168.0.0/16",
  ]
}

resource "aws_security_group_rule" "all_worker_mgmt_egress" {
  description       = "allow outbound traffic to anywhere"
  from_port         = 0
  protocol          = "-1"
  security_group_id = aws_security_group.all_worker_mgmt.id
  to_port           = 0
  type              = "egress"
  cidr_blocks       = ["0.0.0.0/0"]
}






/*
# ==========================================
# 1. ALB SECURITY GROUP
# ==========================================

resource "aws_security_group" "alb_sg" {
  name        = "tasktracker-alb-sg"
  description = "Allow HTTPS and HTTP traffic to ALB"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTPS from internet"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Optional: HTTP to HTTPS redirect
  ingress {
    description = "HTTP from internet"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Traffic to EKS worker nodes"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "tasktracker-alb-sg"
  }
}


# ==========================================
# 2. EKS WORKER NODE SECURITY GROUP
# ==========================================

resource "aws_security_group" "eks_nodes_sg" {
  name        = "tasktracker-eks-nodes-sg"
  description = "Restrict worker node inbound traffic"
  vpc_id      = var.vpc_id

  # Application traffic ONLY from ALB its not required as ALB connecting to pods clusterIP


  # Outbound connectivity
  egress {
    description = "Outbound connectivity"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "tasktracker-eks-nodes-sg"
  }
}


# ==========================================
# APPLICATION PORTS
# ==========================================



# ==========================================
# 3. ALB TO APPLICATION POD PORTS
# ==========================================

resource "aws_vpc_security_group_ingress_rule" "alb_to_pods" {
  for_each = var.application_ports

  security_group_id            = aws_security_group.eks_nodes_sg.id
  referenced_security_group_id = aws_security_group.alb_sg.id

  description = "Allow ALB traffic to application port ${each.value}"

  ip_protocol = "tcp"
  from_port   = tonumber(each.value)
  to_port     = tonumber(each.value)
}

resource "aws_vpc_security_group_ingress_rule" "cluster_api_from_workers" {
  security_group_id            = module.eks.cluster_security_group_id
  referenced_security_group_id = aws_security_group.eks_nodes_sg.id

  ip_protocol = "tcp"
  from_port   = 443
  to_port     = 443

  description = "Allow worker nodes to access the EKS API"
}

resource "aws_vpc_security_group_ingress_rule" "worker_kubelet_from_cluster" {
  security_group_id            = aws_security_group.eks_nodes_sg.id
  referenced_security_group_id = module.eks.cluster_security_group_id

  ip_protocol = "tcp"
  from_port   = 10250
  to_port     = 10250

  description = "Allow EKS control plane to access worker kubelet"
}

*/
