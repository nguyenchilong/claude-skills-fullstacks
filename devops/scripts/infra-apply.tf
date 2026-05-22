# Enterprise Terraform Apply Layer

terraform {
	required_version = ">= 1.5.0"
}

# ----------------------------------------
# Remote State (Production Safe)
# ----------------------------------------

terraform {
	backend "s3" {
		bucket = "enterprise-terraform-state"
		key    = "global/infra.tfstate"
		region = "us-east-1"
		encrypt = true
	}
}

# ----------------------------------------
# Apply Execution Wrapper Resources
# ----------------------------------------

resource "null_resource" "apply_trigger" {
	
	provisioner "local-exec" {
		command = "echo Applying infrastructure changes..."
	}
	
	provisioner "local-exec" {
		command = "terraform apply -auto-approve"
	}
}

# ----------------------------------------
# IAM Safety Example
# ----------------------------------------

resource "aws_iam_role" "app_role" {
	name = "enterprise-app-role"
	
	assume_role_policy = jsonencode({
		Version = "2012-10-17"
		Statement = [{
			Action = "sts:AssumeRole"
			Effect = "Allow"
			Principal = {
				Service = "ecs-tasks.amazonaws.com"
			}
		}]
	})
}

# ----------------------------------------
# Outputs
# ----------------------------------------

output "iam_role_arn" {
	value = aws_iam_role.app_role.arn
}
