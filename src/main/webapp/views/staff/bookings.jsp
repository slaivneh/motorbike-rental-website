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
                <div class="breadcrumb">Xác nhận và bàn giao xe</div>
            </div>
        </div>

        <!-- Filter -->
        <form method="get" action="${pageContext.request.contextPath}/staff/bookings" class="search-bar">
            <input type="text" name="keyword" class="form-control"
                   placeholder="Tìm tên khách, SĐT, biển số..." value="${keyword}">
            <select name="status" class="form-control" style="max-width:180px">
                <option value="">Tất cả trạng thái</option>
                <option value="pending"   ${status=='pending'?'selected':''}>Chờ xác nhận</option>
                <option value="confirmed" ${status=='confirmed'?'selected':''}>Đã xác nhận</option>
                <option value="ongoing"   ${status=='ongoing'?'selected':''}>Đang thuê</option>
                <option value="completed" ${status=='completed'?'selected':''}>Hoàn thành</option>
                <option value="cancelled" ${status=='cancelled'?'selected':''}>Đã hủy</option>
            </select>
            <button type="submit" class="btn btn-primary"><i class="fa fa-filter"></i> Lọc</button>
            <a href="${pageContext.request.contextPath}/staff/bookings" class="btn btn-secondary">Xóa lọc</a>
        </form>

        <div class="card">
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Khách hàng</th>
                            <th>Xe</th>
                            <th>Ngày nhận</th>
                            <th>Ngày trả</th>
                            <th>Số ngày</th>
                            <th>Tổng tiền</th>
                            <th>Ghi chú</th>
                            <th>Trạng thái</th>
                            <th>Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="b" items="${bookings}">
                        <tr>
                            <td style="font-family:monospace;color:var(--text-muted)">#${b.id}</td>
                            <td>
                                <strong>${b.userFullName}</strong><br>
                                <span class="text-sm text-muted">
                                    <i class="fa fa-phone"></i> ${b.userPhone}
                                </span>
                            </td>
                            <td>
                                <strong>${b.motorbikeName}</strong><br>
                                <span class="text-sm text-muted" style="font-family:monospace">${b.motorbikeLicense}</span>
                            </td>
                            <td>
                                <fmt:formatDate value="${b.startDate}" pattern="dd/MM/yyyy"/>
                            </td>
                            <td>
                                <fmt:formatDate value="${b.endDate}" pattern="dd/MM/yyyy"/>
                            </td>
                            <td class="text-center">${b.rentalDays}</td>
                            <td style="font-weight:700;color:var(--primary)">
                                <fmt:formatNumber value="${b.totalPrice}" type="number" groupingUsed="true"/>₫
                            </td>
                            <td>
                                <c:if test="${not empty b.notes}">
                                    <span class="text-sm text-muted" title="${b.notes}">
                                        <i class="fa fa-comment"></i>
                                        ${b.notes.length() > 20 ? b.notes.substring(0,20).concat('...') : b.notes}
                                    </span>
                                </c:if>
                            </td>
                            <td>
                                <span class="badge ${b.statusBadgeClass}">${b.statusLabel}</span>
                            </td>
                            <td>
                                <div style="display:flex;gap:.35rem;flex-wrap:wrap">
                                    <!-- Confirm pending -->
                                    <c:if test="${b.status == 'pending'}">
                                        <form method="post" action="${pageContext.request.contextPath}/staff/bookings"
                                              style="display:inline" id="cf-${b.id}">
                                            <input type="hidden" name="action"    value="confirm">
                                            <input type="hidden" name="bookingId" value="${b.id}">
                                            <button type="button" class="btn btn-success btn-sm"
                                                    onclick="confirmAction('Xác nhận đơn #${b.id}?','cf-${b.id}')">
                                                <i class="fa fa-check"></i> Xác nhận
                                            </button>
                                        </form>
                                    </c:if>

                                    <!-- Start rental (confirmed → ongoing) -->
                                    <c:if test="${b.status == 'confirmed'}">
                                        <form method="post" action="${pageContext.request.contextPath}/staff/bookings"
                                              style="display:inline" id="st-${b.id}">
                                            <input type="hidden" name="action"    value="start">
                                            <input type="hidden" name="bookingId" value="${b.id}">
                                            <button type="button" class="btn btn-primary btn-sm"
                                                    onclick="confirmAction('Bàn giao xe cho đơn #${b.id}?','st-${b.id}')">
                                                <i class="fa fa-motorcycle"></i> Bàn giao
                                            </button>
                                        </form>
                                    </c:if>

                                    <!-- Return (ongoing) -->
                                    <c:if test="${b.status == 'ongoing'}">
                                        <a href="${pageContext.request.contextPath}/staff/return?bookingId=${b.id}"
                                           class="btn btn-warning btn-sm">
                                            <i class="fa fa-rotate-left"></i> Nhận trả
                                        </a>
                                    </c:if>

                                    <!-- Nothing for completed/cancelled -->
                                    <c:if test="${b.status == 'completed' || b.status == 'cancelled'}">
                                        <span class="text-muted text-sm">—</span>
                                    </c:if>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty bookings}">
                        <tr>
                            <td colspan="10">
                                <div class="empty-state">
                                    <i class="fa fa-calendar-xmark"></i>
                                    <p>Không có đơn đặt xe nào</p>
                                </div>
                            </td>
                        </tr>
                    </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </main>
</div>

<jsp:include page="../common/footer.jsp"/>
