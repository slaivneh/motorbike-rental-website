<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
        <title>Đăng ký | BikeRental</title>
        <link href="https://fonts.googleapis.com/css2?family=Lexend:wght@400;600;700;800&family=DM+Sans:wght@400;500;600&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    </head>
    <body>
        <div class="auth-wrapper">
            <div class="auth-card" style="max-width:520px">
                <div class="auth-logo">
                    <h1><i class="fa fa-motorcycle" style="color:var(--primary)"></i> BikeRental</h1>
                    <p>Tạo tài khoản mới</p>
                </div>

                <c:if test="${not empty error}">
                    <div class="alert alert-danger"><i class="fa fa-circle-exclamation"></i> ${error}</div>
                </c:if>

                <form method="post" action="${pageContext.request.contextPath}/register">
                    <div class="grid-2">
                        <div class="form-group">
                            <label class="form-label">Họ và tên <span style="color:var(--danger)">*</span></label>
                            <input type="text" name="fullName" class="form-control"
                                   placeholder="Nguyễn Văn A" required value="${param.fullName}">
                        </div>
                        <div class="form-group">
                            <label class="form-label">Số điện thoại</label>
                            <input type="tel" name="phone" class="form-control"
                                   placeholder="0912345678" value="${param.phone}">
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Email <span style="color:var(--danger)">*</span></label>
                        <input type="email" name="email" class="form-control"
                               placeholder="email@gmail.com" required value="${param.email}">
                    </div>
                    <div class="form-group">
                        <label class="form-label">Tên đăng nhập <span style="color:var(--danger)">*</span></label>
                        <input type="text" name="username" class="form-control"
                               placeholder="username" required value="${param.username}">
                    </div>
                    <div class="grid-2">
                        <div class="form-group">
                            <label class="form-label">Mật khẩu <span style="color:var(--danger)">*</span></label>
                            <input type="password" name="password" class="form-control"
                                   placeholder="Tối thiểu 6 ký tự" required minlength="6">
                        </div>
                        <div class="form-group">
                            <label class="form-label">Xác nhận mật khẩu <span style="color:var(--danger)">*</span></label>
                            <input type="password" name="confirmPassword" class="form-control"
                                   placeholder="Nhập lại mật khẩu" required minlength="6">
                        </div>
                    </div>
                    <button type="submit" class="btn btn-primary btn-full btn-lg">
                        <i class="fa fa-user-plus"></i> Tạo tài khoản
                    </button>
                </form>

                <div class="auth-footer">
                    Đã có tài khoản?
                    <a href="${pageContext.request.contextPath}/login"><strong>Đăng nhập</strong></a>
                </div>
            </div>
        </div>
        <script src="${pageContext.request.contextPath}/js/main.js"></script>
    </body>
</html>
