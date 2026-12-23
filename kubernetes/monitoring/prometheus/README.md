In Values.yaml file we can pass required configuration
Specify Loadbalancer URL

helm repo add prometheus-community https://prometheus-community.github.io/helm-charts

install : helm install prometheus prometheus-community/prometheus \
 -n monitoring \
 -f values.yaml
