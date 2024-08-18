
# # Get info by name
# data "scaleway_vpc" "vpc-k8s" {
#   #name = var.vpc-k8s-cluster-name
#     vpc_id = var.vpc-k8s-cluster-id
# }
resource "scaleway_vpc" "vpc_k8s" {
  name           = "vpc-cluster-k8s"
  tags           = ["prod","k8s", "tf","vpc","routing"]
  enable_routing = true
#   region = "nl-ams" #var.region
}
resource "scaleway_vpc_private_network" "pn_a" {
    name = "subnet_a"
    tags = ["prod","k8s","tf","pn"]
    vpc_id = scaleway_vpc.vpc-k8s.id
}
