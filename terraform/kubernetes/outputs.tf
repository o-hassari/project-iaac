# output "kubeconfig" {
#   depends_on = [ scaleway_k8s_pool.${var.region-az-1} ]
#   description = "kubeconfig all"
#   value       = scaleway_k8s_cluster.kapsule_multi_az.kubeconfig
#   sensitive   = true
# }

output "cluster_id" {
  description = "cluster id"
  value       = scaleway_k8s_cluster.kapsule_multi_az.id
}

# //{region}/{id}
output "region" {
  description = "cluster region"
  value       = scaleway_k8s_cluster.kapsule_multi_az.region
}

output "kubectl_config" {
  description = "K8s config"
  value = scaleway_k8s_cluster.kapsule_multi_az.kubeconfig[0].config_file 
  sensitive = true
}