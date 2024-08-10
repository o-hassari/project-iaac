
# # Get info by name
# data "scaleway_vpc" "vpc-k8s" {
#   #name = var.vpc-k8s-cluster-name
#     vpc_id = var.vpc-k8s-cluster-id
# }

# resource "scaleway_vpc_private_network" "k8s-pn-priv-1" {
#     name = "subnet-private-1"
#     tags = ["k8s", "terraform", "pn-k8s"]

#     ipv4_subnet {
#       subnet = "192.168.0.0/24"
#     }
#     vpc_id = "62255cff-9af8-43b6-9a18-68e17b1666c2"
#     # vpc_id = data.scaleway_vpc.vpc-k8s.id
#     # vpc_id = var.vpc-k8s-cluster-id
#     # zone = var.region-az-1
# }

# resource "scaleway_vpc_private_network" "k8s-pn-priv-2" {
#     name = "subnet-private-2"
#     tags = ["k8s", "terraform", "pn-k8s"]

#     ipv4_subnet {
#       subnet = "192.168.1.0/24"
#     }

#     vpc_id = var.vpc-k8s-cluster-id
#     zone = var.region-az-2
# }

# resource "scaleway_vpc_private_network" "k8s-pn-pub-1" {
#     name = "subnet-public-1"
#     tags = ["k8s", "terraform", "pn-k8s"]

#     ipv4_subnet {
#       subnet = "192.168.1.0/24"
#     }
#     vpc_id = "62255cff-9af8-43b6-9a18-68e17b1666c2"
#     # vpc_id = var.vpc-k8s-cluster-id
#     # zone = var.region-az-1
# }

# resource "scaleway_vpc_private_network" "k8s-pn-pub-2" {
#     name = "subnet-public-2"
#     tags = ["k8s", "terraform", "pn-k8s"]

#     ipv4_subnet {
#       subnet = "192.168.3.0/24"
#     }

#     vpc_id = var.vpc-k8s-cluster-id
#     zone = var.region-az-2
# }