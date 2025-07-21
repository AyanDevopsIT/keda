#!/bin/bash
set -e

echo "Destroying AWS EKS + KEDA..."
terraform -chdir=infra destroy -auto-approve
echo "All resources removed."