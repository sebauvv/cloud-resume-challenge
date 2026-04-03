provider "aws" {
  region  = "us-east-1"
  profile = "Seba-IAM"
}

provider "aws" {
  alias   = "virginia"
  region  = "us-east-1"
  profile = "Seba-IAM"
}