# 1. Tạo Resource Group
resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

# 2. Gọi Module ACR
module "acr" {
  source              = "../../modules/acr"
  acr_name            = var.acr_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
}

# 3. Gọi Module AKS
module "aks" {
  source              = "../../modules/aks"
  cluster_name        = var.aks_cluster_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  dns_prefix          = var.aks_dns_prefix 
  node_count          = var.aks_node_count
  vm_size             = var.aks_vm_size
  # Nếu module AKS của bạn có biến environment thì thêm vào, nếu không thì bỏ dòng dưới
  # environment       = var.environment 
}

# 4. Gọi Module Storage (MySQL)
module "storage" {
  source              = "../../modules/storage"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  storage_account_name = var.storage_account_name
  mysql_server_name   = var.mysql_server_name
  admin_username      = var.db_admin_user
  admin_password      = var.db_admin_password

  # Rất quan trọng: Chỉ tạo DB sau khi đã có Resource Group
  depends_on = [azurerm_resource_group.rg] 
}