output "dev_user_arn" {
  value = aws_iam_user.dev_user.arn
}

output "ops_user_arn" {
  value = aws_iam_user.ops_user.arn
}

output "dev_group_arn" {
  value = aws_iam_group.dev_group.arn
}

output "s3_policy_arn" {
  value = aws_iam_policy.s3_read_policy.arn
}
