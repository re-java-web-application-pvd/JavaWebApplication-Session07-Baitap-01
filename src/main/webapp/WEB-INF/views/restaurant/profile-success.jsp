<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Profile Saved</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
    </style>
</head>
<body>
<h2>Kết quả cập nhật hồ sơ</h2>
<p>Tên cửa hàng: ${profile.name}</p>
<p>Số điện thoại: ${profile.phone}</p>
<p>Trạng thái: ${profile.active ? 'Đang mở cửa' : 'Đang đóng cửa'}</p>
</body>
</html>
