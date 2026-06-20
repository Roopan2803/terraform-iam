provider "aws" {
  region = "ap-south-1"
}

# IAM User 1
resource "aws_iam_user" "dev_user" {
  name = "roopan-dev-user"

  tags = {
    Name = "roopan-dev-user"
  }
}

# IAM User 2
resource "aws_iam_user" "ops_user" {
  name = "roopan-ops-user"

  tags = {
    Name = "roopan-ops-user"
  }
}

# IAM Group
resource "aws_iam_group" "dev_group" {
  name = "roopan-dev-group"
}

# Add Users to Group
resource "aws_iam_group_membership" "dev_membership" {
  name  = "roopan-dev-group-membership"
  group = aws_iam_group.dev_group.name
  users = [
    aws_iam_user.dev_user.name,
    aws_iam_user.ops_user.name
  ]
}

# IAM Policy
resource "aws_iam_policy" "s3_read_policy" {
  name        = "roopan-s3-read-policy"
  description = "Allow read access to S3"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = [
          "s3:GetObject",
          "s3:ListBucket"
        ]
        Resource = "*"
      }
    ]
  })
}

# Attach Policy to Group
resource "aws_iam_group_policy_attachment" "dev_group_policy" {
  group      = aws_iam_group.dev_group.name
  policy_arn = aws_iam_policy.s3_read_policy.arn
}
