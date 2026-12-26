#PVC creation may require this else this file not required.

#Install EKS Pod Identity Agent
data "aws_eks_addon" "pod_identity_agent" {

  cluster_name = module.eks.cluster_name

  addon_name = "eks-pod-identity-agent"

  depends_on = [
    module.eks
  ]
}


#Get your existing IAM role
/*data "aws_iam_role" "ebs_csi_role" {
  name = "AmazonEKS_EBS_CSI_DriverRole"
}*/


#Attach the required AWS IAM policy
/*resource "aws_iam_role_policy_attachment" "ebs_csi_policy" {
  role = data.aws_iam_role.ebs_csi_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonEBSCSIDriverPolicy"

}*/

resource "aws_iam_role" "AmazonEKS_EBS_CSI_DriverRole" {
  name = "AmazonEKS_EBS_CSI_DriverRole" # rolename

  assume_role_policy = jsonencode({ #Trust relationship 
    "Version" : "2012-10-17",
    "Statement" : [
      {
        "Effect" : "Allow",
        "Principal" : {
          "Service" : "pods.eks.amazonaws.com"
        },
        "Action" : [
          "sts:AssumeRole",
          "sts:TagSession"
        ]
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "AmazonEBSCSIDriverPolicyV2" {
  role       = aws_iam_role.AmazonEKS_EBS_CSI_DriverRole.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEBSCSIDriverPolicyV2" #policy arn ,AWS managed policy
}

#Create the Pod Identity association
resource "aws_eks_pod_identity_association" "ebs_csi" {

  cluster_name = module.eks.cluster_name

  namespace = "kube-system"

  service_account = "ebs-csi-controller-sa"

  role_arn = aws_iam_role.AmazonEKS_EBS_CSI_DriverRole.arn


  depends_on = [
    data.aws_eks_addon.pod_identity_agent
    # aws_iam_role_policy_attachment.ebs_csi_policy
  ]

}

#Install AWS EBS CSI Driver
resource "aws_eks_addon" "ebs_csi_driver" {

  cluster_name = module.eks.cluster_name

  addon_name = "aws-ebs-csi-driver"

  depends_on = [
    data.aws_eks_addon.pod_identity_agent,
    aws_eks_pod_identity_association.ebs_csi
  ]

}
