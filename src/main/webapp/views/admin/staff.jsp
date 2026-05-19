<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="../common/header.jsp"><jsp:param name="title" value="Quản lý nhân viên"/></jsp:include>

<div class="layout-sidebar">
    <jsp:include page="../common/sidebar.jsp"/>

    <main class="main-content">
        <div class="page-header">
            <div>
                <h2>Quản lý nhân viên</h2>
                <p class="text-muted">Danh sách nhân viên trong hệ thống</p>
            </div>
            <button class="btn btn-primary" onclick="openModal('modalAddStaff')">
                <i class="fa fa-user-plus"></i> Thêm nhân viên
            </button>
        </div>

        <div class="card">
            <div class="table-wrap">
                <table>
                    <thead>
                    <tr>
                        <th>ID</th><th>Họ tên</th><th>Email</th><th>SĐT</th>
                        <%-- FIX LỖI 11: Đổi tiêu đề cột từ "Thao tác" thành rõ ràng hơn --%>
                        <th>Trạng thái</th><th>Ngày tạo</th><th>Thao tác</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="s" items="${staffList}">
                        <tr>
                            <td class="text-muted">${s.id}</td>
                            <td>
                                <strong>${s.fullName}</strong><br>
                                <span class="text-sm text-muted">@${s.username}</span>
                            </td>
                            <td>${s.email}</td>
                            <td>${s.phone}</td>
                            <td>
                                <span class="badge ${s.status=='active'?'badge-available':'badge-maintenance'}">
                                    ${s.status=='active'?'Hoạt động':'Đã khóa'}
                                </span>
                            </td>
                            <td class="text-sm text-muted">
                                <fmt:formatDate value="${s.createdAt}" pattern="dd/MM/yyyy"/>
                            </td>
                            <td>
                                <%-- FIX LỖI 11: Nút Khoá/Mở khoá rõ ràng, không phải "Xoá" --%>
                                <form method="post"
                                      action="${pageContext.request.contextPath}/admin/staff"
                                      style="display:inline">
                                    <input type="hidden" name="action" value="toggle">
                                    <input type="hidden" name="id" value="${s.id}">
                                    <c:choose>
                                        <c:when test="${s.status == 'active'}">
                                            <button type="submit" class="btn btn-warning btn-sm"
                                                    title="Khoá tài khoản nhân viên này"
                                                    onclick="return confirm('Khoá tài khoản ${s.fullName}?')">
                                                <i class="fa fa-lock"></i> Khoá
                                            </button>
                                        </c:when>
                                        <c:otherwise>
                                            <button type="submit" class="btn btn-success btn-sm"
                                                    title="Mở khoá tài khoản nhân viên này"
                                                    onclick="return confirm('Mở khoá tài khoản ${s.fullName}?')">
                                                <i class="fa fa-lock-open"></i> Mở khoá
                                            </button>
                                        </c:otherwise>
                                    </c:choose>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty staffList}">
                        <tr><td colspan="7" style="text-align:center;padding:2rem;color:var(--text-muted)">
                            Chưa có nhân viên nào
                        </td></tr>
                    </c:if>
                    </tbody>
                </table>
            </div>
        </div>

        <%-- Modal Thêm nhân viên --%>
        <div class="modal-overlay" id="modalAddStaff">
            <div class="modal-box">
                <div class="modal-header">
                    <h3><i class="fa fa-user-tie"></i> Thêm nhân viên mới</h3>
                    <button class="modal-close" onclick="closeModal('modalAddStaff')">✕</button>
                </div>

                <c:if test="${not empty error}">
                    <div class="alert alert-danger"><i class="fa fa-circle-exclamation"></i> ${error}</div>
                </c:if>
                <c:if test="${not empty param.added}">
                    <div class="alert alert-success"><i class="fa fa-check-circle"></i> Tạo tài khoản nhân viên thành công!</div>
                </c:if>

                <form method="post" action="${pageContext.request.contextPath}/admin/staff">
                    <input type="hidden" name="action" value="add">
                    <div class="form-group">
                        <label class="form-label">Họ và tên *</label>
                        <input type="text" name="fullName" class="form-control" required>
                    </div>
                    <div class="grid-2">
                        <div class="form-group">
                            <label class="form-label">Tên đăng nhập *</label>
                            <input type="text" name="username" class="form-control" required>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Mật khẩu *</label>
                            <input type="password" name="password" class="form-control" required minlength="6">
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Email *</label>
                        <input type="email" name="email" class="form-control" required>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Số điện thoại</label>
                        <input type="tel" name="phone" class="form-control">
                    </div>
                    <button type="submit" class="btn btn-primary btn-full">
                        <i class="fa fa-user-plus"></i> Tạo tài khoản nhân viên
                    </button>
                </form>
            </div>
        </div>

    </main>
</div>

<c:if test="${not empty error}">
    <script>
        // Tự động mở modal nếu có lỗi khi thêm nhân viên
        document.addEventListener('DOMContentLoaded', function() {
            openModal('modalAddStaff');
        });
    </script>
</c:if>

<jsp:include page="../common/footer.jsp"/>
