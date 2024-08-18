resource "scaleway_vpc" "vpc_k8s" {
  name           = "vpc_infra_prj_m2"
  tags           = ["prod","k8s", "tf","vpc","routing"]
  enable_routing = true
  region = var.region
}