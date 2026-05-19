<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
    <title>Đăng nhập | BikeRental</title>
    <link href="https://fonts.googleapis.com/css2?family=Lexend:wght@400;600;700;800&family=DM+Sans:wght@400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="auth-wrapper">
    <div class="auth-card">
        <div class="auth-logo">
            <h1><i class="fa fa-motorcycle" style="color:var(--primary)"></i> BikeRental</h1>
            <p>Đăng nhập vào tài khoản của bạn</p>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger" data-auto-dismiss>
                <i class="fa fa-circle-exclamation"></i> ${error}
            </div>
        </c:if>
        <c:if test="${not empty success}">
            <div class="alert alert-success" data-auto-dismiss>
                <i class="fa fa-circle-check"></i> ${success}
            </div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/login">
            <div class="form-group">
                <label class="form-label">Tên đăng nhập</label>
                <input type="text" name="username" class="form-control"
                       placeholder="Nhập tên đăng nhập" required autofocus>
            </div>
            <div class="form-group">
                <label class="form-label">Mật khẩu</label>
                <input type="password" name="password" class="form-control"
                       placeholder="Nhập mật khẩu" required>
            </div>
            <button type="submit" class="btn btn-primary btn-full btn-lg" style="margin-top:.5rem">
                <i class="fa fa-right-to-bracket"></i> Đăng nhập
            </button>
        </form>

        <div class="auth-footer">
            Chưa có tài khoản?
            <a href="${pageContext.request.contextPath}/register"><strong>Đăng ký ngay</strong></a>
        </div>

        <!-- Demo accounts info -->
        <div style="margin-top:1.5rem;padding:1rem;background:var(--surface);border-radius:10px;font-size:.8rem;color:var(--text-muted)">
            <strong>Tài khoản demo:</strong><br>
            Admin: <code>admin / admin123</code><br>
            Staff: <code>staff1 / staff123</code><br>
            User: <code>user1 / user123</code>
        </div>
    </div>
</div>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
