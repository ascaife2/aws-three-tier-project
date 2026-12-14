# Internet-facing ALB

resource "aws_lb" "public-lb01" {
  name               = "three-tier-public-alb"
  internal           = false
  load_balancer_type = "application"

  subnets = [
    aws_subnet.public-sub1.id,
    aws_subnet.public-sub2.id,
    aws_subnet.public-sub3.id
  ]
  security_groups = [aws_security_group.alb_public_sg.id]

  enable_deletion_protection = false

  access_logs {
    bucket  = aws_s3_bucket.alb_logs.id
    prefix  = "public-alb"
    enabled = true
  }

  depends_on = [
    aws_s3_bucket_policy.alb_logs
  ]

  tags = {
    Name        = "three-tier-public-alb"
    Environment = "production"
    Tier        = "public"
  }
}


# HTTPS listener
resource "aws_lb_listener" "public_https" {
  load_balancer_arn = aws_lb.public-lb01.arn
  port              = 443
  protocol          = "HTTPS"
  certificate_arn   = aws_acm_certificate_validation.origin_cert.certificate_arn

  ssl_policy = "ELBSecurityPolicy-TLS13-1-2-2021-06"

  # Reject requests that do not match CloudFront's origin header.

  default_action {
    type = "fixed-response"

    fixed_response {
      content_type = "text/plain"
      message_body = "Forbidden"
      status_code  = "403"
    }
  }
}

# Forward authenticated CloudFront requests to EC2 instances
resource "aws_lb_listener_rule" "internet_forward" {
  listener_arn = aws_lb_listener.public_https.arn
  priority     = 10

  condition {
    http_header {
      http_header_name = "X-Origin-Verify"

      values = [
        aws_secretsmanager_secret_version.cloudfront_origin.secret_string
      ]
    }
  }

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.frontend.arn
  }
}


