#1 Regional WAF Web ACL - Internet-Facing ALB

resource "aws_wafv2_web_acl" "main" {
  name        = "Three-Tier-ALB-WAF"
  description = "Protect the internet-facing Application Load Balancer"
  scope       = "REGIONAL"

  default_action {
    allow {}
  }

  # RULE 1: AWS Common Rule Set
  rule {
    name     = "AWSManagedRulesCommonRuleSet"
    priority = 1

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesCommonRuleSet"
        vendor_name = "AWS"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "CommonRuleSet"
      sampled_requests_enabled   = true
    }
  }

  # RULE 2: AWS Known Bad Inputs
  rule {
    name     = "AWSManagedRulesKnownBadInputsRuleSet"
    priority = 2

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesKnownBadInputsRuleSet"
        vendor_name = "AWS"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "KnownBadInputs"
      sampled_requests_enabled   = true
    }
  }

  # RULE 3: AWS SQL Injections Rule Set
  rule {
    name     = "AWSManagedRulesSQLiRuleSet"
    priority = 3

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesSQLiRuleSet"
        vendor_name = "AWS"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "SQLiRuleSet"
      sampled_requests_enabled   = true
    }
  }

  # RULE 4: AWS IP Reputation List
  rule {
    name     = "AWSManagedRulesAmazonIpReputationList"
    priority = 4

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesAmazonIpReputationList"
        vendor_name = "AWS"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "AmazonIpReputation"
      sampled_requests_enabled   = true
    }
  }

  # RULE 5: Rate Based Protection 
  # Uses X-Forwarded-For because CloudFront is in front of the ALB.
  rule {
    name     = "RateLimitRule"
    priority = 5

    action {
      block {}
    }

    statement {
      rate_based_statement {
        limit              = 2000
        aggregate_key_type = "FORWARDED_IP"

        forwarded_ip_config {
          header_name       = "X-Forwarded-For"
          fallback_behavior = "MATCH"
        }
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "RateLimitRule"
      sampled_requests_enabled   = true
    }
  }

  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name                = "ThreeTierALBWAF"
    sampled_requests_enabled   = true
  }

  tags = {
    Name        = "Three-Tier-ALB-WAF"
    Environment = "Production"
  }
}


#2 Regional WAF Association - Public ALB

resource "aws_wafv2_web_acl_association" "internet_alb" {
  resource_arn = aws_lb.public-lb01.arn
  web_acl_arn  = aws_wafv2_web_acl.main.arn
}


#3 REGIONAL WAF CLOUDWATCH LOG GROUP

resource "aws_cloudwatch_log_group" "alb_waf_logs" {
  name              = "aws-waf-logs-three-tier-alb"
  retention_in_days = 30

  tags = {
    Name        = "Three-Tier-ALB-WAF-Logs"
    Environment = "Production"
  }
}



#4 Regional WAF Logging Configuration

resource "aws_wafv2_web_acl_logging_configuration" "alb_logging" {
  resource_arn            = aws_wafv2_web_acl.main.arn
  log_destination_configs = [aws_cloudwatch_log_group.alb_waf_logs.arn]

  # Prevent the CloudFront origin verification secret
  # from appearing in WAF request logs.
  redacted_fields {
    single_header {
      name = "x-origin-verify"
    }
  }
}



#5 Cloudfront WAF Web ACL

resource "aws_wafv2_web_acl" "cloudfront" {

  name        = "Three-Tier-CloudFront-WAF"
  description = "Protect CloudFront distribution at the AWS edge"
  scope       = "CLOUDFRONT"

  default_action {
    allow {}
  }

  # RULE 1: AWS Common Rule Set
  rule {
    name     = "AWSManagedRulesCommonRuleSet"
    priority = 1

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesCommonRuleSet"
        vendor_name = "AWS"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "CloudFrontCommonRuleSet"
      sampled_requests_enabled   = true
    }
  }

  # RULE 2: AWS Known Bad Inputs
  rule {
    name     = "AWSManagedRulesKnownBadInputsRuleSet"
    priority = 2

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesKnownBadInputsRuleSet"
        vendor_name = "AWS"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "CloudFrontKnownBadInputs"
      sampled_requests_enabled   = true
    }
  }

  # RULE 3: AWS SQL Injection Rule Set
  rule {
    name     = "AWSManagedRulesSQLiRuleSet"
    priority = 3

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesSQLiRuleSet"
        vendor_name = "AWS"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "CloudFrontSQLiRuleSet"
      sampled_requests_enabled   = true
    }
  }

  # RULE 4: AWS IP Reputation List
  rule {
    name     = "AWSManagedRulesAmazonIpReputationList"
    priority = 4

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesAmazonIpReputationList"
        vendor_name = "AWS"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "CloudFrontAmazonIpReputation"
      sampled_requests_enabled   = true
    }
  }

  # RULE 5: Rate Based Protection
  # CloudFront sees the actual viewer IP, so use IP aggregation.
  rule {
    name     = "CloudFrontRateLimitRule"
    priority = 5

    action {
      block {}
    }

    statement {
      rate_based_statement {
        limit              = 2000
        aggregate_key_type = "IP"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "CloudFrontRateLimit"
      sampled_requests_enabled   = true
    }
  }

  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name                = "ThreeTierCloudFrontWAF"
    sampled_requests_enabled   = true
  }

  tags = {
    Name        = "Three-Tier-CloudFront-WAF"
    Environment = "Production"
  }
}


#6 Cloudfront WAF Cloudwatch Log Group

resource "aws_cloudwatch_log_group" "cloudfront_waf_logs" {

  name              = "aws-waf-logs-three-tier-cloudfront"
  retention_in_days = 30

  tags = {
    Name        = "Three-Tier-CloudFront-WAF-Logs"
    Environment = "Production"
  }
}



#7 Cloudfront WAF Logging Configuration

resource "aws_wafv2_web_acl_logging_configuration" "cloudfront_logging" {

  resource_arn            = aws_wafv2_web_acl.cloudfront.arn
  log_destination_configs = [aws_cloudwatch_log_group.cloudfront_waf_logs.arn]

  redacted_fields {
    single_header {
      name = "x-origin-verify"
    }
  }
}
