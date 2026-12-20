# AWS Infrastructure Management with Terraform

## Overview
Terraform project for importing, tracking, and inventorying existing AWS infrastructure in eu-north-1.

## Tools
- Terraform
- AWS CLI
- AWS EC2 IAM Role
- HashiCorp AWS Provider

## Infrastructure
- VPC and subnets
- Internet Gateway and route table
- Three Security Groups
- Five EC2 instances
- Five EBS volumes

## Implementation
Existing AWS resources were imported into Terraform state using declarative import blocks.

Terraform data sources retrieve infrastructure information, and outputs provide account, networking, security group, EC2, and EBS inventory details.

EC2 resources include lifecycle protections to prevent accidental modifications or destruction during this inventory-focused implementation.

## Verification
The following commands passed:
- terraform fmt -check
- terraform validate
- terraform plan

Final plan: No changes. Your infrastructure matches the configuration.

No infrastructure was added, modified, or destroyed during final verification.

## Security and State
- AWS access uses an EC2 IAM role with read-only permissions.
- No AWS access keys are stored in the project.
- Terraform state is stored locally on the management EC2.
- State, variable, and plan files are excluded through .gitignore.
- Never commit Terraform state files.

## Scope
This project demonstrates importing and tracking existing AWS infrastructure. It is an infrastructure inventory and state-management implementation, not a complete from-scratch provisioning template.
