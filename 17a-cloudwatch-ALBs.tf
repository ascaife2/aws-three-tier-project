# # INTERNET FACING ALB - HIGH 5XX ERRORS

# resource "aws_cloudwatch_metric_alarm" "internet_alb_5xx" {

#   alarm_name = "Three-Tier-Internet-ALB-5XX"

#   alarm_description = "Internet-facing ALB has elevated 5XX errors"

#   namespace   = "AWS/ApplicationELB"
#   metric_name = "HTTPCode_ELB_5XX_Count"

#   statistic = "Sum"

#   period = 300

#   evaluation_periods = 2

#   threshold = 10

#   comparison_operator = "GreaterThanOrEqualToThreshold"

#   dimensions = {
#     LoadBalancer = join("/", slice(split("/", aws_lb.internet_alb.arn), 1, 4))
#   }

# alarm_actions = [
#   aws_sns_topic.alerts.arn
# ]

# ok_actions = [
#   aws_sns_topic.alerts.arn
# ]

#   treat_missing_data = "notBreaching"
# }

# # INTERNET FACING ALB - NO HEALTHY TARGETS

# resource "aws_cloudwatch_metric_alarm" "internet_alb_unhealthy" {

#   alarm_name = "Three-Tier-Internet-ALB-Unhealthy-Targets"

#   alarm_description = "Internet ALB has at least one unhealthy target"

#   namespace   = "AWS/ApplicationELB"
#   metric_name = "UnHealthyHostCount"

#   statistic = "Maximum"

#   period = 60

#   evaluation_periods = 2

#   threshold = 1

#   comparison_operator = "GreaterThanOrEqualToThreshold"

#   dimensions = {
#     LoadBalancer = join("/", slice(split("/", aws_lb.internet_alb.arn), 1, 4))

#     TargetGroup = join("/", slice(split("/", aws_lb_target_group.internet_tg.arn), 1, 3))
#   }

# alarm_actions = [
#   aws_sns_topic.alerts.arn
# ]

# ok_actions = [
#   aws_sns_topic.alerts.arn
# ]

#   treat_missing_data = "notBreaching"
# }

# # INTERNET FACING ALB - REQUEST COUNT

# resource "aws_cloudwatch_metric_alarm" "internet_alb_requests" {

#   alarm_name = "Three-Tier-Internet-ALB-High-Requests"

#   alarm_description = "Internet ALB is receiving high request volume"

#   namespace   = "AWS/ApplicationELB"
#   metric_name = "RequestCount"

#   statistic = "Sum"

#   period = 300

#   evaluation_periods = 2

#   threshold = 10000

#   comparison_operator = "GreaterThanOrEqualToThreshold"

# alarm_actions = [
#   aws_sns_topic.alerts.arn
# ]

# ok_actions = [
#   aws_sns_topic.alerts.arn
# ]

#   dimensions = {
#     LoadBalancer = join("/", slice(split("/", aws_lb.internet_alb.arn), 1, 4))
#   }

#   treat_missing_data = "notBreaching"
# }

# INTERNAL ALB - HIGH 5XX ERRORS

# resource "aws_cloudwatch_metric_alarm" "internal_alb_5xx" {

#   alarm_name = "Three-Tier-Internal-ALB-5XX"

#   alarm_description = "Internal ALB has elevated 5XX errors"

#   namespace   = "AWS/ApplicationELB"
#   metric_name = "HTTPCode_ELB_5XX_Count"

#   statistic = "Sum"

#   period = 300

#   evaluation_periods = 2

#   threshold = 10

#   comparison_operator = "GreaterThanOrEqualToThreshold"

# alarm_actions = [
#   aws_sns_topic.alerts.arn
# ]

# ok_actions = [
#   aws_sns_topic.alerts.arn
# ]

#   dimensions = {
#     LoadBalancer = join("/", slice(split("/", aws_lb.internal_alb.arn), 1, 4))
#   }

#   treat_missing_data = "notBreaching"
# }

# # INTERNAL ALB - UNHEALTHY TARGETS

# resource "aws_cloudwatch_metric_alarm" "internal_alb_unhealthy" {

#   alarm_name = "Three-Tier-Internal-ALB-Unhealthy-Targets"

#   alarm_description = "Internal ALB has unhealthy application targets"

#   namespace   = "AWS/ApplicationELB"
#   metric_name = "UnHealthyHostCount"

#   statistic = "Maximum"

#   period = 60

#   evaluation_periods = 2

#   threshold = 1

#   comparison_operator = "GreaterThanOrEqualToThreshold"

# alarm_actions = [
#   aws_sns_topic.alerts.arn
# ]

# ok_actions = [
#   aws_sns_topic.alerts.arn
# ]

#   dimensions = {
#     LoadBalancer = join("/", slice(split("/", aws_lb.internal_alb.arn), 1, 4))

#     TargetGroup = join("/", slice(split("/", aws_lb_target_group.internal_tg.arn), 1, 3))
#   }

#   treat_missing_data = "notBreaching"
# }

