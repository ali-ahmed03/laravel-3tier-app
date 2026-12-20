# Laravel production security group
resource "aws_security_group" "laravel" {
  name        = "laravel-3tier-sg"
  description = "launch-wizard-4 created 2026-10-22T17:03:25.203Z"
  vpc_id      = aws_vpc.main.id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
    prevent_destroy = true
  }
}

# Kubernetes security group
resource "aws_security_group" "kubernetes" {
  name        = "k8s-cluster-sg"
  description = "launch-wizard-4 created 2026-10-18T19:08:35.375Z"
  vpc_id      = aws_vpc.main.id

  ingress {
    from_port = 6443
    to_port   = 6443
    protocol  = "tcp"
    self      = true
  }

  ingress {
    from_port = 0
    to_port   = 0
    protocol  = "-1"
    self      = true
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["39.47.146.143/32"]
  }

  ingress {
    from_port = 8472
    to_port   = 8472
    protocol  = "udp"
    self      = true
  }

  ingress {
    from_port = 10250
    to_port   = 10250
    protocol  = "tcp"
    self      = true
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
    prevent_destroy = true
  }
}

# Terraform management security group
resource "aws_security_group" "terraform_management" {
  name        = "launch-wizard-6"
  description = "launch-wizard-6 created 2026-12-20T11:22:51.105Z"
  vpc_id      = aws_vpc.main.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["182.182.221.129/32"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
    prevent_destroy = true
  }
}

# Import existing security groups
import {
  to = aws_security_group.laravel
  id = "sg-088feb21245f2e25a"
}

import {
  to = aws_security_group.kubernetes
  id = "sg-01517a1f269de8285"
}

import {
  to = aws_security_group.terraform_management
  id = "sg-0e15900152f62541d"
}
