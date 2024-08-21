
# Get info by name
data "scaleway_vpc" "vpc_k8s" {
  name = "vpc_infra_prj_m2"
}
# resource "scaleway_vpc" "vpc_k8s" {
#   name           = "vpc-cluster-k8s"
#   tags           = ["prod","k8s", "tf","vpc","routing"]
#   enable_routing = true
#   region = var.region
# }
resource "scaleway_vpc_private_network" "pn_a" {
    name = "subnet_k8s"
    tags = ["prod","k8s","tf","pn"]
    vpc_id = data.scaleway_vpc.vpc_k8s.id
}
