variable "region" {
  default = "ap-south-1" # Mumbai
}

variable "profile" {
  default = "default"
}

variable "project_name" {
  default = "uber-clone"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "public_subnets" {
  default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnets" {
  default = ["10.0.3.0/24", "10.0.4.0/24"]
}

variable "db_subnets" {
  default = ["10.0.5.0/24", "10.0.6.0/24"]
}

variable "azs" {
  default = ["ap-south-1a", "ap-south-1b"]
}

variable "db_username" {}
variable "db_password" {}
