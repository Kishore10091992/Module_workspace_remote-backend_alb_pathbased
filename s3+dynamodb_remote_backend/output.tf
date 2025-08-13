output"s3_arn" {
 description = "s3 bucket arn"
 value = aws_s3_bucket.s3_remote_backend.arn
}

output "dynamoDB_arn" {
 description = "dynamodb arn"
 value = aws_dynamodb_table.terraform_state_lock.arn
}

output "iam_role_arn" {
 description = "iam role arn"
 value = aws_iam_role.role_s3_terraform.arn
}

output "iam_policy_arn" {
 description = "iam policy arn"
 value = aws_iam_policy.policy_s3_terraform.arn
}
