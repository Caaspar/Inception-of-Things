#!/bin/bash

k3d cluster delete mycluster

k3d cluster create mycluster -p "8888:30100@loadbalancer"

kubectl create namespace argocd
kubectl apply -n argocd --server-side --force-conflicts -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml

# echo "sleeping 15 seconds before port-forward..."
echo "Waiting the apply of argocd before port-forwarding it..."


kubectl rollout status deployment/argocd-server -n argocd --timeout=180s
# sleep 25

kubectl port-forward -n argocd  service/argocd-server 4242:80 &

echo "port-forward put on background..."

kubectl create namespace dev

echo "namespace created, now getting secret..."

kubectl get secret -n argocd argocd-initial-admin-secret -o yaml | awk -F': ' '/password/  {print $2}' | base64 --decode > mdp_argocd.txt

echo "secret got ! Applying the application yaml..."

kubectl apply -f ../application.yaml



echo "Apply done !"