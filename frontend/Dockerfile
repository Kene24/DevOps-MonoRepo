# BƯỚC 1: BUILD MÃ NGUỒN (Môi trường Node.js)
FROM node:20-alpine AS builder

WORKDIR /app

# Chỉ copy package.json trước để tận dụng cache của Docker
COPY package*.json ./
RUN npm ci --legacy-peer-deps

# NHẬN BIẾN MÔI TRƯỜNG TỪ GITHUB ACTIONS
# Khai báo ARG để mở cổng nhận dữ liệu lúc đang build
ARG VITE_API_URL
# Chuyển ARG thành ENV để thằng Vite có thể đọc và đóng băng vào file tĩnh
ENV VITE_API_URL=$VITE_API_URL

# Copy toàn bộ source code vào
COPY . .

# Lệnh này sẽ nén mã nguồn React thành các file tĩnh thả vào thư mục /app/dist
RUN npm run build

# ==========================================
# BƯỚC 2: CHẠY ỨNG DỤNG (Môi trường Nginx)
# ==========================================
FROM nginx:alpine

# VÁ LỖ HỔNG BẢO MẬT (TRIVY FIX)
# Cập nhật toàn bộ các thư viện lỗi thời bên trong Alpine (bao gồm nghttp2-libs) lên bản vá an toàn nhất
RUN apk update && apk upgrade --no-cache

# Xóa trang web mặc định của Nginx
RUN rm -rf /usr/share/nginx/html/*

# Copy toàn bộ thành phẩm (thư mục dist) từ Bước 1 sang thư mục phục vụ của Nginx
COPY --from=builder /app/dist /usr/share/nginx/html

# Ghi đè cấu hình Nginx mặc định để sửa lỗi 404 khi f5 trang mạng (React Router)
RUN echo 'server { \
    listen 80; \
    location / { \
        root /usr/share/nginx/html; \
        index index.html index.htm; \
        try_files $uri $uri/ /index.html; \
    } \
    \
    # Mọi request bắt đầu bằng /api/ sẽ được ném sang Backend \
    location /api/ { \
        proxy_pass http://devsecops-backend-svc:80/; \
        proxy_http_version 1.1; \
        proxy_set_header Upgrade $http_upgrade; \
        proxy_set_header Connection "upgrade"; \
        proxy_set_header Host $host; \
        proxy_set_header X-Real-IP $remote_addr; \
    } \
}' > /etc/nginx/conf.d/default.conf

# Nginx chạy mặc định ở cổng 80
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]