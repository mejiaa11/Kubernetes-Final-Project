set -euo pipefail

cd "$(dirname "$0")"

minikube start -p final-project

docker build -t jenkins-final:latest -f ../Dockerfile.jenkins ..
minikube -p final-project image load jenkins-final:latest

kubectl apply -f mysql-configmap.yaml -f mysql-secret.yaml -f mysql-pv.yaml -f mysql-pvc.yaml
kubectl apply -f mysql-deployment.yaml -f mysql-service.yaml
kubectl apply -f nexus-deployment.yaml -f nexus-service.yaml
kubectl apply -f jenkins-pvc.yaml
kubectl apply -f jenkins-deployment.yaml -f jenkins-service.yaml
kubectl apply -f network-policy.yaml

kubectl rollout status deployment/mysql
kubectl rollout status deployment/nexus
kubectl rollout status deployment/jenkins

kubectl get deployments,pods,svc,pvc