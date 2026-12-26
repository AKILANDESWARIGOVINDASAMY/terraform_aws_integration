To use ingress install Amazon Load Balancer Controller
https://docs.aws.amazon.com/en_en/eks/latest/userguide/lbc-manifest.html

In the deployment :controller.yaml file, update below settings

args: - --cluster-name=task-tracker-my-cluster - --aws-region=ap-southeast-2 - --aws-vpc-id=$myVPCID

**install argocd for kubernetes deployment**

kubectl create namespace argocd
kubectl apply -n argocd \
  -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
  
  
  kubectl patch svc argocd-server \
  -n argocd \
  -p '{"spec":{"type":"LoadBalancer"}}'
