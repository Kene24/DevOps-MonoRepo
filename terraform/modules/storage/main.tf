# 1. Tạo Azure Database for MySQL Flexible Server
resource "azurerm_mysql_flexible_server" "mysql" {
  name                   = var.mysql_server_name
  resource_group_name    = var.resource_group_name
  location               = var.location
  administrator_login    = var.admin_username
  administrator_password = var.admin_password
  sku_name               = "B_Standard_B2s"
  version                = "8.0.21"
}

# 2. Mở Firewall cho phép cụm AKS (và các dịch vụ Azure) kết nối vào DB
resource "azurerm_mysql_flexible_server_firewall_rule" "allow_azure" {
  name                = "AllowAllAzureIPs"
  resource_group_name = var.resource_group_name
  server_name         = azurerm_mysql_flexible_server.mysql.name
  start_ip_address    = "0.0.0.0"
  end_ip_address      = "0.0.0.0"
}

# 3. Tự động tạo sẵn một Database rỗng tên là news_app_db
resource "azurerm_mysql_flexible_database" "db" {
  name                = "news_app_db"
  resource_group_name = var.resource_group_name
  server_name         = azurerm_mysql_flexible_server.mysql.name
  charset             = "utf8mb4"
  collation           = "utf8mb4_unicode_ci"
}

resource "azurerm_storage_account" "storage" {
  name                     = var.storage_account_name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS" 
}

resource "azurerm_storage_container" "container" {
  name                  = "uploads"
  # SỬA .st. THÀNH .storage. Ở DÒNG DƯỚI ĐÂY:
  storage_account_name  = azurerm_storage_account.storage.name
  container_access_type = "private"
}