variable "acr_name" {
  description = "Tên của Azure Container Registry (Viết liền, không dấu, duy nhất)"
  type        = string
}

variable "resource_group_name" {
  description = "Tên của Resource Group chứa ACR"
  type        = string
}

variable "location" {
  description = "Region triển khai hạ tầng"
  type        = string
}