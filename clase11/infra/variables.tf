variable "aws_region" {
  description = "Región de AWS"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Nombre del entorno (dev, qa)"
  type        = string
  default     = "dev"
}

variable "instance_type" {
  description = "Tipo de instancia EC2"
  type        = string
  default     = "t3.micro"
}

variable "log_retention_days" {
  description = "Días de retención del log group de CloudWatch"
  type        = number
  default     = 14
}

variable "bucket_name" {
  description = "Nombre globalmente único del bucket S3 del lab (LAB_BUCKET_NAME)"
  type        = string
}

variable "http_cidrs" {
  description = "IPs autorizadas para HTTP 80, cada una en formato x.x.x.x/32 (LAB_HTTP_CIDR)"
  type        = list(string)

  validation {
    condition     = length(var.http_cidrs) > 0 && alltrue([for c in var.http_cidrs : can(regex("^([0-9]{1,3}\\.){3}[0-9]{1,3}/32$", c))])
    error_message = "http_cidrs debe tener al menos una IP, y cada una en formato x.x.x.x/32."
  }
}
