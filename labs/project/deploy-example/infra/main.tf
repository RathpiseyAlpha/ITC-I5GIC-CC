# Settings of the whole system. Every name starts with var.prefix, and every resource carries the tag Project.
terraform {
  required_version = ">= 1.5"
  required_providers {
    aws     = { source = "hashicorp/aws", version = "~> 5.0" }
    archive = { source = "hashicorp/archive", version = "~> 2.4" }
  }
}

variable "prefix" {
  type        = string
  description = "Your team, for example team3"
}

variable "image" {
  type        = string
  description = "The app's image in ECR, with its tag"
}

provider "aws" {
  region = "us-east-1"
  default_tags {
    tags = { Project = var.prefix }
  }
}

data "aws_caller_identity" "me" {}

locals {
  zones = ["us-east-1a", "us-east-1b"]
}

output "app_url" {
  value = "http://${aws_lb.app.dns_name}"
}

output "uploads_bucket" {
  value = aws_s3_bucket.uploads.bucket
}
