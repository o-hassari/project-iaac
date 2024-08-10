# # Terraform configuration for Scaleway Kapsule cluster and node pools

# resource "scaleway_vpc_private_network" "pn_a" {
#     name = "subnet_a"
#     tags = ["prod","k8s","pn"]
#     # vpc_id = scaleway_vpc.vpc01.id
# }

# resource "scaleway_ipam_ip" "ip01" {
#   source {
#     private_network_id = scaleway_vpc_private_network.pn_a.id
#   }
# }

# resource "scaleway_vpc_public_gateway" "pgw" {
#     name = "public_gateway_k8s"
#     type = "VPC-GW-S"
#     tags = ["prod","k8s","pgw"]
#     enable_smtp = true

# }

# resource scaleway_vpc_gateway_network main {
#   gateway_id = scaleway_vpc_public_gateway.pgw.id
#   private_network_id = scaleway_vpc_private_network.pn_a.id
#   enable_masquerade = true
#   ipam_config {
#     push_default_route = true
#     ipam_ip_id = scaleway_ipam_ip.ip01.id
#   }
# }

resource "scaleway_k8s_cluster" "kapsule_multi_az" {
  name = "kapsule-multi-az"
  tags = ["prod","k8s","multi-az"]

  type    = "kapsule"
  version = "1.30"
  cni     = "cilium"

  delete_additional_resources = true

  autoscaler_config {
    ignore_daemonsets_utilization = true
    balance_similar_node_groups   = true
  }

  auto_upgrade {
    enable                        = true
    maintenance_window_day        = "sunday"
    maintenance_window_start_hour = 2
  }

  private_network_id = "658c529d-4277-4b5f-925a-190ecc341904" #scaleway_vpc_private_network.pn_a.id
}

resource "scaleway_k8s_pool" "pool-multi-az" {
  for_each = {
    "fr-par-1" = 1,
    "fr-par-2" = 2
    # "fr-par-3" = 3
  }

  name                   = "pool-${each.key}"
  zone                   = each.key
  tags                   = ["prod","k8s","multi-az"]
  cluster_id             = scaleway_k8s_cluster.kapsule_multi_az.id
  node_type              = "DEV1-M"
  size                   = 1
  min_size               = 1
  max_size               = 3
  autoscaling            = true
  autohealing            = true
#   container_runtime      = "containerd"
  root_volume_size_in_gb = 20
  public_ip_disabled = true
}