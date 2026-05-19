<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="header.jsp"><jsp:param name="title" value="Hồ sơ cá nhân"/></jsp:include>
<%
    model.User u = (model.User) session.getAttribute("loggedUser");
    String role  = u.getRole(); // user | staff | admin
    String formAction = "/user/profile";
    if ("admin".equals(role)) formAction = "/admin/profile";
    else if ("staff".equals(role)) formAction = "/staff/profile";
%>

<div class="layout-sidebar">
    <jsp:include page="sidebar.jsp"/>
    <main class="main-content">
        <div style="max-width:760px">
            <div class="page-header"><h2>👤 Hồ sơ cá nhân</h2></div>

            <c:if test="${not empty error}">
                <div class="alert alert-danger"><i class="fa fa-circle-exclamation"></i> ${error}</div>
            </c:if>
            <c:if test="${not empty success}">
                <div class="alert alert-success"><i class="fa fa-circle-check"></i> ${success}</div>
            </c:if>

            <!-- Thông tin cá nhân -->
            <div class="card mb-3">
                <div class="card-header">Thông tin cá nhân</div>
                <div class="card-body">
                    <form method="post" action="${pageContext.request.contextPath}<%= formAction %>">
                        <input type="hidden" name="action" value="updateProfile">
                        <div class="grid-2">
                            <div class="form-group">
                                <label class="form-label">Họ và tên</label>
                                <input type="text" name="fullName" class="form-control"
                                       value="<%= u.getFullName() %>" required>
                            </div>
                            <div class="form-group">
                                <label class="form-label">Tên đăng nhập</label>
                                <input type="text" class="form-control"
                                       value="<%= u.getUsername() %>" disabled
                                       style="background:#f3f4f6;color:#9ca3af">
                            </div>
                            <div class="form-group">
                                <label class="form-label">Email</label>
                                <input type="email" name="email" class="form-control"
                                       value="<%= u.getEmail() %>" required>
                            </div>
                            <div class="form-group">
                                <label class="form-label">Số điện thoại</label>
                                <input type="tel" name="phone" class="form-control"
                                       value="<%= u.getPhone() != null ? u.getPhone() : "" %>">
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Địa chỉ</label>
                            <textarea name="address" class="form-control"
                                      rows="2"><%= u.getAddress() != null ? u.getAddress() : "" %></textarea>
                        </div>
                        <button type="submit" class="btn btn-primary">
                            <i class="fa fa-save"></i> Lưu thay đổi
                        </button>
                    </form>
                </div>
            </div>

            <!-- Đổi mật khẩu -->
            <div class="card">
                <div class="card-header">🔒 Đổi mật khẩu</div>
                <div class="card-body">
                    <form method="post" action="${pageContext.request.contextPath}<%= formAction %>">
                        <input type="hidden" name="action" value="changePassword">
                        <div class="form-group">
                            <label class="form-label">Mật khẩu hiện tại</label>
                            <input type="password" name="oldPassword" class="form-control" required>
                        </div>
                        <div class="grid-2">
                            <div class="form-group">
                                <label class="form-label">Mật khẩu mới</label>
                                <input type="password" name="newPassword" class="form-control"
                                       required minlength="6">
                            </div>
                            <div class="form-group">
                                <label class="form-label">Xác nhận mật khẩu mới</label>
                                <input type="password" name="confirmNew" class="form-control"
                                       required minlength="6">
                            </div>
                        </div>
                        <button type="submit" class="btn btn-warning">
                            <i class="fa fa-lock"></i> Đổi mật khẩu
                        </button>
                    </form>
                </div>
            </div>

        </div>
    </main>
</div>
<jsp:include page="footer.jsp"/>