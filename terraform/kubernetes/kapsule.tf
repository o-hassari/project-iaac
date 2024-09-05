# resource "scaleway_instance_security_group" "kapsule" {
#   name                    = "kubernetes ${split("/", scaleway_k8s_cluster.kapsule_multi_az.id)[1]}"
#   inbound_default_policy  = "drop"
#   outbound_default_policy = "accept"
#   stateful                = true


#   zone = var.region_az_1

#   inbound_rule {
#     action   = "accept"
#     protocol = "UDP"
#     port     = "500"
#   }


#   outbound_rule {
#     action   = "accept"
#     protocol = "UDP"
#     port     = "500"
#   }

#   # SMTP rule on port 25
#   inbound_rule {
#     action   = "accept"
#     protocol = "TCP"
#     port     = "25"
#   }
  
#   outbound_rule {
#     action   = "accept"
#     protocol = "TCP"
#     port     = "25"
#   }

#   # Submission rule on port 587
#   inbound_rule {
#     action   = "accept"
#     protocol = "TCP"
#     port     = "587"
#   }

  
#   outbound_rule {
#     action   = "accept"
#     protocol = "TCP"
#     port     = "587"
#   }

#   depends_on              = [scaleway_k8s_cluster.kapsule_multi_az]
# }


resource "scaleway_k8s_cluster" "kapsule_multi_az" {
  name = "kapsule-multi-az"
  tags = ["prod","k8s","tf","multi-az"]

  type    = "kapsule"
  version = "1.30"
  cni     = "cilium"

  delete_additional_resources = true



  timeouts {
    create = "30m"
    update = "30m"
  }

  autoscaler_config {
    ignore_daemonsets_utilization = true
    # balance_similar_node_groups   = true
    scale_down_delay_after_add = "15m" # How long after scale up that scale down evaluation resumes.
    scale_down_unneeded_time = "5m" # How long a node should be unneeded before it is eligible for scale down.
  }

  auto_upgrade {
    enable                        = true
    maintenance_window_day        = "sunday"
    maintenance_window_start_hour = 2
  }

  private_network_id = scaleway_vpc_private_network.pn_a.id

  depends_on = [ scaleway_vpc_private_network.pn_a,  scaleway_vpc_public_gateway.pgw1, scaleway_vpc_public_gateway.pgw2]
}

resource "scaleway_k8s_pool" "pool-multi-az" {
  for_each = {
    "${var.region_az_1}" = 1,
    "${var.region_az_2}" = 2
  }

  name                   = "pool-${each.key}"
  zone                   = each.key
  tags                   = ["prod","k8s","multi-az"]
  cluster_id             = scaleway_k8s_cluster.kapsule_multi_az.id
  node_type              = "DEV1-L"
  size                   = 1
  min_size               = 1
  max_size               = 4
  autoscaling            = true
  autohealing            = true
  container_runtime      = "containerd"
  root_volume_size_in_gb = 20
  public_ip_disabled = true
  
  depends_on = [ scaleway_k8s_cluster.kapsule_multi_az, scaleway_vpc_gateway_network.main1, scaleway_vpc_gateway_network.main2 ]

}
