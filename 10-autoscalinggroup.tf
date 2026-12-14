# App Tier ASG

resource "aws_autoscaling_group" "app-tier-asg" {
  name_prefix      = "app-tier-asg"
  min_size         = 3
  max_size         = 9
  desired_capacity = 6

  vpc_zone_identifier = [
    aws_subnet.private-app1.id,
    aws_subnet.private-app2.id,
    aws_subnet.private-app3.id
  ]

  # Health Check Configuration
  health_check_type         = "ELB"
  health_check_grace_period = 300

  force_delete = false


  target_group_arns = [
    aws_lb_target_group.frontend.arn
  ]


  launch_template {
    id      = aws_launch_template.EC2-template.id
    version = "$Latest"
  }

  # Auto Scaling Group Metrics
  enabled_metrics = [
    "GroupMinSize",
    "GroupMaxSize",
    "GroupDesiredCapacity",
    "GroupInServiceInstances",
    "GroupTotalInstances"
  ]


  tag {
    key                 = "Name"
    value               = "app-tier-asg"
    propagate_at_launch = true
  }

  tag {
    key                 = "Environment"
    value               = "Production"
    propagate_at_launch = true
  }

  tag {
    key                 = "Tier"
    value               = "Application"
    propagate_at_launch = true
  }
}



# App Tier CPU Target Tracking Scaling Policy

resource "aws_autoscaling_policy" "app-asg-policy" {
  name                   = "app-asg-policy"
  autoscaling_group_name = aws_autoscaling_group.app-tier-asg.name

  policy_type               = "TargetTrackingScaling"
  estimated_instance_warmup = 120

  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }

    target_value = 75.0
  }
}