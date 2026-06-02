variable "location" {
  description = "Vị trí triển khai tài nguyên Azure (VD: japaneast)"
  type        = string
  default     = "japaneast"
}

variable "environment" {
  description = "Tên môi trường (VD: dev, prod)"
  type        = string
  default     = "dev"
}

variable "resource_group_name" {
  description = "Tên Resource Group chứa các tài nguyên"
  type        = string
  default     = "nt548-devsecops-rg-dev"
}

variable "acr_name" {
  description = "Tên của Azure Container Registry"
  type        = string
  default     = "nt548devsecopsacrdevsecops"
}

variable "aks_cluster_name" {
  description = "Tên của cụm Kubernetes (AKS)"
  type        = string
  default     = "nt548-devsecops-aks-dev"
}

variable "aks_node_count" {
  description = "Số lượng máy ảo (Node) trong cụm AKS"
  type        = number
  default     = 1
}

variable "aks_vm_size" {
  description = "Loại máy ảo dùng cho AKS"
  type        = string
  default     = "Standard_DS2_v2"
}

variable "aks_dns_prefix" {
  description = "DNS prefix cho cụm AKS"
  type        = string
}

variable "storage_account_name" {
  description = "Tên duy nhất cho Azure Storage Account (lưu ảnh/blob)"
  type        = string
}

variable "mysql_server_name" { type = string }
variable "db_admin_user"     { type = string }
variable "db_admin_password" { type = string }