# Terraform IAM Users, Groups and Policies

## Overview
Created AWS IAM users, groups, and policies using Terraform, demonstrating identity and access management automation.

## Tools Used
- Terraform v1.15.3
- AWS IAM
- AWS S3 (Remote Backend)

## Resources Created
- 2 IAM Users (dev-user, ops-user)
- 1 IAM Group (dev-group)
- 1 IAM Policy (S3 read access)
- Group membership and policy attachment

## Files
- `main.tf` - IAM resources
- `outputs.tf` - Output values
- `backend.tf` - S3 remote backend configuration

## How to Run
```bash
terraform init
terraform plan
terraform apply
```
