<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Thêm Xe Máy Mới</title>
</head>
<body>
    <h2>Thêm Xe Máy Mới</h2>
    
    <form action="${pageContext.request.contextPath}/admin/add-motorbike" method="POST" enctype="multipart/form-data">
        
        <div style="margin-bottom: 15px;">
            <label>Tên xe:</label><br>
            <input type="text" name="name" required style="width: 300px; padding: 5px;">
        </div>

        <div style="margin-bottom: 15px;">
            <label>Giá thuê (VNĐ/ngày):</label><br>
            <input type="number" name="price" required style="width: 300px; padding: 5px;">
        </div>

        <div style="margin-bottom: 15px;">
            <label>Hình ảnh xe:</label><br>
            <input type="file" name="imageFile" accept="image/*" required>
        </div>

        <button type="submit" style="padding: 10px 20px; background-color: #FF5500; color: white; border: none; cursor: pointer;">
            Lưu Thông Tin Xe
        </button>
    </form>
</body>
</html>