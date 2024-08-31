output "user_redis_pwd" {
  description = "user redis password"
  value       = random_password.redis_password.result
  sensitive = true
}

output "redis_private_ip" {
  value = split("/", scaleway_redis_cluster.main.private_network[0].service_ips[0])[0]
  #alue = scaleway_rdb_instance.main.endpoint_ip
}

# output "redis_port" {
#   value = scaleway_redis_cluster.main.private_network[0].endpoint_id
# }
