To use ingress install Amazon Load Balancer Controller
https://docs.aws.amazon.com/en_en/eks/latest/userguide/lbc-manifest.html

In the deployment :controller.yaml file, update below settings

args: - --cluster-name=task-tracker-my-cluster - --aws-region=ap-southeast-2 - --aws-vpc-id=$myVPCID
