variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "us-west-2"
}

variable "aws_profile" {
  description = "AWS CLI authentication profile"
  type        = string
  default     = "portfolio"
}

variable "name_prefix" {
  description = "Resource naming prefix"
  type        = string
  default     = "portfolio-ha"
}

variable "project_tag" {
  description = "Project identification tag"
  type        = string
  default     = "AWS-Portfolio"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "Sandbox"
}
