terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

resource "random_id" "generate_id" {
  byte_length = 4
}

resource "aws_s3_bucket" "s3_remote_backend" {
  bucket = "s3-remote-backend-${random_id.generate_id.hex}"

  tags = {
    Name = "s3-remote-backend-${random_id.generate_id.hex}"
  }
}

resource "aws_s3_bucket_versioning" "s3_bucket_version" {
  bucket = aws_s3_bucket.s3_remote_backend.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "s3_bucket_sse" {
  bucket = aws_s3_bucket.s3_remote_backend.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_policy" "s3_bucket_policy" {
  bucket = aws_s3_bucket.s3_remote_backend.id

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Sid = "AllowTerraformAccess",
        Effect = "Allow",
        Principal = {
          AWS = aws_iam_role.role_s3_terraform.arn
        },
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject",
          "s3:ListBucket"
        ],
        Resource = [
          "arn:aws:s3:::${aws_s3_bucket.s3_remote_backend.bucket}",
          "arn:aws:s3:::${aws_s3_bucket.s3_remote_backend.bucket}/*"
        ]
      }
    ]
  })
}

resource "aws_dynamodb_table" "terraform_state_lock" {
  name         = "terraform_state_lock"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"
  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    Name = "terraform_state_lock"
  }
}

resource "aws_iam_role" "role_s3_terraform" {
  name = "terraform-s3-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = {
    Name = "role_s3_terraform"
  }
}

resource "aws_iam_policy" "policy_s3_terraform" {
  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject",
          "s3:ListBucket"
        ],
        Resource = [
          "arn:aws:s3:::${aws_s3_bucket.s3_remote_backend.bucket}/*"
        ]
      },
      {
        Effect = "Allow",
        Action = [
          "dynamodb:GetItem",
          "dynamodb:PutItem",
          "dynamodb:DeleteIteam",
          "dynamodb:Scan",
          "dynamodb:Query",
          "dynamodb:UpdateIteam"
        ],
        Resource = "arn:aws:dynamodb:us-east-1:209479301555:table/terraform_state_lock"
      }
    ]
  })

  tags = {
    Name = "policy_s3_terraform"
  }
}

resource "aws_iam_role_policy_attachment" "attach_policy" {
  role       = aws_iam_role.role_s3_terraform.name
  policy_arn = aws_iam_policy.policy_s3_terraform.arn
}
