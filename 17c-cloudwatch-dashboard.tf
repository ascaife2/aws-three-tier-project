# resource "aws_cloudwatch_dashboard" "main" {

#   dashboard_name = "Three-Tier-AWS-Dashboard"

#   dashboard_body = jsonencode({

#     widgets = [

#       # INTERNET ALB REQUESTS

#       {
#         type   = "metric"
#         x      = 0
#         y      = 0
#         width  = 12
#         height = 6

#         properties = {
#           title = "Internet ALB Request Count"

#           view   = "timeSeries"
#           region = "us-east-1"
#           period = 300

#           metrics = [
#             [
#               "AWS/ApplicationELB",
#               "RequestCount",
#               "LoadBalancer",
#               join("/", slice(split("/", aws_lb.internet_alb.arn), 1, 4))
#             ]
#           ]
#         }
#       },

#       # INTERNET ALB HEALTHY TARGETS

#       {
#         type   = "metric"
#         x      = 12
#         y      = 0
#         width  = 12
#         height = 6

#         properties = {
#           title = "Internet ALB Healthy Targets"

#           view   = "timeSeries"
#           region = "us-east-1"
#           period = 60

#           metrics = [
#             [
#               "AWS/ApplicationELB",
#               "HealthyHostCount",
#               "LoadBalancer",
#               join("/", slice(split("/", aws_lb.internet_alb.arn), 1, 4)),
#               "TargetGroup",
#               join("/", slice(split("/", aws_lb_target_group.internet_tg.arn), 1, 3))
#             ]
#           ]
#         }
#       },

#       # INTERNAL ALB REQUESTS

#       {
#         type   = "metric"
#         x      = 0
#         y      = 6
#         width  = 12
#         height = 6

#         properties = {
#           title = "Internal ALB Request Count"

#           view   = "timeSeries"
#           region = "us-east-1"
#           period = 300

#           metrics = [
#             [
#               "AWS/ApplicationELB",
#               "RequestCount",
#               "LoadBalancer",
#               join("/", slice(split("/", aws_lb.internal_alb.arn), 1, 4))
#             ]
#           ]
#         }
#       },

#       # INTERNAL ALB HEALTHY TARGETS

#       {
#         type   = "metric"
#         x      = 12
#         y      = 6
#         width  = 12
#         height = 6

#         properties = {
#           title = "Internal ALB Healthy Targets"

#           view   = "timeSeries"
#           region = "us-east-1"
#           period = 60

#           metrics = [
#             [
#               "AWS/ApplicationELB",
#               "HealthyHostCount",
#               "LoadBalancer",
#               join("/", slice(split("/", aws_lb.internal_alb.arn), 1, 4)),
#               "TargetGroup",
#               join("/", slice(split("/", aws_lb_target_group.internal_tg.arn), 1, 3))
#             ]
#           ]
#         }
#       },

#       # APPLICATION EC2 CPU

#       {
#         type   = "metric"
#         x      = 0
#         y      = 12
#         width  = 12
#         height = 6

#         properties = {
#           title = "Private App EC2 Average CPU"

#           view   = "timeSeries"
#           region = "us-east-1"
#           period = 300

#           metrics = [
#             [
#               "AWS/EC2",
#               "CPUUtilization",
#               "AutoScalingGroupName",
#               aws_autoscaling_group.app_asg.name
#             ]
#           ]
#         }
#       },

#       # RDS CPU

#       {
#         type   = "metric"
#         x      = 12
#         y      = 12
#         width  = 12
#         height = 6

#         properties = {
#           title = "RDS CPU Utilization"

#           view   = "timeSeries"
#           region = "us-east-1"
#           period = 300

#           metrics = [
#             [
#               "AWS/RDS",
#               "CPUUtilization",
#               "DBInstanceIdentifier",
#               aws_db_instance.main.identifier
#             ]
#           ]
#         }
#       },

#       # RDS DATABASE CONNECTIONS

#       {
#         type   = "metric"
#         x      = 0
#         y      = 18
#         width  = 12
#         height = 6

#         properties = {
#           title = "RDS Database Connections"

#           view   = "timeSeries"
#           region = "us-east-1"
#           period = 300

#           metrics = [
#             [
#               "AWS/RDS",
#               "DatabaseConnections",
#               "DBInstanceIdentifier",
#               aws_db_instance.main.identifier
#             ]
#           ]
#         }
#       },

#       # WAF BLOCKED REQUESTS

#       {
#         type   = "metric"
#         x      = 12
#         y      = 18
#         width  = 12
#         height = 6

#         properties = {
#           title = "AWS WAF Blocked Requests"

#           view   = "timeSeries"
#           region = "us-east-1"
#           period = 300

#           metrics = [
#             [
#               "AWS/WAFV2",
#               "BlockedRequests",
#               "WebACL",
#               "ThreeTierALBWAF",
#               "Rule",
#               "ALL",
#               "Region",
#               "us-east-1"
#             ]
#           ]
#         }
#       }
#     ]
#   })
# }