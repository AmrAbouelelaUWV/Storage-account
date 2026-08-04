output "name" {
  description = "Naam van de storage account"
  value       = azurerm_storage_account.this.name
}

output "id" {
  description = "Resource ID van de storage account"
  value       = azurerm_storage_account.this.id
}

output "primary_blob_endpoint" {
  description = "Primair blob endpoint van de storage account"
  value       = azurerm_storage_account.this.primary_blob_endpoint
}