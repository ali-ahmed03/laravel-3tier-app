data "aws_caller_identity" "current" {}

data "aws_region" "current" {}

# Discover existing EC2 instances
data "aws_instances" "existing" {
  instance_state_names = ["running", "stopped"]
}

# Discover the existing VPC
data "aws_vpc" "existing" {
  id = "vpc-0312c3595a689c03f"
}

# Discover existing subnets
data "aws_subnet" "subnet_b" {
  id = "subnet-06c10d2be4a17be66"
}

data "aws_subnet" "subnet_c" {
  id = "subnet-0f26f68ae2ac886d1"
}

# Discover the Internet Gateway
data "aws_internet_gateway" "existing" {
  internet_gateway_id = "igw-0efe6e4198a018e79"
}

# Discover the main route table
data "aws_route_table" "main" {
  route_table_id = "rtb-0c5933ed55b29d146"
}

# Discover existing security groups
data "aws_security_group" "laravel" {
  id = "sg-088feb21245f2e25a"
}

data "aws_security_group" "kubernetes" {
  id = "sg-01517a1f269de8285"
}

data "aws_security_group" "terraform_management" {
  id = "sg-0e15900152f62541d"
}
# Discover Laravel production EC2 instance
data "aws_instance" "laravel_production" {
  instance_id = "i-06af11c9937db4e73"
}

# Discover Kubernetes worker 1
data "aws_instance" "kubernetes_worker1" {
  instance_id = "i-093f319b65b35ab83"
}

# Discover Kubernetes control plane
data "aws_instance" "kubernetes_control" {
  instance_id = "i-0766a8d9e8ec48d4c"
}

# Discover Kubernetes worker 2
data "aws_instance" "kubernetes_worker2" {
  instance_id = "i-0df486c61ba9663fe"
}

# Discover Terraform management EC2 instance
data "aws_instance" "terraform_management" {
  instance_id = "i-01c9098a0b22f5199"
}
# Discover Laravel production EBS volume
data "aws_ebs_volume" "laravel" {
  most_recent = true

  filter {
    name   = "volume-id"
    values = ["vol-0ed890accd63f186e"]
  }
}

# Discover Kubernetes control plane EBS volume
data "aws_ebs_volume" "kubernetes_control" {
  most_recent = true

  filter {
    name   = "volume-id"
    values = ["vol-075e20950e53e16e8"]
  }
}

# Discover Kubernetes worker 1 EBS volume
data "aws_ebs_volume" "kubernetes_worker1" {
  most_recent = true

  filter {
    name   = "volume-id"
    values = ["vol-0d033476313482a5d"]
  }
}

# Discover Kubernetes worker 2 EBS volume
data "aws_ebs_volume" "kubernetes_worker2" {
  most_recent = true

  filter {
    name   = "volume-id"
    values = ["vol-0f5ecbc25927f762c"]
  }
}

# Discover Terraform management EBS volume
data "aws_ebs_volume" "terraform_management" {
  most_recent = true

  filter {
    name   = "volume-id"
    values = ["vol-061a98dd8ba6bbd39"]
  }
}
# Manage the existing VPC through Terraform
resource "aws_vpc" "main" {
  cidr_block = data.aws_vpc.existing.cidr_block
  tags       = data.aws_vpc.existing.tags

  lifecycle {
    prevent_destroy = true
  }
}

# Import the existing AWS VPC into Terraform management
import {
  to = aws_vpc.main
  id = "vpc-0312c3595a689c03f"
}
# Manage the existing Internet Gateway through Terraform
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  lifecycle {
    prevent_destroy = true
  }
}

# Import the existing Internet Gateway
import {
  to = aws_internet_gateway.main
  id = "igw-0efe6e4198a018e79"
}
# Manage the existing main route table
resource "aws_route_table" "main" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }

  lifecycle {
    prevent_destroy = true
  }
}

# Import the existing route table
import {
  to = aws_route_table.main
  id = "rtb-0c5933ed55b29d146"
}
resource "aws_subnet" "subnet_b" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = data.aws_subnet.subnet_b.cidr_block
  availability_zone       = data.aws_subnet.subnet_b.availability_zone
  map_public_ip_on_launch = data.aws_subnet.subnet_b.map_public_ip_on_launch
  tags                    = data.aws_subnet.subnet_b.tags

  lifecycle {
    prevent_destroy = true
  }
}

import {
  to = aws_subnet.subnet_b
  id = "subnet-06c10d2be4a17be66"
}

resource "aws_subnet" "subnet_c" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = data.aws_subnet.subnet_c.cidr_block
  availability_zone       = data.aws_subnet.subnet_c.availability_zone
  map_public_ip_on_launch = data.aws_subnet.subnet_c.map_public_ip_on_launch
  tags                    = data.aws_subnet.subnet_c.tags

  lifecycle {
    prevent_destroy = true
  }
}

import {
  to = aws_subnet.subnet_c
  id = "subnet-0f26f68ae2ac886d1"
}
