resource "aws_lb" "alb" {
  name                       = "${var.name_prefix}-alb"
  internal                   = false
  load_balancer_type         = "application"
  ip_address_type            = "ipv4"
  enable_deletion_protection = false
  drop_invalid_header_fields = true

  security_groups = [aws_security_group.alb.id]

  subnets = var.public_subnet_ids

  tags = {
    Name        = "${var.name_prefix}-alb"
    Project     = var.project_tag
    Environment = var.environment
  }
}

resource "aws_lb_target_group" "ec2" {
  name                 = "${var.name_prefix}-tg"
  port                 = 80
  protocol             = "HTTP"
  target_type          = "instance"
  vpc_id               = var.vpc_id
  deregistration_delay = 30

  health_check {
    enabled             = true
    path                = "/health"
    protocol            = "HTTP"
    port                = "traffic-port"
    matcher             = "200"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }
  tags = {
    Name        = "${var.name_prefix}-tg"
    Project     = var.project_tag
    Environment = var.environment
  }
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.ec2.arn
  }

  tags = {
    Name        = "${var.name_prefix}-http-listener"
    Project     = var.project_tag
    Environment = var.environment
  }
}

output "alb_dns_name" {
  description = "Public DNS name of the Application Load Balancer"
  value       = aws_lb.alb.dns_name
}
