variable "name" {
  description = "Naam van de storage account (alleen kleine letters/cijfers, 3-24 tekens, wereldwijd uniek)"
  type        = string
}

variable "resource_group_name" {
  description = "Naam van de resource group waarin de storage account komt"
  type        = string
}

variable "location" {
  description = "Azure regio"
  type        = string
}

variable "account_tier" {
  description = "Performance tier van de storage account"
  type        = string
  default     = "Standard"
}

variable "account_replication_type" {
  description = "Replicatie type (LRS, GRS, ZRS, etc.)"
  type        = string
  default     = "LRS"
}

variable "public_network_access_enabled" {
  description = "Of de storage account publiek bereikbaar is. Zet dit later op false zodra de private endpoint werkt."
  type        = bool
  default     = true
}

variable "min_tls_version" {
  description = "Minimale TLS-versie"
  type        = string
  default     = "TLS1_2"
}

variable "infrastructure_encryption_enabled" {
  description = "Extra encryption-laag bovenop de standaard encryption"
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags voor de storage account"
  type        = map(string)
  default     = {}
}
variable "key_vault_key_id" {
  description = "ID van de Key Vault key voor customer-managed encryption. Leeg = geen CMK (standaard Microsoft-managed)."
  type        = string
  default     = null
}
variable "key_vault_id" {
  type    = string
  default = null
}

variable "key_vault_key_name" {
  type    = string
  default = null
}
variable "enable_cmk" {
  description = "Of customer-managed keys (CMK) ingeschakeld moet worden"
  type        = bool
  default     = false
}