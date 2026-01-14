#!/usr/bin/env bash
set -e

NAME="kubernetes-demo-api"
USERNAME="manojkumar1177"
IMAGE="$USERNAME/$NAME:latest"

echo "🔨 Building Docker image..."
docker build -t $IMAGE .

echo "🚀 Pushing image to Docker Hub..."
docker push $IMAGE

echo "☸️  Applying Kubernetes manifests..."
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "📦 Pods:"
kubectl get pods

echo "🌐 Services:"
kubectl get services

echo "🔍 Main service details:"
kubectl get services ${NAME}-service
