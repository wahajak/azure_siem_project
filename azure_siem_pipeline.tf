variable "subscription_id" {
  description = "Azure subscription ID. Supply through a local tfvars file or environment; never hard-code credentials."
  type        = string
  sensitive   = true
}

variable "location" {
  description = "Azure region for the SIEM lab resources."
  type        = string
  default     = "Central India"
}

variable "resource_group_name" {
  description = "Name of the resource group created for this SIEM lab."
  type        = string
  default     = "sentinel-rg"
}

variable "workspace_name" {
  description = "Globally unique Log Analytics workspace name."
  type        = string
  default     = "sentinel-workspace-lab"
}

variable "environment" {
  description = "Environment tag applied to lab resources."
  type        = string
  default     = "lab"
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}

resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location

  tags = {
    project     = "azure-siem"
    environment = var.environment
    managed_by  = "terraform"
  }
}

resource "azurerm_log_analytics_workspace" "law" {
  name                = var.workspace_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  sku                 = "PerGB2018"
  retention_in_days   = 30

  tags = {
    project     = "azure-siem"
    environment = var.environment
    managed_by  = "terraform"
  }
}

resource "azurerm_sentinel_log_analytics_workspace_onboarding" "sentinel" {
  workspace_id = azurerm_log_analytics_workspace.law.id
}

output "resource_group_name" {
  value       = azurerm_resource_group.rg.name
  description = "Resource group containing the SIEM lab."
}

output "workspace_id" {
  value       = azurerm_log_analytics_workspace.law.id
  description = "Log Analytics workspace resource ID onboarded to Microsoft Sentinel."
}
