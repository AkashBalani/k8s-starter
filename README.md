# k8s-starter

A batteries-included starter to learn Kubernetes locally and deploy a managed cluster on AWS EKS with Terraform.

## What’s inside
- **kind/**: Local cluster config for [Kind](https://kind.sigs.k8s.io/)
- **k8s/**: A simple demo Deployment + Service
- **terraform/**: Terraform for an EKS cluster (using popular community modules)
- **scripts/**: Quality-of-life helpers
- **.github/workflows/**: Optional Terraform plan on pull requests

---

## Quickstart (Local with Kind)

1. Install prerequisites (macOS):
   ```bash
   brew install kind kubectl helm
   ```

2. Create a local cluster:
   ```bash
   kind create cluster --name dev --config kind/cluster.yaml
   kubectl get nodes
   ```

3. Deploy the demo app:
   ```bash
   kubectl apply -f k8s/hello-app.yaml
   kubectl get svc hello-app -o wide
   ```

   If you used this repo’s `kind/cluster.yaml`, port 8080 on your machine maps to NodePort `30080`.
   Visit: <http://localhost:8080>

4. Tear down when done:
   ```bash
   kind delete cluster --name dev
   ```

---

## Quickstart (AWS EKS with Terraform)

1. Install prerequisites:
   ```bash
   brew install awscli terraform kubectl helm
   ```

2. Authenticate to AWS (pick one):
   - With SSO:
     ```bash
     aws configure sso
     ```
   - With keys (least preferred):
     ```bash
     aws configure
     ```

3. Deploy the EKS cluster:
   ```bash
   cd terraform
   terraform init
   terraform plan -out tfplan
   terraform apply tfplan
   ```

4. Update kubeconfig and test:
   ```bash
   aws eks update-kubeconfig --region $(terraform output -raw region) --name $(terraform output -raw cluster_name)
   kubectl get nodes
   ```

5. Deploy the demo app:
   ```bash
   kubectl apply -f ../k8s/hello-app.yaml
   kubectl get svc hello-app -o wide
   ```

6. Clean up (when you’re done with the cluster):
   ```bash
   terraform destroy
   ```

---

## Git: create and push the repo

```bash
git init -b main
git add .
git commit -m "feat: k8s starter (kind + EKS + demo app)"
# Create a remote repo first (GitHub, GitLab, etc.), then:
git remote add origin <YOUR_REMOTE_URL>
git push -u origin main
```

---

## Notes
- Terraform code is intentionally minimal and uses widely-adopted community modules.
- For production, consider:
  - IRSA, cluster-autoscaler, external-dns, ALB Ingress Controller (AWS Load Balancer Controller), metrics-server
  - Multiple node groups, taints/tolerations, managed add-ons, and private cluster endpoints
  - Separate state backends (S3 + DynamoDB) and CI workflows