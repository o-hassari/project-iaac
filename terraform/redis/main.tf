data "scaleway_vpc_private_network" "pn_k8s" {
  name = "subnet_k8s"
}

resource "random_password" "redis_password" {
  length  = 15
  special = true
  min_lower = 5
  min_numeric = 4
  min_special = 3
  min_upper = 3
}

resource "scaleway_redis_cluster" "main" {
  name         = "comman_redis"
  version      = "7.0.5" #"6.2.7"
  node_type    = "RED1-MICRO"
  user_name    = "comman"
  password     = random_password.redis_password.result
  cluster_size = 1
  zone = var.region_az_1
  private_network {
    id          = "${data.scaleway_vpc_private_network.pn_k8s.id}"
    # service_ips = [
    #   "10.12.1.1/20",
    # ]
  }

}