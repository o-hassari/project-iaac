https://artifacthub.io/packages/helm/ingress-nginx/ingress-nginx


helm.exe repo add ingress-nginx https://kubernetes.github.io/ingress-nginx

helm.exe repo update   

helm.exe show values ingress-nginx/ingress-nginx > values.yaml

For local test:
helm

helm upgrade --install ingress-nginx ingress-nginx \
  --repo https://kubernetes.github.io/ingress-nginx \
  --namespace ingress-nginx --create-namespace