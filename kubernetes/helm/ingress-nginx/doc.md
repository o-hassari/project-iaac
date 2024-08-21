https://artifacthub.io/packages/helm/ingress-nginx/ingress-nginx

Doc scaleway : https://www.scaleway.com/en/docs/tutorials/proxy-protocol-v2-load-balancer/#configuring-proxy-protocol-for-ingress-nginx

helm.exe repo add ingress-nginx https://kubernetes.github.io/ingress-nginx

helm.exe repo update   

helm.exe show values ingress-nginx/ingress-nginx > values.yaml

For local test:
helm

helm upgrade --install ingress-nginx ingress-nginx \
  --repo https://kubernetes.github.io/ingress-nginx \
  --namespace ingress-nginx --create-namespace

C:\helm\helm.exe repo add ingress-nginx https://kubernetes.github.io/ingress-nginx
C:\helm\helm.exe repo update ingress-nginx

C:\helm\helm.exe install -f .\prod-values.yaml ingress-nginx ingress-nginx/ingress-nginx --namespace ingress-nginx --create-namespace
C:\helm\helm.exe uninstall ingress-nginx --namespace ingress-nginx