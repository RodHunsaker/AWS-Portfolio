output "vpc_id" {
  description = "ID of the high availability VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets"

  value = [
    aws_subnet.public_1.id,
    aws_subnet.public_2.id
  ]

  depends_on = [
    aws_internet_gateway.main,
    aws_route.public_internet,
    aws_route_table_association.public_1,
    aws_route_table_association.public_2
  ]
}

output "private_subnet_ids" {
  description = "IDs of the private subnets"

  value = [
    aws_subnet.private_1.id,
    aws_subnet.private_2.id
  ]

  depends_on = [
    aws_route.public_internet,
    aws_route_table_association.public_1,
    aws_route_table_association.public_2,
    aws_route_table_association.private_1,
    aws_route_table_association.private_2,
    aws_route.private_1_internet,
    aws_route.private_2_internet
  ]
}