resource "azurerm_storage_account" "this" {
  name                     = var.name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = var.account_tier
  account_replication_type = var.account_replication_type

  public_network_access_enabled     = var.public_network_access_enabled
  min_tls_version                   = var.min_tls_version
  infrastructure_encryption_enabled = var.infrastructure_encryption_enabled

  identity {
    type = "SystemAssigned"
  }

  tags = var.tags

  lifecycle {
    ignore_changes = [customer_managed_key]
  }
}

resource "azurerm_key_vault_access_policy" "storage" {
  count = var.enable_cmk ? 1 : 0

  key_vault_id = var.key_vault_id
  tenant_id    = azurerm_storage_account.this.identity[0].tenant_id
  object_id    = azurerm_storage_account.this.identity[0].principal_id

  key_permissions = ["Get", "UnwrapKey", "WrapKey"]
}

resource "azurerm_storage_account_customer_managed_key" "this" {
  count = var.enable_cmk ? 1 : 0

  storage_account_id = azurerm_storage_account.this.id
  key_vault_id       = var.key_vault_id
  key_name           = var.key_vault_key_name
  key_version        = var.key_vault_key_id != null ? element(split("/", var.key_vault_key_id), length(split("/", var.key_vault_key_id)) - 1) : null

  depends_on = [azurerm_key_vault_access_policy.storage]
}