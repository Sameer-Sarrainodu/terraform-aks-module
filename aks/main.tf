resource "azurerm_kubernetes_cluster" "aks" {

  name = var.name

  location = var.location

  resource_group_name = var.resource_group_name

  dns_prefix = var.dns_prefix

  kubernetes_version = var.kubernetes_version

  sku_tier = "Free"

  automatic_upgrade_channel = "patch"

  role_based_access_control_enabled = true

  oidc_issuer_enabled = true

  workload_identity_enabled = true

  image_cleaner_enabled = true

  image_cleaner_interval_hours = 48

  local_account_disabled = false

  private_cluster_enabled = false

  node_resource_group = "${var.resource_group_name}-nodes"

  identity {

    type = "SystemAssigned"
  }

  default_node_pool {

    name = "systempool"

    vm_size = var.system_nodepool_vm_size

    vnet_subnet_id = var.system_subnet_id

    auto_scaling_enabled = true

    min_count = 1

    max_count = 3

    node_count = 1

    orchestrator_version = var.kubernetes_version

    only_critical_addons_enabled = true

    type = "VirtualMachineScaleSets"

    zones = ["1"]

    temporary_name_for_rotation = "syspooltmp"
  }

  network_profile {

    network_plugin = "azure"

    network_policy = "azure"

    load_balancer_sku = "standard"

    outbound_type = "loadBalancer"

    dns_service_ip = "10.20.0.10"

    service_cidr = "10.20.0.0/16"

    pod_cidr = null
  }

  dynamic "oms_agent" {
      for_each = var.log_analytics_workspace_id != null ? [1] : []
      content {
        log_analytics_workspace_id = var.log_analytics_workspace_id
      }
    }

  tags = var.tags
}

resource "azurerm_kubernetes_cluster_node_pool" "app" {

  name = "apppool"

  kubernetes_cluster_id = azurerm_kubernetes_cluster.aks.id

  vm_size = var.app_nodepool_vm_size

  vnet_subnet_id = var.app_subnet_id

  auto_scaling_enabled = true

  min_count = 1

  max_count = 5

  node_count = 1

  orchestrator_version = var.kubernetes_version

  mode = "User"

  os_type = "Linux"

  os_sku = "Ubuntu"

  priority = "Regular"

  zones = ["1"]

  tags = var.tags
}

resource "azurerm_role_assignment" "acr_pull" {

  principal_id = azurerm_kubernetes_cluster.aks.kubelet_identity[0].object_id

  role_definition_name = "AcrPull"

  scope = var.acr_id
}