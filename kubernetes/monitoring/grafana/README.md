Specify Loadbalancer URL in Values.yaml file

helm repo add grafana-community https://grafana-community.github.io/helm-charts

helm install RELEASE-NAME grafana-community/grafana -n monitoring -f values.yaml
