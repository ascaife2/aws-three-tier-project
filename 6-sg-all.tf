#1 Public Alb Sec Group

resource "aws_security_group" "alb_public_sg" {
  name        = "alb-public-sg"
  description = "Allow HTTPS traffic from Cloudfront only"
  vpc_id      = aws_vpc.project-vpc01.id


  tags = {
    Name = "alb-public-sg"
  }
}

# Cloudfront to Public ALB (HTTPS 443)
resource "aws_vpc_security_group_ingress_rule" "alb_public_https" {
  security_group_id = aws_security_group.alb_public_sg.id

  description    = "HTTPS from Cloudfront only"
  prefix_list_id = data.aws_ec2_managed_prefix_list.cloudfront_origin_facing.id

  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"
}


# Public ALB to App tier (HTTP 80)
resource "aws_vpc_security_group_egress_rule" "alb_public_to_app" {
  security_group_id = aws_security_group.alb_public_sg.id

  description                  = "HTTP to App Tier EC2 instances"
  ip_protocol                  = "tcp"
  from_port                    = 80
  to_port                      = 80
  referenced_security_group_id = aws_security_group.app_tier_sg.id
}



#2 App Tier Sec Group

resource "aws_security_group" "app_tier_sg" {
  name        = "app-tier-sg"
  description = "Allow HTTP traffic from public ALB only"
  vpc_id      = aws_vpc.project-vpc01.id


  tags = {
    Name = "app-tier-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "app_from_public_alb" {
  security_group_id = aws_security_group.app_tier_sg.id

  description                  = "HTTP from Public ALB"
  ip_protocol                  = "tcp"
  from_port                    = 80
  to_port                      = 80
  referenced_security_group_id = aws_security_group.alb_public_sg.id
}

# App tier to Aurora/RDS (MySQL 3306)
resource "aws_vpc_security_group_egress_rule" "app_to_database" {
  security_group_id = aws_security_group.app_tier_sg.id

  description                  = "Aurora/RDS database connection"
  ip_protocol                  = "tcp"
  from_port                    = 3306
  to_port                      = 3306
  referenced_security_group_id = aws_security_group.database_sg.id
}


# App Tier to Secrets Manager VPC Endpoint (HTTPS 443)
resource "aws_vpc_security_group_egress_rule" "app_to_secrets_manager" {
  security_group_id = aws_security_group.app_tier_sg.id

  description                  = "HTTPS to Secrets Manager VPC endpoint"
  ip_protocol                  = "tcp"
  from_port                    = 443
  to_port                      = 443
  referenced_security_group_id = aws_security_group.secrets_manager_endpoint_sg.id
}




#3 Database Sec Group

resource "aws_security_group" "database_sg" {
  name        = "database-sg"
  description = "Allow database traffic from app tier only"
  vpc_id      = aws_vpc.project-vpc01.id


  tags = {
    Name = "database-sg"
  }
}

# App Tier to Aurora/RDS (MySQL 3306)
resource "aws_vpc_security_group_ingress_rule" "database_from_app" {
  security_group_id = aws_security_group.database_sg.id

  description                  = "Aurora connect from private app tier"
  ip_protocol                  = "tcp"
  from_port                    = 3306
  to_port                      = 3306
  referenced_security_group_id = aws_security_group.app_tier_sg.id
}



#4 Secrets Manager VPC Endpoint Sec Group

resource "aws_security_group" "secrets_manager_endpoint_sg" {
  name        = "secrets-manager-endpoint-sg"
  description = "Allow HTTPS access from App Tier to Secrets Manager"
  vpc_id      = aws_vpc.project-vpc01.id


  tags = {
    Name        = "secrets-manager-endpoint-sg"
    Environment = "Production"
    Purpose     = "Private Secrets Manager Access"
  }
}


# App Tier to Secrets Manager Endpoint (HTTPS 443)
resource "aws_vpc_security_group_ingress_rule" "secrets_manager_from_app" {
  security_group_id = aws_security_group.secrets_manager_endpoint_sg.id

  description                  = "HTTPS from App Tier to Secrets Manager"
  ip_protocol                  = "tcp"
  from_port                    = 443
  to_port                      = 443
  referenced_security_group_id = aws_security_group.app_tier_sg.id
}


