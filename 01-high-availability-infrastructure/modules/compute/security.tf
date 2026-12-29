resource "aws_security_group" "alb" {
  name        = "${var.name_prefix}-alb-sg"
  description = "Security group for the Application Load Balancer"
  vpc_id      = var.vpc_id

  tags = {
    Name        = "${var.name_prefix}-alb-sg"
    Project     = var.project_tag
    Environment = var.environment
  }
}

resource "aws_security_group" "ec2" {
  name        = "${var.name_prefix}-ec2-sg"
  description = "Security group for private EC2 instances"
  vpc_id      = var.vpc_id

  tags = {
    Name        = "${var.name_prefix}-ec2-sg"
    Project     = var.project_tag
    Environment = var.environment
  }
}

resource "aws_vpc_security_group_ingress_rule" "alb_http" {
  security_group_id = aws_security_group.alb.id
  description       = "Allow inbound HTTP from the internet"

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"

  tags = {
    Name        = "${var.name_prefix}-alb-http-ingress"
    Project     = var.project_tag
    Environment = var.environment
  }
}

resource "aws_vpc_security_group_egress_rule" "alb_to_ec2" {
  security_group_id = aws_security_group.alb.id
  description       = "Allow outbound HTTP to private EC2 instances"

  referenced_security_group_id = aws_security_group.ec2.id
  from_port                    = 80
  to_port                      = 80
  ip_protocol                  = "tcp"

  tags = {
    Name        = "${var.name_prefix}-alb-to-ec2-egress"
    Project     = var.project_tag
    Environment = var.environment
  }
}

resource "aws_vpc_security_group_ingress_rule" "ec2_from_alb" {
  security_group_id = aws_security_group.ec2.id
  description       = "Allow inbound HTTP from the ALB"

  referenced_security_group_id = aws_security_group.alb.id
  from_port                    = 80
  to_port                      = 80
  ip_protocol                  = "tcp"

  tags = {
    Name        = "${var.name_prefix}-ec2-from-alb-ingress"
    Project     = var.project_tag
    Environment = var.environment
  }
}

resource "aws_vpc_security_group_egress_rule" "ec2_https" {
  security_group_id = aws_security_group.ec2.id
  description       = "Allow outbound HTTPS from private EC2 instances"

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"

  tags = {
    Name        = "${var.name_prefix}-ec2-https-egress"
    Project     = var.project_tag
    Environment = var.environment
  }
}