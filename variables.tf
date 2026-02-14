variable "aws_region" {
  description = "AWS region"
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name prefix"
  default     = "terraform-prod-demo"
}

variable "instance_type" {
  description = "EC2 instance type"
  default     = "t2.micro"
}
