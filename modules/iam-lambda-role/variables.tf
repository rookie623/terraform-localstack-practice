variable "role_name" {
  description = "Nombre del rol de IAM"
  type        = string
}

variable "bucket_arn" {
  description = "ARN del bucket al que el rol necesita acceso"
  type        = string
}