provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "platform"
      Environment = "dev"
      ManagedBy   = "Terraform"
    }
  }
}
