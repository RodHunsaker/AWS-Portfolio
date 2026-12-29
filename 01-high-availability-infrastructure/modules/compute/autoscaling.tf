resource "aws_autoscaling_group" "ec2" {
  name                      = "${var.name_prefix}-asg"
  min_size                  = 2
  desired_capacity          = 2
  max_size                  = 4
  health_check_type         = "ELB"
  health_check_grace_period = 300

  vpc_zone_identifier = var.private_subnet_ids

  target_group_arns = [
    aws_lb_target_group.ec2.arn
  ]

  launch_template {
    id      = aws_launch_template.ec2.id
    version = aws_launch_template.ec2.latest_version
  }

  min_elb_capacity          = 2
  wait_for_capacity_timeout = "15m"

  tag {
    key                 = "Name"
    value               = "${var.name_prefix}-asg"
    propagate_at_launch = false
  }

  tag {
    key                 = "Project"
    value               = var.project_tag
    propagate_at_launch = true
  }

  tag {
    key                 = "Environment"
    value               = var.environment
    propagate_at_launch = true
  }

  depends_on = [
    aws_lb_listener.http
  ]

  lifecycle {

    ignore_changes = [desired_capacity]
  }
}

output "asg_name" {
  description = "Name of the portfolio Auto Scaling Group"
  value       = aws_autoscaling_group.ec2.name
}

resource "aws_autoscaling_policy" "requests" {
  name                      = "${var.name_prefix}-request-scaling"
  autoscaling_group_name    = aws_autoscaling_group.ec2.name
  policy_type               = "TargetTrackingScaling"
  estimated_instance_warmup = 300

  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ALBRequestCountPerTarget"
      resource_label         = "${aws_lb.alb.arn_suffix}/${aws_lb_target_group.ec2.arn_suffix}"
    }

    target_value     = 60
    disable_scale_in = false
  }
}