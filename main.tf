terraform {
  required_version = "~> 1.14.6"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.37.0"
    }
  }

  backend "s3" {
    bucket         = "terraform-state-memos-app-20260322050738"
    key            = "terraform.tfstate"
    region         = "ap-northeast-1"
    encrypt        = true
    profile        = "terraform-user"
    use_lockfile   = true
  }
}

provider "aws" {
  region  = "ap-northeast-1"
  profile = "terraform-user"
}

data "archive_file" "lambda_zip" {
  type        = "zip"
  source_dir  = "lambda_function"
  output_path = "lambda_function_payload.zip"
}

