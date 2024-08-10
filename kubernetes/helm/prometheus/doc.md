https://github.com/prometheus-community/helm-charts
https://github.com/prometheus-community/helm-charts/blob/main/charts/kube-prometheus-stack/values.yaml

To add the repository:
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts

To see charts:
helm search repo prometheus-community

To show values:
helm show values prometheus-community/kube-prometheus-stack

To install:
kubectl create namespace prometheus

helm install prometheus prometheus-community/kube-prometheus-stack -f values.yaml --namespace prometheus

To uninstall:

helm list -n prometheus

helm uninstall prometheus -n prometheus

Optional: kubectl delete namespace prometheus

Check uninstall: helm list -n prometheus

Check Kubernetes resources: kubectl get all -n prometheus

Optional, clean up configurations: kubectl delete configmap prometheus-config -n prometheus


Chat Helper: https://chatgpt.com/share/5b1f1859-8bc3-493f-9a1c-b71dcb7f0ea1

