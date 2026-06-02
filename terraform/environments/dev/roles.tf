# Cấp quyền AcrPull cho AKS để nó có thể lấy Image từ ACR
resource "azurerm_role_assignment" "aks_acr_pull" {
  principal_id                     = module.aks.kubelet_object_id
  role_definition_name             = "AcrPull"
  scope                            = module.acr.acr_id
  skip_service_principal_aad_check = true # Bỏ qua check AAD để tránh lỗi delay khi vừa tạo cluster xong
}