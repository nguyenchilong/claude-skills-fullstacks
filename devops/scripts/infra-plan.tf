# Enterprise Terraform Plan (Multi-Cloud Ready)

terraform {
	required_version = ">= 1.5.0"
	
	required_providers {
		aws = {
			source  = "hashicorp/aws"
			version = "~> 5.0"
		}
	}
}

# ----------------------------------------
# Provider Configuration
# ----------------------------------------

provider "aws" {
	region = var.aws_region
}

# ----------------------------------------
# Networking Layer
# ----------------------------------------

resource "aws_vpc" "main" {
	cidr_block           = var.vpc_cidr
	enable_dns_hostnames = true
	enable_dns_support   = true
	
	tags = {
		Name = "enterprise-vpc"
		Env  = var.environment
	}
}

# ----------------------------------------
# Subnets
# ----------------------------------------

resource "aws_subnet" "public" {
	count                   = length(var.public_subnets)
	vpc_id                  = aws_vpc.main.id
	cidr_block              = var.public_subnets[count.index]
	map_public_ip_on_launch = true
	
	tags = {
		Name = "public-subnet-${count.index}"
		Env  = var.environment
	}
}

# ----------------------------------------
# ECS Cluster (Container Orchestration)
# ----------------------------------------

resource "aws_ecs_cluster" "main" {
	name = "enterprise-cluster"
	
	setting {
		name  = "containerInsights"
		value = "enabled"
	}
}

# ----------------------------------------
# Outputs
# ----------------------------------------

output "vpc_id" {
	value = aws_vpc.main.id
}

output "cluster_name" {
	value = aws_ecs_cluster.main.name
}
