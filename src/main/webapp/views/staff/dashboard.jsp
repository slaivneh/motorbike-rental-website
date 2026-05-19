<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="../common/header.jsp"><jsp:param name="title" value="Staff Dashboard"/></jsp:include>

<div class="layout-sidebar">
    <jsp:include page="../common/sidebar.jsp"/>
    <main class="main-content">
        <div class="page-header">
            <div>
                <h2>Dashboard Nhân viên</h2>
                <div class="breadcrumb">Chào mừng, <strong>${sessionScope.loggedUser.fullName}</strong></div>
            </div>
        </div>

        <div class="stats-grid">
            <div class="stat-card" style="--accent-color:var(--warning);--icon-bg:rgba(245,158,11,.1)">
                <div class="stat-icon"><i class="fa fa-clock"></i></div>
                <div class="stat-value">${pendingCount}</div>
                <div class="stat-label">Chờ xác nhận</div>
            </div>
            <div class="stat-card" style="--accent-color:var(--info);--icon-bg:rgba(59,130,246,.1)">
                <div class="stat-icon"><i class="fa fa-key"></i></div>
                <div class="stat-value">${ongoingCount}</div>
                <div class="stat-label">Đang thuê</div>
            </div>
            <div class="stat-card" style="--accent-color:#8B5CF6;--icon-bg:rgba(139,92,246,.1)">
                <div class="stat-icon"><i class="fa fa-calendar-check"></i></div>
                <div class="stat-value">${confirmedCount}</div>
                <div class="stat-label">Đã xác nhận</div>
            </div>
            <div class="stat-card" style="--accent-color:var(--success);--icon-bg:rgba(16,185,129,.1)">
                <div class="stat-icon"><i class="fa fa-motorcycle"></i></div>
                <div class="stat-value">${availableCount}</div>
                <div class="stat-label">Xe sẵn sàng</div>
            </div>
        </div>

        <div style="display:grid;grid-template-columns:1fr 1fr;gap:1.5rem" class="dash-grid">
            <!-- Pending Bookings -->
            <div class="card">
                <div class="card-header">
                    <span><i class="fa fa-clock"></i> Chờ xác nhận</span>
                    <a href="${pageContext.request.contextPath}/staff/bookings?status=pending" class="btn btn-secondary btn-sm">Xem tất cả</a>
                </div>
                <div class="table-wrap">
                    <table>
                        <thead><tr><th>#</th><th>Khách</th><th>Xe</th><th>Ngày nhận</th></tr></thead>
                        <tbody>
                        <c:forEach var="b" items="${recentBookings}" end="4">
                            <tr>
                                <td class="text-muted">#${b.id}</td>
                                <td>${b.userFullName}</td>
                                <td class="text-sm">${b.motorbikeName}</td>
                                <td class="text-sm"><fmt:formatDate value="${b.startDate}" pattern="dd/MM"/></td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty recentBookings}">
                            <tr><td colspan="4" style="text-align:center;color:var(--text-muted);padding:1rem">
                                Không có đơn chờ
                            </td></tr>
                        </c:if>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Ongoing -->
            <div class="card">
                <div class="card-header">
                    <span><i class="fa fa-key"></i> Đang thuê</span>
                    <a href="${pageContext.request.contextPath}/staff/return" class="btn btn-primary btn-sm">Xử lý trả xe</a>
                </div>
                <div class="table-wrap">
                    <table>
                        <thead><tr><th>#</th><th>Xe</th><th>Khách</th><th>Trả ngày</th></tr></thead>
                        <tbody>
                        <c:forEach var="b" items="${ongoingBookings}" end="4">
                            <tr>
                                <td class="text-muted">#${b.id}</td>
                                <td class="text-sm">${b.motorbikeName}</td>
                                <td>${b.userFullName}</td>
                                <td class="text-sm"><fmt:formatDate value="${b.endDate}" pattern="dd/MM"/></td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty ongoingBookings}">
                            <tr><td colspan="4" style="text-align:center;color:var(--text-muted);padding:1rem">
                                Không có xe đang thuê
                            </td></tr>
                        </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Quick Actions -->
        <div class="card mt-3">
            <div class="card-header">Thao tác nhanh</div>
            <div class="card-body" style="display:flex;gap:1rem;flex-wrap:wrap">
                <a href="${pageContext.request.contextPath}/staff/bookings?status=pending" class="btn btn-warning">
                    <i class="fa fa-clock"></i> Xác nhận đặt xe
                </a>
                <a href="${pageContext.request.contextPath}/staff/bookings?status=confirmed" class="btn btn-info">
                    <i class="fa fa-motorcycle"></i> Bàn giao xe
                </a>
                <a href="${pageContext.request.contextPath}/staff/return" class="btn btn-success">
                    <i class="fa fa-rotate-left"></i> Nhận xe trả
                </a>
                <a href="${pageContext.request.contextPath}/staff/motorbikes" class="btn btn-secondary">
                    <i class="fa fa-list"></i> Danh sách xe
                </a>
            </div>
        </div>
    </main>
</div>
<style>@media(max-width:768px){.dash-grid{grid-template-columns:1fr !important}}</style>
<jsp:include page="../common/footer.jsp"/>
