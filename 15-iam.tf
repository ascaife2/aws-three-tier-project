# App Tier EC2 IAM Role

resource "aws_iam_role" "app_ec2_role" {
  name = "Three-Tier-App-EC2-Role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Principal = {
        Service = "ec2.amazonaws.com"
      }

      Action = "sts:AssumeRole"
    }]
  })
}

# App Tier EC2 Systems Manager Access

resource "aws_iam_role_policy_attachment" "ssm" {
  role = aws_iam_role.app_ec2_role.name

  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# App Tier EC2 Instance Profile 

resource "aws_iam_instance_profile" "app_profile" {
  name = "Three-Tier-App-Instance-Profile"

  role = aws_iam_role.app_ec2_role.name
}

# App Tier S3 Access

resource "aws_iam_policy" "app_s3_access" {
  name        = "ThreeTierAppS3Access"
  description = "Allow App Tier EC2 instances to access application uploads"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:ListBucket"
        ]
        Resource = aws_s3_bucket.application_files.arn

        Condition = {
          StringLike = {
            "s3:prefix" = [
              "uploads",
              "uploads/*"
            ]
          }
        }
      },
      {
        Effect = "Allow"

        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject"
        ]

        Resource = "${aws_s3_bucket.application_files.arn}/uploads/*"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "app_s3_access" {
  role       = aws_iam_role.app_ec2_role.name
  policy_arn = aws_iam_policy.app_s3_access.arn
}

# App Tier Secrets Manager Access 

resource "aws_iam_policy" "app_aurora_secrets_access" {
  name        = "ThreeTierAppAuroraSecretsAccess"
  description = "Allow App Tier EC2 instances to retrieve Aurora application credentials"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = "AllowApplicationSecretRetrieval"
        Effect = "Allow"

        Action = [
          "secretsmanager:GetSecretValue",
          "secretsmanager:DescribeSecret"
        ]

        Resource = aws_secretsmanager_secret.db_credentials.arn
      }
    ]
  })
}


resource "aws_iam_role_policy_attachment" "app_aurora_secrets_access" {
  role       = aws_iam_role.app_ec2_role.name
  policy_arn = aws_iam_policy.app_aurora_secrets_access.arn
}

