import http from 'k6/http';
import { check, sleep } from 'k6';

// 1. CẤU HÌNH CHIẾN DỊCH (Tạo hình ngọn núi)
export const options = {
  stages: [
    { duration: '30s', target: 50 },  // RAMP-UP: Tăng dần từ 0 lên 50 user trong 30 giây
    { duration: '1m',  target: 50 },  // HOLD: Giữ nguyên 50 user liên tục tấn công trong 1 phút
    { duration: '30s', target: 0 },   // RAMP-DOWN: Giảm dần về 0 user trong 30 giây
  ],
};

// 2. HÀNH ĐỘNG CỦA TỪNG USER (Virtual User - VU)
export default function () {
  // Bắn request vào trang chủ Backend (Môi trường PROD)
  const res = http.get('http://localhost:3002');

  // Kiểm tra xem server có trả về HTTP 200 (Thành công) không
  check(res, {
    'Trạng thái là 200 OK': (r) => r.status === 200,
    'Thời gian phản hồi < 500ms': (r) => r.timings.duration < 500, // Đảm bảo hiệu năng cao
  });

  // Mỗi user sau khi bấm F5 sẽ nghỉ 0.5 giây rồi bấm tiếp
  sleep(0.5); 
}