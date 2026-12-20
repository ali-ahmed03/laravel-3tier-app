output "aws_account_id" {
  description = "AWS account ID used by Terraform."
  value       = data.aws_caller_identity.current.account_id
}

output "aws_caller_arn" {
  description = "IAM identity used by Terraform."
  value       = data.aws_caller_identity.current.arn
}

output "aws_region" {
  description = "AWS region used by Terraform."
  value       = data.aws_region.current.region
}

output "existing_ec2_instance_ids" {
  description = "IDs of running and stopped EC2 instances."
  value       = data.aws_instances.existing.ids
}

output "vpc_details" {
  description = "Details of the existing VPC."
  value = {
    id         = data.aws_vpc.existing.id
    cidr_block = data.aws_vpc.existing.cidr_block
    is_default = data.aws_vpc.existing.default
  }
}

output "subnet_details" {
  description = "Details of the existing subnets."
  value = {
    subnet_b = {
      id                = data.aws_subnet.subnet_b.id
      cidr_block        = data.aws_subnet.subnet_b.cidr_block
      availability_zone = data.aws_subnet.subnet_b.availability_zone
    }
    subnet_c = {
      id                = data.aws_subnet.subnet_c.id
      cidr_block        = data.aws_subnet.subnet_c.cidr_block
      availability_zone = data.aws_subnet.subnet_c.availability_zone
    }
  }
}

output "internet_gateway_id" {
  description = "Existing Internet Gateway ID."
  value       = data.aws_internet_gateway.existing.id
}

output "main_route_table" {
  description = "Existing main route table."
  value = {
    id     = data.aws_route_table.main.id
    routes = data.aws_route_table.main.routes
  }
}

output "security_group_ids" {
  description = "Existing security group IDs."
  value = {
    laravel              = data.aws_security_group.laravel.id
    kubernetes           = data.aws_security_group.kubernetes.id
    terraform_management = data.aws_security_group.terraform_management.id
  }
}
output "ec2_instance_inventory" {
  description = "Detailed inventory of existing EC2 instances."

  value = {
    laravel_production = {
      id                = data.aws_instance.laravel_production.id
      name              = data.aws_instance.laravel_production.tags["Name"]
      state             = data.aws_instance.laravel_production.instance_state
      instance_type     = data.aws_instance.laravel_production.instance_type
      availability_zone = data.aws_instance.laravel_production.availability_zone
      private_ip        = data.aws_instance.laravel_production.private_ip
      public_ip         = data.aws_instance.laravel_production.public_ip
      subnet_id         = data.aws_instance.laravel_production.subnet_id
      security_groups   = data.aws_instance.laravel_production.vpc_security_group_ids
    }

    kubernetes_worker1 = {
      id                = data.aws_instance.kubernetes_worker1.id
      name              = data.aws_instance.kubernetes_worker1.tags["Name"]
      state             = data.aws_instance.kubernetes_worker1.instance_state
      instance_type     = data.aws_instance.kubernetes_worker1.instance_type
      availability_zone = data.aws_instance.kubernetes_worker1.availability_zone
      private_ip        = data.aws_instance.kubernetes_worker1.private_ip
      public_ip         = data.aws_instance.kubernetes_worker1.public_ip
      subnet_id         = data.aws_instance.kubernetes_worker1.subnet_id
      security_groups   = data.aws_instance.kubernetes_worker1.vpc_security_group_ids
    }

    kubernetes_control = {
      id                = data.aws_instance.kubernetes_control.id
      name              = data.aws_instance.kubernetes_control.tags["Name"]
      state             = data.aws_instance.kubernetes_control.instance_state
      instance_type     = data.aws_instance.kubernetes_control.instance_type
      availability_zone = data.aws_instance.kubernetes_control.availability_zone
      private_ip        = data.aws_instance.kubernetes_control.private_ip
      public_ip         = data.aws_instance.kubernetes_control.public_ip
      subnet_id         = data.aws_instance.kubernetes_control.subnet_id
      security_groups   = data.aws_instance.kubernetes_control.vpc_security_group_ids
    }

    kubernetes_worker2 = {
      id                = data.aws_instance.kubernetes_worker2.id
      name              = data.aws_instance.kubernetes_worker2.tags["Name"]
      state             = data.aws_instance.kubernetes_worker2.instance_state
      instance_type     = data.aws_instance.kubernetes_worker2.instance_type
      availability_zone = data.aws_instance.kubernetes_worker2.availability_zone
      private_ip        = data.aws_instance.kubernetes_worker2.private_ip
      public_ip         = data.aws_instance.kubernetes_worker2.public_ip
      subnet_id         = data.aws_instance.kubernetes_worker2.subnet_id
      security_groups   = data.aws_instance.kubernetes_worker2.vpc_security_group_ids
    }

    terraform_management = {
      id                = data.aws_instance.terraform_management.id
      name              = data.aws_instance.terraform_management.tags["Name"]
      state             = data.aws_instance.terraform_management.instance_state
      instance_type     = data.aws_instance.terraform_management.instance_type
      availability_zone = data.aws_instance.terraform_management.availability_zone
      private_ip        = data.aws_instance.terraform_management.private_ip
      public_ip         = data.aws_instance.terraform_management.public_ip
      subnet_id         = data.aws_instance.terraform_management.subnet_id
      security_groups   = data.aws_instance.terraform_management.vpc_security_group_ids
    }
  }
}
output "ebs_volume_inventory" {
  description = "Inventory of existing EBS volumes."

  value = {
    laravel_production = {
      id                = data.aws_ebs_volume.laravel.id
      size_gib          = data.aws_ebs_volume.laravel.size
      type              = data.aws_ebs_volume.laravel.volume_type
      encrypted         = data.aws_ebs_volume.laravel.encrypted
      availability_zone = data.aws_ebs_volume.laravel.availability_zone
    }

    kubernetes_control = {
      id                = data.aws_ebs_volume.kubernetes_control.id
      size_gib          = data.aws_ebs_volume.kubernetes_control.size
      type              = data.aws_ebs_volume.kubernetes_control.volume_type
      encrypted         = data.aws_ebs_volume.kubernetes_control.encrypted
      availability_zone = data.aws_ebs_volume.kubernetes_control.availability_zone
    }

    kubernetes_worker1 = {
      id                = data.aws_ebs_volume.kubernetes_worker1.id
      size_gib          = data.aws_ebs_volume.kubernetes_worker1.size
      type              = data.aws_ebs_volume.kubernetes_worker1.volume_type
      encrypted         = data.aws_ebs_volume.kubernetes_worker1.encrypted
      availability_zone = data.aws_ebs_volume.kubernetes_worker1.availability_zone
    }

    kubernetes_worker2 = {
      id                = data.aws_ebs_volume.kubernetes_worker2.id
      size_gib          = data.aws_ebs_volume.kubernetes_worker2.size
      type              = data.aws_ebs_volume.kubernetes_worker2.volume_type
      encrypted         = data.aws_ebs_volume.kubernetes_worker2.encrypted
      availability_zone = data.aws_ebs_volume.kubernetes_worker2.availability_zone
    }

    terraform_management = {
      id                = data.aws_ebs_volume.terraform_management.id
      size_gib          = data.aws_ebs_volume.terraform_management.size
      type              = data.aws_ebs_volume.terraform_management.volume_type
      encrypted         = data.aws_ebs_volume.terraform_management.encrypted
      availability_zone = data.aws_ebs_volume.terraform_management.availability_zone
    }
  }
}
