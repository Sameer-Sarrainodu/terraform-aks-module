output "aks_id" {

  value = azurerm_kubernetes_cluster.aks.id
}

output "aks_name" {

  value = azurerm_kubernetes_cluster.aks.name
}

output "kube_config" {

  sensitive = true

  value = azurerm_kubernetes_cluster.aks.kube_config_raw
}

output "node_resource_group" {

  value = azurerm_kubernetes_cluster.aks.node_resource_group
}

output "oidc_issuer_url" {

  value = azurerm_kubernetes_cluster.aks.oidc_issuer_url
}