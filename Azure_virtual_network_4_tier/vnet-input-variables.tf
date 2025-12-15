# Virtual Network name, subnet name and other variables definition 

# Vnet name 
variable "vnet_name" {
  description = "virtual network name"
  type        = string
  default     = "default-vnet"
}

# virtual network address space 
variable "vnet_address_space" {
  description = "virtual network address space"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

# Web subnet name 
variable "web_subnet_name" {
  description = "web subnet name"
  type        = string
  default     = "websubnet"
}

# Web subnet address space 
variable "web_subnet_address" {
  description = "web subnet address space"
  type        = list(string)
  default     = ["10.0.1.0/24"]
}

# app subnet name 
variable "app_subnet_name" {
  description = "app subnet name"
  type        = string
  default     = "appsubnet"
}

#app subnet address space 
variable "app_subnet_address" {
  description = "app subnet address space"
  type        = list(string)
  default     = ["10.0.11.0/24"]
}

# db subnet name 
variable "db_subnet_name" {
  description = "db subnet name"
  type        = string
  default     = "dbsubnet"
}

# db subnet address space 
variable "db_subnet_address" {
  description = "db subnet address space"
  type        = list(string)
  default     = ["10.0.21.0/24"]
}

# bastion subnet name 
variable "bastion_subnet_name" {
  description = "bastion subnet name"
  type        = string
  default     = "bastionsubnet"
}

#bastion subnet address space 
variable "bastion_subnet_address" {
  description = "bastion subnet address space"
  type        = list(string)
  default     = ["10.0.100.0/24"]
}
