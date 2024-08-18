resource "scaleway_registry_namespace" "container_registry" {
  name        = "ns-prj-sw"
  description = "Main container registry for k8s cluster"
  is_public   = false
}