# Public hosted zone

resource "aws_route53_zone" "main01" {
  name = "logicharms.com"

  tags = {
    Name = "Three-Tier-Public-DNS"
  }
}

# Public origin record points ONLY to Internet ALB

resource "aws_route53_record" "origin" {
  zone_id = aws_route53_zone.main01.zone_id

  name = "origin.logicharms.com"

  type = "A"

  alias {
    name                   = aws_lb.public-lb01.dns_name
    zone_id                = aws_lb.public-lb01.zone_id
    evaluate_target_health = true
  }
}

# Root domain A record

resource "aws_route53_record" "root" {
  zone_id = aws_route53_zone.main01.zone_id

  name = "logicharms.com"

  type = "A"

  alias {
    name                   = aws_cloudfront_distribution.main.domain_name
    zone_id                = aws_cloudfront_distribution.main.hosted_zone_id
    evaluate_target_health = false
  }
}

# WWW Subdomain - A record

resource "aws_route53_record" "www" {
  zone_id = aws_route53_zone.main01.zone_id

  name = "www.logicharms.com"

  type = "A"

  alias {
    name                   = aws_cloudfront_distribution.main.domain_name
    zone_id                = aws_cloudfront_distribution.main.hosted_zone_id
    evaluate_target_health = false
  }
}

# Route 53 AAAA - Root domain Cloudfront (IPv6)

resource "aws_route53_record" "root_ipv6" {
  zone_id = aws_route53_zone.main01.zone_id

  name = "logicharms.com"

  type = "AAAA"

  alias {
    name                   = aws_cloudfront_distribution.main.domain_name
    zone_id                = aws_cloudfront_distribution.main.hosted_zone_id
    evaluate_target_health = false
  }
}

# WWW Subdomain - AAAA Record - Cloudfront (IPv6)

resource "aws_route53_record" "www_ipv6" {
  zone_id = aws_route53_zone.main01.zone_id

  name = "www.logicharms.com"

  type = "AAAA"

  alias {
    name                   = aws_cloudfront_distribution.main.domain_name
    zone_id                = aws_cloudfront_distribution.main.hosted_zone_id
    evaluate_target_health = false
  }
}