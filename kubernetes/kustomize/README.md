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


```
$ kubectl get node scw-kapsule-multi-az-pool-nl-ams-1-c5121c81879 --template '{{range $k, $v := .metadata.labels}}{{printf "%s=%s\n" $k $v}}{{end}}'
beta.kubernetes.io/arch=amd64
beta.kubernetes.io/instance-type=DEV1-M
beta.kubernetes.io/os=linux
failure-domain.beta.kubernetes.io/region=nl-ams
failure-domain.beta.kubernetes.io/zone=nl-ams-1
k8s.scaleway.com/k8s=
k8s.scaleway.com/kapsule=77164349-ef82-4b97-aee6-79fecd6fff39
k8s.scaleway.com/managed=true
k8s.scaleway.com/multi-az=
k8s.scaleway.com/node=c5121c81-8798-4d9b-ae7a-9fdc23c15885
k8s.scaleway.com/pool=2375c87f-8d11-4866-a43c-fc5184240ada
k8s.scaleway.com/pool-name=pool-nl-ams-1
k8s.scaleway.com/prod=
k8s.scaleway.com/runtime=containerd
kubernetes.io/arch=amd64
kubernetes.io/hostname=scw-kapsule-multi-az-pool-nl-ams-1-c5121c81879
kubernetes.io/os=linux
node.kubernetes.io/instance-type=DEV1-M
topology.csi.scaleway.com/zone=nl-ams-1
topology.kubernetes.io/region=nl-ams
topology.kubernetes.io/zone=nl-ams-1
```