terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.84.0"
    }
  }
  backend "s3" {
    bucket = "my-infra"
    key    = "ui-engine.tfstate"
    region = "eu-central-1"
  }
  required_version = ">= 1.10.4"
}

provider "aws" {
  region = var.aws_region
  default_tags {
    tags = {
      ManagedBy = "terraform"
      Repo      = local.repo
    }
  }
}

# CloudFront only accepts certificates from us-east-1.
provider "aws" {
  alias  = "us_east_1"
  region = "us-east-1"
}

locals {
  github_account = "araltiparmak"
  repo           = "ui-engine"
  bucket         = "ui-engine"
}