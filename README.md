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

  SCW_ZONE: fr-par-1
  SCW_REGION: fr-par
  SCW_ACCESS_KEY: SCWDZAXZQ36M6X9Y0VQG
  SCW_SECRET_KEY: ca9ce203-03e6-496e-b77a-1b23f51af6b4
  SCW_PROJECT_ID: b927099d-08ac-462f-82f8-6ece0f818333
