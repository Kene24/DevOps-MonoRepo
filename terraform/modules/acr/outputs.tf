output "acr_id" {
  description = "ID của Container Registry (Dùng để cấp quyền cho AKS)"
  value       = azurerm_container_registry.acr.id
}

output "login_server" {
  description = "URL server đăng nhập của ACR"
  value       = azurerm_container_registry.acr.login_server
}