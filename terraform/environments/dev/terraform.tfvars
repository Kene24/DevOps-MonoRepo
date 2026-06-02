# Đây là nơi truyền giá trị thực tế cho môi trường DEV
location            = "southeastasia"
environment         = "dev"
resource_group_name = "nt548-devsecops-rg-dev"
acr_name            = "nt548devsecopsacrdevsecops"
aks_cluster_name    = "nt548-devsecops-aks-dev"
aks_node_count      = 1
aks_vm_size         = "Standard_D2s_v3"
mysql_server_name   = "nt548-mysql-dev-server-khiem" # Thêm tên riêng để không trùng
db_admin_user       = "mysqladmin"
db_admin_password   = "DevPassword123!"
aks_dns_prefix = "devsecopsaksdevkhiem"
storage_account_name = "nt548devsecopsstkhiem"