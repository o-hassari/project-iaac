output "user_redis_pwd" {
  description = "user redis password"
  value       = random_password.redis_password.result
  sensitive = true
}

output "redis_private_ip" {
  value = flatten([
    for pn in scaleway_redis_cluster.main.private_network : [
      for ip in pn.service_ips : split("/", ip)[0]
    ]
  ])[0]
}
