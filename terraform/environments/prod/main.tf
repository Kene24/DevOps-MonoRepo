# Tạo Resource Group cho Prod
resource "azurerm_resource_group" "prod_rg" {
  name     = var.resource_group_name
  location = var.location
}

# Gọi Module AKS
module "aks" {
  source              = "../../modules/aks"
  cluster_name        = var.aks_cluster_name
  location            = azurerm_resource_group.prod_rg.location
  resource_group_name = azurerm_resource_group.prod_rg.name
  node_count          = var.aks_node_count
  vm_size             = var.aks_vm_size
  dns_prefix          = var.aks_dns_prefix 

  # environment         = var.environment
  
  # Depends on đảm bảo RG tạo xong mới tạo AKS
  depends_on =[azurerm_resource_group.prod_rg] 
}

module "storage" {
  source              = "../../modules/storage"
  resource_group_name = azurerm_resource_group.prod_rg.name 
  location            = azurerm_resource_group.prod_rg.location
  storage_account_name = var.storage_account_name
  
  mysql_server_name   = var.mysql_server_name
  admin_username      = var.db_admin_user
  admin_password      = var.db_admin_password

  depends_on = [azurerm_resource_group.prod_rg]
}