variable "cluster_name" {
  description = "Tên của cụm Kubernetes (AKS)"
  type        = string
}

variable "resource_group_name" {
  description = "Tên của Resource Group chứa AKS"
  type        = string
}

variable "location" {
  description = "Vị trí (Region) triển khai"
  type        = string
}

variable "dns_prefix" {
  description = "DNS prefix cho AKS cluster"
  type        = string
}

variable "node_count" {
  description = "Số lượng worker node (máy ảo) trong cụm"
  type        = number
  default     = 1
}

variable "vm_size" {
  description = "Kích thước của máy ảo (Nên dùng Standard_B2s để tiết kiệm)"
  type        = string
  default     = "Standard_B2s"
}