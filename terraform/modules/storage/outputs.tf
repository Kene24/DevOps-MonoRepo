output "storage_account_name" {
  value = azurerm_storage_account.storage.name
}

output "primary_access_key" {
  value     = azurerm_storage_account.storage.primary_access_key
  sensitive = true # Đánh dấu nhạy cảm vì đây là mật khẩu truy cập storage
}

output "storage_account_id" {
  value = azurerm_storage_account.storage.id
}