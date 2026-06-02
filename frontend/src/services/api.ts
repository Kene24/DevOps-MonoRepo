import axios from 'axios';

const api = axios.create({
  //dùng đường dẫn tương đối để Nginx Reverse Proxy làm việc
  baseURL: '/api/', 
});

api.interceptors.request.use(
  (config) => {
    const token = localStorage.getItem('token');
    if (token) {
      config.headers.Authorization = `Bearer ${token}`;
    }
    return config;
  },
  (error) => Promise.reject(error)
);

export default api;
