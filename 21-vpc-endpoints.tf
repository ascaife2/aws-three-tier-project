
# AWS Secrets Manager VPC Interface Endpoint

resource "aws_vpc_endpoint" "secrets_manager" {
  vpc_id = aws_vpc.project-vpc01.id

  service_name = "com.amazonaws.us-east-1.secretsmanager"

  vpc_endpoint_type = "Interface"

  subnet_ids = [
    aws_subnet.private-app1.id,
    aws_subnet.private-app2.id,
    aws_subnet.private-app3.id
  ]

  security_group_ids = [
    aws_security_group.secrets_manager_endpoint_sg.id
  ]

  private_dns_enabled = true

  tags = {
    Name        = "Three-Tier-Secrets-Manager-Endpoint"
    Environment = "Production"
    Purpose     = "Private Secrets Manager Access"
  }
}
