terraform {
  backend "s3" {
    bucket         = "s3-remote-backend-"
    key            = "remote_state/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform_state_lock"
    encrypt        = true
  }
}
