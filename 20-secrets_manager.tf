# Cloudfront Origin Verification Secret

# Generate random origin using verification password
data "aws_secretsmanager_random_password" "origin_secret" {
  password_length     = 48
  exclude_punctuation = true
}

# Create Cloudfront origin secret
resource "aws_secretsmanager_secret" "cloudfront_origin" {
  name        = "three-tier/cloudfront-origin-secret"
  description = "CloudFront origin verification secret for Public ALB"

  recovery_window_in_days = 7
}

# Store Cloudfront origin secret
resource "aws_secretsmanager_secret_version" "cloudfront_origin" {
  secret_id = aws_secretsmanager_secret.cloudfront_origin.id

  secret_string = data.aws_secretsmanager_random_password.origin_secret.random_password
}


# Aurora Application Database Credentials

# Generate random app database password
data "aws_secretsmanager_random_password" "db_password" {
  password_length     = 32
  exclude_punctuation = true
}

# Create app database credentials secret
resource "aws_secretsmanager_secret" "db_credentials" {
  name        = "three-tier/aurora-db-credentials"
  description = "Aurora database credentials for App Tier EC2 instances"

  recovery_window_in_days = 7
}

# Store app database credentials
resource "aws_secretsmanager_secret_version" "db_credentials" {
  secret_id = aws_secretsmanager_secret.db_credentials.id

  secret_string = jsonencode({
    username = "app_user"
    password = data.aws_secretsmanager_random_password.db_password.random_password
    engine   = "aurora-mysql"
    host     = aws_rds_cluster.main.endpoint
    port     = 3306
    dbname   = "applicationdb"
  })
}