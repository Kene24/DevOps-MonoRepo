variable "storage_account_name" {
  description = "Tên Storage Account (Phải duy nhất toàn cầu, viết liền không dấu)"
  type        = string
}

variable "resource_group_name" {
  description = "Tên Resource Group"
  type        = string
}

variable "location" {
  description = "Vị trí triển khai"
  type        = string
}

variable "mysql_server_name" {
  type = string
}

variable "admin_username" {
  type = string
}

variable "admin_password" {
  type = string
}