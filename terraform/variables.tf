variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "instance_count" {
  description = "Number of web servers"
  type        = number
  default     = 2

  validation {
    condition     = var.instance_count >= 2
    error_message = "At least two web servers are required."
  }
}