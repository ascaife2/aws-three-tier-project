
# Root and WWW domain certificates

resource "aws_acm_certificate" "cloudfront_cert" {
  provider    = aws.us-east-1
  domain_name = "logicharms.com"

  subject_alternative_names = [
    "www.logicharms.com"
  ]

  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }
}

# Cloudfront to ALB HTTPS Certificate

resource "aws_acm_certificate" "origin_cert" {
  provider    = aws.us-east-1
  domain_name = "origin.logicharms.com"

  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }
}


# CloudFront certificate DNS validation

resource "aws_route53_record" "cloudfront_validation" {
  for_each = {
    for dvo in aws_acm_certificate.cloudfront_cert.domain_validation_options :
    dvo.domain_name => {
      name   = dvo.resource_record_name
      record = dvo.resource_record_value
      type   = dvo.resource_record_type
    }
  }

  zone_id = aws_route53_zone.main01.zone_id

  name    = each.value.name
  type    = each.value.type
  records = [each.value.record]

  ttl             = 60
  allow_overwrite = true
}

# Origin certificate DNS validation

resource "aws_route53_record" "origin_validation" {
  for_each = {
    for dvo in aws_acm_certificate.origin_cert.domain_validation_options :
    dvo.domain_name => {
      name   = dvo.resource_record_name
      record = dvo.resource_record_value
      type   = dvo.resource_record_type
    }
  }

  zone_id = aws_route53_zone.main01.zone_id

  name    = each.value.name
  type    = each.value.type
  records = [each.value.record]

  ttl             = 60
  allow_overwrite = true
}

# Cloudfront Certificate Validation

resource "aws_acm_certificate_validation" "cloudfront_cert" {
  provider = aws.us-east-1

  certificate_arn = aws_acm_certificate.cloudfront_cert.arn

  validation_record_fqdns = [
    for record in aws_route53_record.cloudfront_validation :
    record.fqdn
  ]
}

# ALB Origin Certificate Validation

resource "aws_acm_certificate_validation" "origin_cert" {
  certificate_arn = aws_acm_certificate.origin_cert.arn

  validation_record_fqdns = [
    for record in aws_route53_record.origin_validation :
    record.fqdn
  ]
}