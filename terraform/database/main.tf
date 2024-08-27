resource "random_password" "admin_db_password" {
  length  = 15
  special = true
  min_lower = 5
  min_numeric = 4
  min_special = 3
  min_upper = 3
}

resource "random_password" "comman_db_password" {
  length  = 15
  special = true
  min_lower = 5
  min_numeric = 4
  min_special = 3
  min_upper = 3
}

# data "scaleway_vpc" "vpc_name" {
#   name = "vpc_infra_prj_m2"
# }
# resource "scaleway_vpc_private_network" "pn_db" {
#     name = "subnet_db"
#     tags = ["prod","k8s","tf","pn","postgres"]
#     vpc_id = data.scaleway_vpc.vpc_name.id
# }

data "scaleway_vpc_private_network" "pn_k8s" {
  name = "subnet_k8s"
}

resource "scaleway_rdb_instance" "main" {
  name           = "rdb_postgres"
  node_type      = "DB-DEV-S"
  engine         = "PostgreSQL-14"
  is_ha_cluster  = true
  
  private_network {
    pn_id = data.scaleway_vpc_private_network.pn_k8s.id
    enable_ipam = true
  }

  user_name      = "admin"
  password       = random_password.admin_db_password.result

  disable_backup            = false
  backup_schedule_frequency = 24 # every day
  backup_schedule_retention = 7  # keep it one week

  depends_on = [ scaleway_vpc_private_network.pn_db , random_password.admin_db_password]
}

resource "scaleway_rdb_database" "main" {
  instance_id    = scaleway_rdb_instance.main.id
  name           = var.comman_db_name
}

resource "scaleway_rdb_user" "main" {
  instance_id = scaleway_rdb_instance.main.id
  name        = "comman-db-user"
  password    = random_password.comman_db_password.result
  is_admin    = false
  depends_on = [ random_password.comman_db_password ]
}

resource "scaleway_rdb_privilege" "main" {
  instance_id   = scaleway_rdb_instance.main.id
  user_name     = scaleway_rdb_user.main.name
  database_name = scaleway_rdb_database.main.name
  permission    = "all"
}