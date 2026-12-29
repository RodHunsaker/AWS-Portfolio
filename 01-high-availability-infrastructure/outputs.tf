output "alb_dns_name" {
  description = "Public DNS name of the Application Load Balancer"
  value       = module.compute.alb_dns_name
}

output "asg_name" {
  description = "Name of the portfolio Auto Scaling Group"
  value       = module.compute.asg_name
}