# # ASG CPU Alarm

# resource "aws_cloudwatch_metric_alarm" "app_asg_cpu" {

#   alarm_name = "Three-Tier-App-ASG-High-CPU"

#   alarm_description = "Private application EC2 instances have high average CPU"

#   namespace   = "AWS/EC2"
#   metric_name = "CPUUtilization"

#   statistic = "Average"

#   period = 300

#   evaluation_periods = 2

#   threshold = 80

#   comparison_operator = "GreaterThanOrEqualToThreshold"

#   alarm_actions = [
#     aws_sns_topic.alerts.arn
# ]

#   ok_actions = [
#   aws_sns_topic.alerts.arn
# ]

#   dimensions = {
#     AutoScalingGroupName = aws_autoscaling_group.app_asg.name
#   }

#   treat_missing_data = "notBreaching"
# }

# # RDS HIGH CPU

# resource "aws_cloudwatch_metric_alarm" "rds_cpu" {

#   alarm_name = "Three-Tier-RDS-High-CPU"

#   alarm_description = "RDS database CPU utilization is high"

#   namespace   = "AWS/RDS"
#   metric_name = "CPUUtilization"

#   statistic = "Average"

#   period = 300

#   evaluation_periods = 2

#   threshold = 80

#   comparison_operator = "GreaterThanOrEqualToThreshold"

#   alarm_actions = [
#     aws_sns_topic.alerts.arn
# ]

#   ok_actions = [
#     aws_sns_topic.alerts.arn
# ]

#   dimensions = {
#     DBInstanceIdentifier = aws_db_instance.main.identifier
#   }

#   treat_missing_data = "notBreaching"
# }

# # RDS DATABASE CONNECTIONS

# resource "aws_cloudwatch_metric_alarm" "rds_connections" {

#   alarm_name = "Three-Tier-RDS-High-Connections"

#   alarm_description = "RDS database has a high number of connections"

#   namespace   = "AWS/RDS"
#   metric_name = "DatabaseConnections"

#   statistic = "Average"

#   period = 300

#   evaluation_periods = 2

#   threshold = 100

#   comparison_operator = "GreaterThanOrEqualToThreshold"

#   alarm_actions = [
#     aws_sns_topic.alerts.arn
# ]

#   ok_actions = [
#     aws_sns_topic.alerts.arn
# ]

#   dimensions = {
#     DBInstanceIdentifier = aws_db_instance.main.identifier
#   }

#   treat_missing_data = "notBreaching"
# }

# # RDS LOW FREE STORAGE

# resource "aws_cloudwatch_metric_alarm" "rds_storage" {

#   alarm_name = "Three-Tier-RDS-Low-Storage"

#   alarm_description = "RDS database has less than 2 GB free storage"

#   namespace   = "AWS/RDS"
#   metric_name = "FreeStorageSpace"

#   statistic = "Average"

#   period = 300

#   evaluation_periods = 2

#   threshold = 2147483648

#   comparison_operator = "LessThanOrEqualToThreshold"

#   alarm_actions = [
#     aws_sns_topic.alerts.arn
# ]

#   ok_actions = [
#     aws_sns_topic.alerts.arn
# ]

#   dimensions = {
#     DBInstanceIdentifier = aws_db_instance.main.identifier
#   }

#   treat_missing_data = "notBreaching"
# }

# resource "aws_cloudwatch_metric_alarm" "waf_blocked_requests" {

#   alarm_name = "Three-Tier-WAF-Blocked-Requests"

#   alarm_description = "AWS WAF is blocking a high number of requests"

#   namespace   = "AWS/WAFV2"
#   metric_name = "BlockedRequests"

#   statistic = "Sum"

#   period = 300

#   evaluation_periods = 1

#   threshold = 100

#   comparison_operator = "GreaterThanOrEqualToThreshold"

#   alarm_actions = [
#     aws_sns_topic.alerts.arn
# ]

#   ok_actions = [
#     aws_sns_topic.alerts.arn
# ]

#   dimensions = {
#     WebACL = aws_wafv2_web_acl.main.visibility_config[0].metric_name
#     Region = "us-east-1"
#     Rule   = "ALL"
#   }

#   treat_missing_data = "notBreaching"
# }

