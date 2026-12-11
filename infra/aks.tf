variable "node_vm_size" {
  type    = string
  default = "Standard_B2s_v2"
}

resource "azurerm_kubernetes_cluster" "aks" {
  name                = "aks-quiz"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  dns_prefix          = "aksquiz"
  sku_tier            = "Free"

  default_node_pool {
    name       = "system"
    vm_size    = var.node_vm_size
    node_count = 1
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin      = "azure"
    network_plugin_mode = "overlay"
  }
}

output "aks_name" {
  value = azurerm_kubernetes_cluster.aks.name
}