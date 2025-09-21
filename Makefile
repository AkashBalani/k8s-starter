.PHONY: kind-up kind-down app-up app-down kubeconfig

    kind-up:
    kind create cluster --name dev --config kind/cluster.yaml

    kind-down:
    kind delete cluster --name dev

    app-up:
    kubectl apply -f k8s/hello-app.yaml

    app-down:
    kubectl delete -f k8s/hello-app.yaml || true

    kubeconfig:
    aws eks update-kubeconfig --region $(shell terraform -chdir=terraform output -raw region) --name $(shell terraform -chdir=terraform output -raw cluster_name)