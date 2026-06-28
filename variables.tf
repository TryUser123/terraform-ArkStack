variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-southeast-1"
}

variable "vpc_cidr_block" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR for public subnet A"
  type        = string
  default = "10.0.1.0/24"
}

variable "public_subnet_cidr_2" {
  description = "CIDR for second public subnet (as AWS need more than 1 AZ)"
  type        = string
  default = "10.0.2.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR for private subnet B"
  type        = string
  default = "10.0.101.0/24"
}

variable "ssh_allowed_cidr" {
  description = "Allowed SSH CIDR"
  type = string
  default = "118.189.0.0/16"
}

variable "http_allowed_cidrs" {
  description = "Allowed HTTP CIDR"
  type = list(string)
  default = [
    "118.189.0.0/16",
    "116.206.0.0/16",
    "223.25.0.0/16"
  ]
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "public_key_path" {
  description = "Path to public ssh key"
  type = string
}