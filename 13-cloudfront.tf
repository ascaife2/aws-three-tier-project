
data "aws_ec2_managed_prefix_list" "cloudfront_origin_facing" {
  name = "com.amazonaws.global.cloudfront.origin-facing"
}

resource "aws_cloudfront_distribution" "main" {
  enabled = true

  comment = "Three-Tier-Architecture-CloudFront"

  aliases = [
    "logicharms.com",
    "www.logicharms.com"
  ]

  # Cloudfront WAF Protection
  web_acl_id = aws_wafv2_web_acl.cloudfront.arn


  # Internet-facing/Public ALB is the ONLY CloudFront origin.

  origin {
    domain_name = "origin.logicharms.com"

    origin_id = "Internet-Facing-ALB"

    custom_header {
      name  = "X-Origin-Verify"
      value = aws_secretsmanager_secret_version.cloudfront_origin.secret_string
    }

    custom_origin_config {
      http_port              = 80
      https_port             = 443
      origin_protocol_policy = "https-only"

      origin_ssl_protocols = [
        "TLSv1.2"
      ]
    }
  }

  # Default application behavior

  default_cache_behavior {
    target_origin_id = "Internet-Facing-ALB"

    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = [
      "DELETE",
      "GET",
      "HEAD",
      "OPTIONS",
      "PATCH",
      "POST",
      "PUT"
    ]

    cached_methods = [
      "GET",
      "HEAD"
    ]

    # Disable caching for dynamic application requests.

    cache_policy_id = "4135ea2d-6df8-44a3-9df3-4b5a84be39ad"

    # Forward viewer headers, cookies and query strings,
    # except the viewer Host header.

    origin_request_policy_id = "b689b0a8-53d0-40ab-baf2-68738e2966ac"

    compress = true
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    acm_certificate_arn = aws_acm_certificate_validation.cloudfront_cert.certificate_arn

    ssl_support_method = "sni-only"

    minimum_protocol_version = "TLSv1.2_2021"
  }

  is_ipv6_enabled = true

  price_class = "PriceClass_100"

  tags = {
    Name        = "Three-Tier-CloudFront"
    Environment = "Production"
  }

  depends_on = [
    aws_route53_record.origin
  ]
}