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

variable "availability_zones" {
  description = "Availability Zones for subnet deployment"
  type        = list(string)
}