<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Restaurant Profile</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        form { max-width: 420px; }
        label { display: block; margin-top: 14px; font-weight: bold; }
        input[type=text] { width: 100%; padding: 8px; box-sizing: border-box; }
        .checkbox { margin-top: 14px; }
        button { margin-top: 16px; padding: 10px 16px; }
    </style>
</head>
<body>
<h2>Bài 1 - Form HTML thuần đã sửa</h2>
<form action="${pageContext.request.contextPath}/restaurant/update-profile" method="post">
    <label for="name">Tên cửa hàng</label>
    <input type="text" id="name" name="name" value="${restaurantProfile.name}" />

    <label for="phone">Số điện thoại</label>
    <input type="text" id="phone" name="phone" value="${restaurantProfile.phone}" />

    <div class="checkbox">
        <input type="checkbox" id="active" name="active"
            <c:if test="${restaurantProfile.active}">checked="checked"</c:if> />
        <label for="active" style="display:inline; font-weight:normal;">Đang mở cửa</label>
    </div>

    <button type="submit">Lưu thông tin</button>
</form>
</body>
</html>
