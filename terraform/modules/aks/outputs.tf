output "cluster_name" {
  description = "Tên cụm AKS đã được tạo"
  value       = azurerm_kubernetes_cluster.aks.name
}

output "kube_config_raw" {
  description = "Nội dung file kubeconfig để kết nối với cụm AKS"
  value       = azurerm_kubernetes_cluster.aks.kube_config_raw
  sensitive   = true # Đánh dấu là dữ liệu nhạy cảm để Terraform không in thẳng ra màn hình log
}

output "kubelet_object_id" {
  description = "ID của Kubelet Identity để cấp quyền kéo Image từ ACR"
  value       = azurerm_kubernetes_cluster.aks.kubelet_identity[0].object_id
}