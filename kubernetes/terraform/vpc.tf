# resource "scaleway_vpc" "vpc-k8s" {
#   name           = "vpc-cluster-k8s"
#   tags           = ["k8s", "terraform", "routing"]
#   enable_routing = true
#   region = "nl-ams" #var.region
# }