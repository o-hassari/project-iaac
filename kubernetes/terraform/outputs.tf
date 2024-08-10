# output "kubeconfig" {
#   depends_on = [ scaleway_k8s_pool.john ]
#   description = "kubeconfig all"
#   value       = scaleway_k8s_cluster.jack.kubeconfig
#   sensitive   = true
# }

# output "cluster_id" {
#   description = "cluster id"
#   value       = scaleway_k8s_cluster.jack.id
# }

# //{region}/{id}
# output "region" {
#   description = "cluster region"
#   value       = scaleway_k8s_cluster.jack.region
# }

# output "kubectl_config" {
#   description = "K8s config"
#   value = scaleway_k8s_cluster.jack.kubeconfig[0].config_file 
#   sensitive = true
# }