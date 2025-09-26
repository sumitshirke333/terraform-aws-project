variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "db_subnets" {
  description = "Subnet IDs for DB"
  type        = list(string)
}

variable "sg_id" {
  description = "DB Security Group ID"
  type        = string
}

variable "db_username" {
  description = "Database username"
  type        = string
}

variable "db_password" {
  description = "Database password"
  type        = string
  sensitive   = true
}

variable "project" {
  description = "Project Name"
  type        = string
}
