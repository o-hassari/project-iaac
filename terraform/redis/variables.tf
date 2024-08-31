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

variable "region_az_1" {
  type = string
}

variable "region_az_2" {
  type = string
}

variable "comman_db_name" {
  type = string
  default = "comman"  
}