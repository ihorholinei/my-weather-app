#!/bin/bash
# Cleanup script for local Terraform state and cache files (recursively)

echo "Cleaning up local Terraform state and cache files..."

find . -type d -name ".terraform" -exec rm -rf {} +
find . -type f -name "terraform.tfstate" -delete
find . -type f -name "terraform.tfstate.backup" -delete
find . -type f -name "*.tfplan" -delete

echo "Done. State is managed remotely in S3."