<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="../common/header.jsp"><jsp:param name="title" value="Quản lý đặt xe"/></jsp:include>

<div class="layout-sidebar">
    <jsp:include page="../common/sidebar.jsp"/>

    <main class="main-content">
        <div class="page-header">
            <div>
                <h2>Quản lý đặt xe</h2>
                <div class="breadcrumb">Tất cả đơn đặt xe</div>
            </div>
        </div>

        <form method="get" action="${pageContext.request.contextPath}/admin/bookings" class="search-bar">
            <input type="text" name="keyword" class="form-control"
                   placeholder="Tìm tên khách, SĐT, biển số..." value="${keyword}">
            <select name="status" class="form-control" style="max-width:180px">
                <option value="">Tất cả trạng thái</option>
                <option value="pending"   ${status=='pending'   ?'selected':''}>Chờ xác nhận</option>
                <option value="confirmed" ${status=='confirmed' ?'selected':''}>Đã xác nhận</option>
                <option value="ongoing"   ${status=='ongoing'   ?'selected':''}>Đang thuê</option>
                <option value="completed" ${status=='completed' ?'selected':''}>Hoàn thành</option>
                <option value="cancelled" ${status=='cancelled' ?'selected':''}>Đã hủy</option>
            </select>
            <button type="submit" class="btn btn-primary"><i class="fa fa-filter"></i> Lọc</button>
            <a href="${pageContext.request.contextPath}/admin/bookings" class="btn btn-secondary">Xóa lọc</a>
        </form>

        <div class="card">
            <div class="table-wrap">
                <table>
                    <thead>
                    <tr>
                        <th>#</th><th>Khách hàng</th><th>Xe</th>
                        <th>Ngày thuê</th><th>Ngày trả</th>
                        <th>Tổng tiền</th><th>Trạng thái</th><th>Thao tác</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="b" items="${bookings}">
                        <tr>
                            <td class="text-muted">#${b.id}</td>
                            <td>
                                <strong>${b.userFullName}</strong><br>
                                <span class="text-sm text-muted">${b.userPhone}</span>
                            </td>
                            <td>
                                ${b.motorbikeName}<br>
                                <span class="text-sm text-muted" style="font-family:monospace">${b.motorbikeLicense}</span>
                            </td>
                            <td><fmt:formatDate value="${b.startDate}" pattern="dd/MM/yyyy"/></td>
                            <td><fmt:formatDate value="${b.endDate}"   pattern="dd/MM/yyyy"/></td>
                            <td style="font-weight:700;color:var(--primary)">
                                <fmt:formatNumber value="${b.totalPrice}" type="number" groupingUsed="true"/>₫
                            </td>
                            <td><span class="badge ${b.statusBadgeClass}">${b.statusLabel}</span></td>
                            <td>
                                <div style="display:flex;gap:.35rem;flex-wrap:wrap">

                                    
                                    <c:if test="${b.status == 'pending'}">
                                        <form method="post"
                                              action="${pageContext.request.contextPath}/admin/bookings"
                                              style="display:inline" id="cf-b-${b.id}">
                                            <input type="hidden" name="action" value="confirm">
                                            <input type="hidden" name="bookingId" value="${b.id}">
                                            <button type="button" class="btn btn-success btn-sm"
                                                    onclick="confirmAction('Xác nhận đơn #${b.id}?','cf-b-${b.id}')">
                                                <i class="fa fa-check"></i> Xác nhận
                                            </button>
                                        </form>
                                    </c:if>

                                    <%-- Nút Hủy cho pending và confirmed --%>
                                    <c:if test="${b.status == 'pending' || b.status == 'confirmed'}">
                                        <form method="post"
                                              action="${pageContext.request.contextPath}/admin/bookings"
                                              style="display:inline" id="cancel-b-${b.id}">
                                            <input type="hidden" name="action" value="cancel">
                                            <input type="hidden" name="bookingId" value="${b.id}">
                                            <button type="button" class="btn btn-danger btn-sm"
                                                    onclick="confirmAction('Hủy đơn #${b.id}?','cancel-b-${b.id}')">
                                                <i class="fa fa-ban"></i> Hủy
                                            </button>
                                        </form>
                                    </c:if>

                                    <c:if test="${b.status != 'pending' && b.status != 'confirmed'}">
                                        <span class="text-muted text-sm">---</span>
                                    </c:if>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty bookings}">
                        <tr><td colspan="8" style="text-align:center;padding:2rem;color:var(--text-muted)">
                            Không có đơn nào
                        </td></tr>
                    </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </main>
</div>

<jsp:include page="../common/footer.jsp"/>
