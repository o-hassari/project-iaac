variable "access_key" {
  type = string
  default = "value"
}

variable "organization_id" {
  type = string
  sensitive = true
}

variable "secret_key" {
  type = string  
}

variable "project_id" {
  type = string
}

variable "region" {
  type = string
}
