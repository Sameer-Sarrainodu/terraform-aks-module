variable "name" {}

variable "location" {}

variable "resource_group_name" {}

variable "dns_prefix" {}

variable "kubernetes_version" {}

variable "system_nodepool_vm_size" {}

variable "app_nodepool_vm_size" {}

variable "system_subnet_id" {}

variable "app_subnet_id" {}

variable "acr_id" {}

variable "log_analytics_workspace_id" {
  type = string
  default = null
}

variable "tags" {

  type = map(string)

  default = {}
}