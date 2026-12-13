terraform {
  required_version = ">= 1.8.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

variable "environment" {
  type        = string
  description = "Target environment (dev, uat, prod)"
}

variable "workload_name" {
  type        = string
  default     = "orders-api"
  description = "Workload identifier"
}

variable "location" {
  type    = string
  default = "eastus2"
}

variable "cost_center" {
  type        = string
  description = "Mandatory FinOps cost center"
}

resource "azurerm_resource_group" "workload" {
  name     = "rg-${var.workload_name}-${var.environment}"
  location = var.location

  tags = {
    environment = var.environment
    cost-center = var.cost_center
    managed-by  = "idp-terraform"
  }
}

output "resource_group_id" {
  value = azurerm_resource_group.workload.id
}
