# Laravel production EC2 instance
resource "aws_instance" "laravel_production" {
  ami                         = data.aws_instance.laravel_production.ami
  instance_type               = data.aws_instance.laravel_production.instance_type
  subnet_id                   = data.aws_instance.laravel_production.subnet_id
  vpc_security_group_ids      = data.aws_instance.laravel_production.vpc_security_group_ids
  associate_public_ip_address = data.aws_instance.laravel_production.associate_public_ip_address

  lifecycle {
    prevent_destroy = true
    ignore_changes  = all
  }
}

# Kubernetes worker 1
resource "aws_instance" "kubernetes_worker1" {
  ami                         = data.aws_instance.kubernetes_worker1.ami
  instance_type               = data.aws_instance.kubernetes_worker1.instance_type
  subnet_id                   = data.aws_instance.kubernetes_worker1.subnet_id
  vpc_security_group_ids      = data.aws_instance.kubernetes_worker1.vpc_security_group_ids
  associate_public_ip_address = data.aws_instance.kubernetes_worker1.associate_public_ip_address

  lifecycle {
    prevent_destroy = true
    ignore_changes  = all
  }
}

# Kubernetes control plane
resource "aws_instance" "kubernetes_control" {
  ami                         = data.aws_instance.kubernetes_control.ami
  instance_type               = data.aws_instance.kubernetes_control.instance_type
  subnet_id                   = data.aws_instance.kubernetes_control.subnet_id
  vpc_security_group_ids      = data.aws_instance.kubernetes_control.vpc_security_group_ids
  associate_public_ip_address = data.aws_instance.kubernetes_control.associate_public_ip_address

  lifecycle {
    prevent_destroy = true
    ignore_changes  = all
  }
}

# Kubernetes worker 2
resource "aws_instance" "kubernetes_worker2" {
  ami                         = data.aws_instance.kubernetes_worker2.ami
  instance_type               = data.aws_instance.kubernetes_worker2.instance_type
  subnet_id                   = data.aws_instance.kubernetes_worker2.subnet_id
  vpc_security_group_ids      = data.aws_instance.kubernetes_worker2.vpc_security_group_ids
  associate_public_ip_address = data.aws_instance.kubernetes_worker2.associate_public_ip_address

  lifecycle {
    prevent_destroy = true
    ignore_changes  = all
  }
}

# Terraform management EC2 instance
resource "aws_instance" "terraform_management" {
  ami                         = data.aws_instance.terraform_management.ami
  instance_type               = data.aws_instance.terraform_management.instance_type
  subnet_id                   = data.aws_instance.terraform_management.subnet_id
  vpc_security_group_ids      = data.aws_instance.terraform_management.vpc_security_group_ids
  associate_public_ip_address = data.aws_instance.terraform_management.associate_public_ip_address

  lifecycle {
    prevent_destroy = true
    ignore_changes  = all
  }
}

# Import existing EC2 instances into Terraform state
import {
  to = aws_instance.laravel_production
  id = "i-06af11c9937db4e73"
}

import {
  to = aws_instance.kubernetes_worker1
  id = "i-093f319b65b35ab83"
}

import {
  to = aws_instance.kubernetes_control
  id = "i-0766a8d9e8ec48d4c"
}

import {
  to = aws_instance.kubernetes_worker2
  id = "i-0df486c61ba9663fe"
}

import {
  to = aws_instance.terraform_management
  id = "i-01c9098a0b22f5199"
}
