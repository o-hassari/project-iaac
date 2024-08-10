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

variable "region-az-1" {
  type = string
}

variable "region-az-2" {
  type = string
}

# variable "region-az-3" {
#   type = string
# }

variable "vpc-k8s-cluster-name" {
  type = string
}

variable "vpc-k8s-cluster-id" {
  type = string
}