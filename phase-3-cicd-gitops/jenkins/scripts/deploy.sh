#!/bin/bash

set -e

NAMESPACE="default"

echo "🚀 Deploying sample-app to namespace: $NAMESPACE"

kubectl apply -f manifests/deployment.yaml -n "$NAMESPACE"
kubectl apply -f manifests/service.yaml -n "$NAMESPACE"

echo "Deployment applied using kubectl"
