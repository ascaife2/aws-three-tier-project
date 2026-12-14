# resource "aws_sns_topic" "alerts" {
#   name = "Three-Tier-CloudWatch-Alerts"
# }

# resource "aws_sns_topic_subscription" "email" {
#   topic_arn = aws_sns_topic.alerts.arn

#   protocol = "email"

#   endpoint = "YOUR-EMAIL-ADDRESS"
# }