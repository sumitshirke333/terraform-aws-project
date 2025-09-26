variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "public_cidrs" {
  type        = list(string)
  description = "CIDR blocks for public subnets"
}

variable "private_cidrs" {
  type        = list(string)
  description = "CIDR blocks for private subnets"
}

variable "db_cidrs" {
  type        = list(string)
  description = "CIDR blocks for database subnets"
}

variable "azs" {
  type        = list(string)
  description = "Availability zones"
}

variable "project" {
  description = "Project name"
  type        = string
}
