#!/bin/bash

# 1. Đặt tên Resource Group bạn muốn xóa
RESOURCE_GROUP="MC_nt548-devsecops-rg-tf_nt548-devsecops-aks-cluster-tf_japaneast"

echo "Bắt đầu dọn dẹp tài nguyên để tránh mất tiền..."

# 2. Lệnh xóa Resource Group không cần xác nhận (--yes) và chạy ngầm (--no-wait)
az group delete --name $RESOURCE_GROUP --yes --no-wait

echo "Đã gửi lệnh xóa! Azure sẽ dọn dẹp ngầm ở background."