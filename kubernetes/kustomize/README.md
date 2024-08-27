51-159-9-20.lb.fr-par.scw.cloud

 kubectl.exe kustomize .\apps\ComMan-ws\env\PROD\



 kubectl create secret docker-registry sw-pull-secret --docker-username=nologin --docker-password=503506bf-45d9-4027-bbcd-1a969e212ec8

kubectl create secret docker-registry sw-pull-secret \
  --docker-server=rg.fr-par.scw.cloud \
  --docker-username=nologin \
  --docker-password=503506bf-45d9-4027-bbcd-1a969e212ec8 \
  --docker-email=your_email

docker login rg.fr-par.scw.cloud/ns-prj-sw -u nologin --password-stdin <<< "$SCW_SECRET_KEY"

docker build -f Dockerfile.base -t rg.fr-par.scw.cloud/ns-prj-sw/comman-image-python:latest . --no-cache
docker build -f Dockerfile.base -t localhost/comman-image-python:latest . --no-cache

docker pull ubuntu:latest
docker tag ubuntu:latest rg.fr-par.scw.cloud/ns-prj-sw/ubuntu:latest
docker push rg.fr-par.scw.cloud/ns-prj-sw/ubuntu:latest

http://backendapi.default.svc.cluster.local:8080

kubectl apply -k kustomize/apps/ComMan-ws/env/TEST
kubectl delete -k kustomize/apps/ComMan-ws/env/TEST

To configure using sed  or somthing else
if DEBUG:
    ALLOWED_HOSTS = ['*']
else:
    ALLOWED_HOSTS = os.getenv('ALLOWED_HOSTS', 'localhost').replace(' ', '').split(',')


### Steps to build and gen template to deploy
```
envsubst < PROD/kustomization.yaml > PROD/kustomization.template.yaml
mv PROD/kustomization.template.yaml PROD/kustomization.yaml
```

export KUBECONFIG=/c/Users/ossam/Downloads/kubeconfig-kapsule-multi-az.yaml