# Lab 9 – Clima

Clima tìm thời tiết theo thành phố hoặc vị trí thiết bị trên Android và Web. Màn hình ghi nguồn dữ liệu sau mỗi lần tải.

## Chạy thử

```powershell
flutter run -d chrome
flutter run -d emulator-5554
```

Khi chưa có khóa OpenWeatherMap, app lấy dữ liệu từ [Open-Meteo](https://open-meteo.com/en/docs). Trên Web, cấp quyền vị trí khi được trình duyệt hỏi. Web geolocation cần trang phục vụ qua HTTPS hoặc localhost.

## Dùng OpenWeatherMap

Lấy khóa trong [tài khoản OpenWeatherMap](https://home.openweathermap.org/api_keys) và chạy với cấu hình riêng.

```powershell
flutter run -d chrome --dart-define=OPENWEATHERMAP_API_KEY=YOUR_KEY
```

Trong Android Studio, thêm `--dart-define=OPENWEATHERMAP_API_KEY=YOUR_KEY` vào **Additional run args** của cấu hình Flutter. Dùng khóa dành cho bài lab và giữ khóa ngoài kho mã nguồn. Giá trị truyền bằng `--dart-define` nằm trong bản client đã biên dịch, nên bản Web công khai cần gọi API qua máy chủ giữ khóa.

Trong chế độ OpenWeatherMap, nhiệt độ thấp nhất và cao nhất là giá trị quan sát tại thời điểm hiện tại. Trong chế độ Open-Meteo, hai số này là dự báo thấp nhất và cao nhất trong ngày địa phương.
