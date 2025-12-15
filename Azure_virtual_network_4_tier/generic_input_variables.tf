# Generic Input variables files
# Business Division variable
variable "business_division" {
  description = "The name of the business division for which the resource should be created."
  type        = string
  default     = "DevOps"
}

# Environment variable 
variable "environment" {
  description = "The environment for which resourece will be created ex. prod,qa,dev"
  default     = "dev"
}

# Azure Resource Group Name variable 
variable "resource_group_name" {
  description = "name of azure resource group"
  default     = "Chetan-RG"
}

# Azure resource group location 
variable "resource_group_location" {
  description = "azure resource group location"
  default     = "centralindia"
}
