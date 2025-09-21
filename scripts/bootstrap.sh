#!/usr/bin/env bash
set -euo pipefail
echo "Bootstrapping local kind cluster and demo app..."
kind create cluster --name dev --config kind/cluster.yaml
kubectl apply -f k8s/hello-app.yaml
echo "Done. Open http://localhost:8080 to see the demo."