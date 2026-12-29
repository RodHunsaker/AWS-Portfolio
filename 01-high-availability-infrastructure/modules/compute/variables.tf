variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}

variable "public_subnet_ids" {
  description = "IDs of the public subnets"
  type        = list(string)
}

variable "private_subnet_ids" {
  description = "IDs of the private subnets"
  type        = list(string)
}

variable "name_prefix" {
  description = "Resource naming prefix"
  type        = string
}

variable "project_tag" {
  description = "Project identification tag"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}