resource "scaleway_ipam_ip" "ip01" {
  source {
    private_network_id = scaleway_vpc_private_network.pn_a.id
  }

  region = var.region
  
  depends_on = [ scaleway_vpc_private_network.pn_a ]
}

resource "scaleway_ipam_ip" "ip02" {
  source {
    private_network_id = scaleway_vpc_private_network.pn_a.id
  }

  region = var.region
  
  depends_on = [ scaleway_vpc_private_network.pn_a ]
}

resource "scaleway_vpc_public_gateway" "pgw1" {
    name = "public_gateway_k8s_az1"
    type = "VPC-GW-S"
    tags = ["prod","k8s","tf","pgw"]
    enable_smtp = true

    zone = var.region-az-1
}

resource "scaleway_vpc_public_gateway" "pgw2" {
    name = "public_gateway_k8s_az2"
    type = "VPC-GW-S"
    tags = ["prod","k8s","tf","pgw"]
    enable_smtp = true

    zone = var.region-az-2
}


resource scaleway_vpc_gateway_network main1 {
  gateway_id = scaleway_vpc_public_gateway.pgw1.id
  private_network_id = scaleway_vpc_private_network.pn_a.id
  enable_masquerade = true

  zone = var.region-az-1
  
  ipam_config {
    push_default_route = true
    ipam_ip_id = scaleway_ipam_ip.ip01.id
  }

  depends_on = [ scaleway_vpc_private_network.pn_a, scaleway_vpc_public_gateway.pgw1 ]
}

resource scaleway_vpc_gateway_network main2 {
  gateway_id = scaleway_vpc_public_gateway.pgw2.id
  private_network_id = scaleway_vpc_private_network.pn_a.id
  enable_masquerade = true

  zone = var.region-az-2
  
  ipam_config {
    push_default_route = true
    ipam_ip_id = scaleway_ipam_ip.ip02.id
  }

  depends_on = [ scaleway_vpc_private_network.pn_a, scaleway_vpc_public_gateway.pgw2 ]
}