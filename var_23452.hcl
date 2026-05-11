variable "instance_type" {
  description = "EC2 instance type for the compute resource"
  type        = string
  default     = "t3.micro"

  validation {
    condition     = can(regex("^t[0-9]+\\.", var.instance_type))
    error_message = "Instance type must start with 't' followed by numbers and a dot."
  }

  tags = {
    Environment = "development"
    ManagedBy   = "terraform"
  }
}
