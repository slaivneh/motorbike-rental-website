<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Danh Sách Xe Cho Thuê</title>
</head>
<body>
    <h2>Danh Sách Xe Máy</h2>
    
    <div style="display: flex; gap: 20px; flex-wrap: wrap;">
        <c:forEach var="motorbike" items="${motorbikes}">
            <div style="border: 1px solid #ccc; padding: 10px; width: 250px; text-align: center;">
                
                <img src="${pageContext.request.contextPath}/uploads/${motorbike.image}" 
                     alt="${motorbike.name}" 
                     style="width: 100%; height: 180px; object-fit: cover; border-radius: 8px;">
                
                <h3>${motorbike.name}</h3>
                <p>Giá: ${motorbike.price} VNĐ/ngày</p>
                <button>Thuê Ngay</button>
                
            </div>
        </c:forEach>
    </div>

</body>
</html>