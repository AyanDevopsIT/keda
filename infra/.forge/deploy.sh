#!/bin/bash

# REQUIRES: aws
# OUTPUTS: prometheus
# OUTPUTS: grafana

set -e

echo "Deploying AWS EKS + KEDA..."

terraform -chdir=infra init
terraform -chdir=infra apply -auto-approve

echo "Deployment complete!"
echo "CLUSTER_NAME=$(terraform -chdir=infra output -raw cluster_name)"
echo "KEDA_VERSION=$(terraform -chdir=infra output -raw keda_version)"
echo "KUBECONFIG_COMMAND=$(terraform -chdir=infra output -raw kubeconfig_command)"