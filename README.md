# infrastructure

# kubeconfig
$env:KUBECONFIG = "C:\Users\ossam\Downloads\kubeconfig-k8s-bold-curran.yaml"

## Getting started

scaleway creds:


new:
# main.tf
variable "access_key" {
  type = string
  sensitive = true
}
variable "secret_key" {
  type = string
  sensitive = true
}
variable "organization_id" {
  type = string
  sensitive = true
}
variable "project_id" {
  type = string
  sensitive = true
}
provider "scaleway" {
  access_key      = var.access_key
  secret_key      = var.secret_key
  organization_id = var.organization_id
  project_id      = var.project_id
}
# scaleway.auto.tfvars
access_key = "SCW8EQ74T82ARDT5T3XF"
secret_key = "2dde70c5-4721-4275-815d-7df11eeb7c86"
organization_id = "97f5af02-8c62-498f-b0a2-af4eb70d073d"
project_id = "b326aaeb-64b2-4a61-b107-699804a80923"
------------
scw init -p newprofile \
  access-key=SCWC2PTNSJTYC65Y86CH\
  secret-key=56db1469-114f-4e9d-adf1-293d88a8fd3a\
  organization-id=72a41407-5c33-49ba-89ae-9d8f63a7ea9c\
  project-id=72a41407-5c33-49ba-89ae-9d8f63a7ea9c


.env:
SCW_ACCESS_KEY=SCWC2PTNSJTYC65Y86CH
SCW_SECRET_KEY=56db1469-114f-4e9d-adf1-293d88a8fd3a
SCW_DEFAULT_ORGANIZATION_ID=72a41407-5c33-49ba-89ae-9d8f63a7ea9c
SCW_DEFAULT_PROJECT_ID=72a41407-5c33-49ba-89ae-9d8f63a7ea9c

terraform

# main.tf
variable "access_key" {
  type = string
  sensitive = true
}
variable "secret_key" {
  type = string
  sensitive = true
}
variable "organization_id" {
  type = string
  sensitive = true
}
variable "project_id" {
  type = string
  sensitive = true
}
provider "scaleway" {
  access_key      = var.access_key
  secret_key      = var.secret_key
  organization_id = var.organization_id
  project_id      = var.project_id
}
# scaleway.auto.tfvars
access_key = "SCWC2PTNSJTYC65Y86CH"
secret_key = "56db1469-114f-4e9d-adf1-293d88a8fd3a"
organization_id = "72a41407-5c33-49ba-89ae-9d8f63a7ea9c"
project_id = "72a41407-5c33-49ba-89ae-9d8f63a7ea9c"