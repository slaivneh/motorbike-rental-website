<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="../common/header.jsp"><jsp:param name="title" value="Quản lý khách hàng"/></jsp:include>

<div class="layout-sidebar">
    <jsp:include page="../common/sidebar.jsp"/>

    <main class="main-content">
        <div class="page-header">
            <div>
                <%-- FIX LỖI 14: Tiêu đề rõ ràng là "Khách hàng", không phải "Tất cả tài khoản" --%>
                <h2>Quản lý khách hàng</h2>
                <div class="breadcrumb">Danh sách tài khoản khách hàng</div>
            </div>
        </div>

        <form method="get" action="${pageContext.request.contextPath}/admin/users" class="search-bar">
            <input type="text" name="keyword" class="form-control"
                   placeholder="Tìm tên, email, SĐT..."
                   value="${keyword}">

            <%-- FIX LỖI 12: Ẩn bộ lọc role vì trang này chỉ hiển thị khách hàng --%>
            <input type="hidden" name="role" value="user">

            <select name="status" class="form-control" style="max-width:160px">
                <option value="">Tất cả trạng thái</option>
                <option value="active"   ${status=='active'   ?'selected':''}>Hoạt động</option>
                <option value="inactive" ${status=='inactive' ?'selected':''}>Đã khoá</option>
            </select>
            <button type="submit" class="btn btn-primary"><i class="fa fa-filter"></i> Lọc</button>
            <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-secondary">Xóa lọc</a>
        </form>

        <div class="card">
            <div class="table-wrap">
                <table>
                    <thead>
                    <tr>
                        <%-- FIX LỖI 15: Hiển thị STT thay vì ID để tránh "lỗng số" --%>
                        <th>STT</th>
                        <th>Họ tên</th>
                        <th>Email</th>
                        <th>SĐT</th>
                        <th>Trạng thái</th>
                        <th>Ngày tạo</th>
                        <th>Thao tác</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="u" items="${users}" varStatus="loop">
                        <tr>
                            <%-- FIX LỖI 15: Dùng varStatus.count để hiển thị STT liên tục --%>
                            <td class="text-muted">${loop.count}</td>
                            <td>
                                <strong>${u.fullName}</strong><br>
                                <span class="text-sm text-muted">@${u.username}</span>
                            </td>
                            <td>${u.email}</td>
                            <td>${u.phone}</td>
                            <td>
                                <span class="badge ${u.status=='active'?'badge-available':'badge-maintenance'}">
                                    ${u.status=='active'?'Hoạt động':'Đã khoá'}
                                </span>
                            </td>
                            <td class="text-sm text-muted">
                                <fmt:formatDate value="${u.createdAt}" pattern="dd/MM/yyyy"/>
                            </td>
                            <td>
                                <div style="display:flex;gap:.35rem">
                                    <%-- Nút Khoá / Mở khoá --%>
                                    <form method="post"
                                          action="${pageContext.request.contextPath}/admin/users"
                                          style="display:inline">
                                        <input type="hidden" name="action" value="toggle">
                                        <input type="hidden" name="id" value="${u.id}">
                                        <input type="hidden" name="role" value="user">
                                        <input type="hidden" name="keyword" value="${keyword}">
                                        <input type="hidden" name="status" value="${status}">
                                        <c:choose>
                                            <c:when test="${u.status == 'active'}">
                                                <button type="submit" class="btn btn-warning btn-sm"
                                                        onclick="return confirm('Khoá tài khoản ${u.fullName}?')"
                                                        title="Khoá tài khoản">
                                                    <i class="fa fa-lock"></i>
                                                </button>
                                            </c:when>
                                            <c:otherwise>
                                                <button type="submit" class="btn btn-success btn-sm"
                                                        onclick="return confirm('Mở khoá tài khoản ${u.fullName}?')"
                                                        title="Mở khoá tài khoản">
                                                    <i class="fa fa-lock-open"></i>
                                                </button>
                                            </c:otherwise>
                                        </c:choose>
                                    </form>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty users}">
                        <tr><td colspan="7" style="text-align:center;padding:2rem;color:var(--text-muted)">
                            Không tìm thấy khách hàng nào
                        </td></tr>
                    </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </main>
</div>

<jsp:include page="../common/footer.jsp"/>
