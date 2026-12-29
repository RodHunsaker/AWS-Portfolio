moved {
  from = aws_eip.nat_1
  to   = module.network.aws_eip.nat_1
}

moved {
  from = aws_eip.nat_2
  to   = module.network.aws_eip.nat_2
}

moved {
  from = aws_internet_gateway.main
  to   = module.network.aws_internet_gateway.main
}

moved {
  from = aws_nat_gateway.nat_1
  to   = module.network.aws_nat_gateway.nat_1
}

moved {
  from = aws_nat_gateway.nat_2
  to   = module.network.aws_nat_gateway.nat_2
}

moved {
  from = aws_route.private_1_internet
  to   = module.network.aws_route.private_1_internet
}

moved {
  from = aws_route.private_2_internet
  to   = module.network.aws_route.private_2_internet
}

moved {
  from = aws_route.public_internet
  to   = module.network.aws_route.public_internet
}

moved {
  from = aws_route_table.private_1
  to   = module.network.aws_route_table.private_1
}

moved {
  from = aws_route_table.private_2
  to   = module.network.aws_route_table.private_2
}

moved {
  from = aws_route_table.public
  to   = module.network.aws_route_table.public
}

moved {
  from = aws_route_table_association.private_1
  to   = module.network.aws_route_table_association.private_1
}

moved {
  from = aws_route_table_association.private_2
  to   = module.network.aws_route_table_association.private_2
}

moved {
  from = aws_route_table_association.public_1
  to   = module.network.aws_route_table_association.public_1
}

moved {
  from = aws_route_table_association.public_2
  to   = module.network.aws_route_table_association.public_2
}

moved {
  from = aws_subnet.private_1
  to   = module.network.aws_subnet.private_1
}

moved {
  from = aws_subnet.private_2
  to   = module.network.aws_subnet.private_2
}

moved {
  from = aws_subnet.public_1
  to   = module.network.aws_subnet.public_1
}

moved {
  from = aws_subnet.public_2
  to   = module.network.aws_subnet.public_2
}

moved {
  from = aws_vpc.main
  to   = module.network.aws_vpc.main
}

moved {
  from = aws_autoscaling_group.ec2
  to   = module.compute.aws_autoscaling_group.ec2
}

moved {
  from = aws_autoscaling_policy.requests
  to   = module.compute.aws_autoscaling_policy.requests
}

moved {
  from = aws_iam_instance_profile.ec2
  to   = module.compute.aws_iam_instance_profile.ec2
}

moved {
  from = aws_iam_role.ec2
  to   = module.compute.aws_iam_role.ec2
}

moved {
  from = aws_iam_role_policy_attachment.ec2_ssm
  to   = module.compute.aws_iam_role_policy_attachment.ec2_ssm
}

moved {
  from = aws_launch_template.ec2
  to   = module.compute.aws_launch_template.ec2
}

moved {
  from = aws_lb.alb
  to   = module.compute.aws_lb.alb
}

moved {
  from = aws_lb_listener.http
  to   = module.compute.aws_lb_listener.http
}

moved {
  from = aws_lb_target_group.ec2
  to   = module.compute.aws_lb_target_group.ec2
}

moved {
  from = aws_security_group.alb
  to   = module.compute.aws_security_group.alb
}

moved {
  from = aws_security_group.ec2
  to   = module.compute.aws_security_group.ec2
}

moved {
  from = aws_vpc_security_group_egress_rule.alb_to_ec2
  to   = module.compute.aws_vpc_security_group_egress_rule.alb_to_ec2
}

moved {
  from = aws_vpc_security_group_egress_rule.ec2_https
  to   = module.compute.aws_vpc_security_group_egress_rule.ec2_https
}

moved {
  from = aws_vpc_security_group_ingress_rule.alb_http
  to   = module.compute.aws_vpc_security_group_ingress_rule.alb_http
}

moved {
  from = aws_vpc_security_group_ingress_rule.ec2_from_alb
  to   = module.compute.aws_vpc_security_group_ingress_rule.ec2_from_alb
}
