# output "admin_postgres_db_usr" {
#   description = "admin postgres db cluster user"
#   value       = random_password.admin_db_password.result
#   sensitive = true
# }
output "admin_postgres_db_pwd" {
  description = "admin postgres db cluster password"
  value       = random_password.admin_db_password.result
  sensitive = true
}

# output "comman_postgres_db_usr" {
#   description = "comman app postgres db cluster user"
#   value       = random_password.comman_db_password.result
#   sensitive = true
# }
output "comman_postgres_db_pwd" {
  description = "comman app postgres db cluster password"
  value       = random_password.comman_db_password.result
  sensitive = true
}

# data "scaleway_rdb_instance" "postgres_db" {
#   name = "rdb_postgres" 
# }

output "rdb_private_ip" {
  value = scaleway_rdb_instance.main.private_network[0].ip
  #alue = scaleway_rdb_instance.main.endpoint_ip
}

output "rdb_port" {
  value = scaleway_rdb_instance.main.private_network[0].port
}

# output "postgres_address" {
#   description = "postgres db ipma addr"
#   value       = random_password.comman_db_password
# }

# output "postgres_port" {
#   description = "postgres db ipma pwd"
#   value       = random_password.comman_db_password
# }