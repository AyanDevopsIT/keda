KEDA Terraform Deployment

This Terraform stack deploys an AWS EKS cluster and installs KEDA via Helm.

What it does:
- Creates AWS VPC + subnets
- Creates EKS cluster + node group
- Installs KEDA Helm chart

Forge integration:
- `.forge/deploy.sh` provisions everything and outputs cluster info
- `.forge/destroy.sh` destroys all resources

After deployment:
- Run the kubeconfig output command:
  aws eks update-kubeconfig --name <CLUSTER_NAME> --region <AWS_REGION>
- Verify KEDA:
  kubectl get pods -n keda