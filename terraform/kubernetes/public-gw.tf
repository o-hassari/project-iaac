resource "scaleway_ipam_ip" "ip01" {
  source {
    private_network_id = scaleway_vpc_private_network.pn_a.id
  }

  region = var.region
  
  depends_on = [ scaleway_vpc_private_network.pn_a ]
}

resource "scaleway_vpc_public_gateway" "pgw" {
    name = "public_gateway_k8s"
    type = "VPC-GW-S"
    tags = ["prod","k8s","tf","pgw"]
    enable_smtp = true

    zone = var.region-az-1
}

resource scaleway_vpc_gateway_network main {
  gateway_id = scaleway_vpc_public_gateway.pgw.id
  private_network_id = scaleway_vpc_private_network.pn_a.id
  enable_masquerade = true

  zone = var.region-az-1
  
  ipam_config {
    push_default_route = true
    ipam_ip_id = scaleway_ipam_ip.ip01.id
  }

  depends_on = [ scaleway_vpc_private_network.pn_a, scaleway_vpc_public_gateway.pgw ]
}