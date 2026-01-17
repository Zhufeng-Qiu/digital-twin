terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Default provider for most AWS resources (us-west-2)
provider "aws" {
  region = "us-west-2"
}

# Provider alias for us-west-2
provider "aws" {
  alias  = "us_west_2"
  region = "us-west-2"
}

# Provider alias for us-east-1 (required for ACM certificates used by CloudFront)
provider "aws" {
  alias  = "us_east_1"
  region = "us-east-1"
}