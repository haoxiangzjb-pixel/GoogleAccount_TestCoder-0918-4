# Terraform 模块：Azure 虚拟网络部署

variable "resource_group_name" {
  description = "资源组名称"
  type        = string
}

variable "location" {
  description = "Azure 区域位置"
  type        = string
  default     = "eastus"
}

variable "vnet_name" {
  description = "虚拟网络名称"
  type        = string
  default     = "myVNet"
}

variable "address_space" {
  description = "虚拟网络的地址空间 (CIDR)"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnets" {
  description = "子网配置列表"
  type = list(object({
    name          = string
    address_prefix = string
  }))
  default = [
    {
      name          = "subnet1"
      address_prefix = "10.0.1.0/24"
    },
    {
      name          = "subnet2"
      address_prefix = "10.0.2.0/24"
    }
  ]
}

variable "tags" {
  description = "资源标签"
  type        = map(string)
  default     = {}
}

resource "azurerm_virtual_network" "main" {
  name                = var.vnet_name
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.address_space

  tags = merge(var.tags, {
    Environment = "Production"
    ManagedBy   = "Terraform"
  })
}

resource "azurerm_subnet" "subnets" {
  for_each             = { for s in var.subnets : s.name => s }
  name                 = each.value.name
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = [each.value.address_prefix]
}

output "vnet_id" {
  description = "虚拟网络的资源 ID"
  value       = azurerm_virtual_network.main.id
}

output "vnet_name" {
  description = "虚拟网络名称"
  value       = azurerm_virtual_network.main.name
}

output "subnet_ids" {
  description = "所有子网的资源 ID 映射"
  value       = { for s in azurerm_subnet.subnets : s.name => s.id }
}
