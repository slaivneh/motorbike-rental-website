<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="../common/header.jsp"><jsp:param name="title" value="Admin Dashboard"/></jsp:include>

<div class="layout-sidebar">
    <jsp:include page="../common/sidebar.jsp"/>
    <main class="main-content">
        <div class="page-header">
            <div>
                <h2>Dashboard</h2>
                <div class="breadcrumb">Tổng quan hệ thống</div>
            </div>
            <div class="text-muted text-sm">
                <i class="fa fa-clock"></i>
                <jsp:useBean id="now" class="java.util.Date"/>
                <fmt:formatDate value="${now}" pattern="dd/MM/yyyy HH:mm"/>
            </div>
        </div>

        <!-- Revenue Stats -->
        <div class="stats-grid">
            <div class="stat-card" style="--accent-color:var(--primary);--icon-bg:rgba(255,85,0,.1)">
                <div class="stat-icon"><i class="fa fa-wallet"></i></div>
                <div class="stat-value">
                    <fmt:formatNumber value="${totalRevenue}" type="number" groupingUsed="true"/>₫
                </div>
                <div class="stat-label">Tổng doanh thu</div>
            </div>
            <div class="stat-card" style="--accent-color:var(--accent);--icon-bg:rgba(255,184,0,.1)">
                <div class="stat-icon"><i class="fa fa-chart-line"></i></div>
                <div class="stat-value">
                    <fmt:formatNumber value="${monthRevenue}" type="number" groupingUsed="true"/>₫
                </div>
                <div class="stat-label">Doanh thu tháng này</div>
            </div>
            <div class="stat-card" style="--accent-color:var(--success);--icon-bg:rgba(16,185,129,.1)">
                <div class="stat-icon"><i class="fa fa-motorcycle"></i></div>
                <div class="stat-value">${availableCount}</div>
                <div class="stat-label">Xe sẵn sàng</div>
            </div>
            <div class="stat-card" style="--accent-color:var(--info);--icon-bg:rgba(59,130,246,.1)">
                <div class="stat-icon"><i class="fa fa-key"></i></div>
                <div class="stat-value">${rentedCount}</div>
                <div class="stat-label">Xe đang thuê</div>
            </div>
            <div class="stat-card" style="--accent-color:var(--warning);--icon-bg:rgba(245,158,11,.1)">
                <div class="stat-icon"><i class="fa fa-clock"></i></div>
                <div class="stat-value">${pendingCount}</div>
                <div class="stat-label">Chờ xác nhận</div>
            </div>
            <div class="stat-card" style="--accent-color:#8B5CF6;--icon-bg:rgba(139,92,246,.1)">
                <div class="stat-icon"><i class="fa fa-users"></i></div>
                <div class="stat-value">${userCount}</div>
                <div class="stat-label">Khách hàng</div>
            </div>
        </div>

        <!-- Bike Status -->
        <div style="display:grid;grid-template-columns:1fr 2fr;gap:1.5rem;margin-bottom:1.5rem" class="dash-grid">
            <div class="card">
                <div class="card-header">Trạng thái xe</div>
                <div class="card-body">
                    <div style="display:flex;flex-direction:column;gap:1rem">
                        <div style="display:flex;justify-content:space-between;align-items:center">
                            <div>
                                <span class="badge badge-available">Còn xe</span>
                            </div>
                            <strong>${availableCount}</strong>
                        </div>
                        <div style="display:flex;justify-content:space-between;align-items:center">
                            <div><span class="badge badge-rented">Đang thuê</span></div>
                            <strong>${rentedCount}</strong>
                        </div>
                        <div style="display:flex;justify-content:space-between;align-items:center">
                            <div><span class="badge badge-maintenance">Bảo dưỡng</span></div>
                            <strong>${maintenanceCount}</strong>
                        </div>
                        <hr style="border:1px dashed var(--border)">
                        <div style="display:flex;justify-content:space-between;align-items:center">
                            <strong>Booking</strong>
                        </div>
                        <div style="display:flex;justify-content:space-between">
                            <span class="badge status-pending">Chờ xác nhận</span>
                            <strong>${pendingCount}</strong>
                        </div>
                        <div style="display:flex;justify-content:space-between">
                            <span class="badge status-ongoing">Đang thuê</span>
                            <strong>${ongoingCount}</strong>
                        </div>
                        <div style="display:flex;justify-content:space-between">
                            <span class="badge status-completed">Hoàn thành</span>
                            <strong>${completedCount}</strong>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Recent Bookings -->
            <div class="card">
                <div class="card-header">
                    Đơn đặt xe gần đây
                    <a href="${pageContext.request.contextPath}/admin/bookings" class="btn btn-secondary btn-sm">Xem tất cả</a>
                </div>
                <div class="table-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th>#</th><th>Khách</th><th>Xe</th><th>Tổng tiền</th><th>Trạng thái</th>
                            </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="b" items="${recentBookings}" end="7">
                            <tr>
                                <td style="font-family:monospace;color:var(--text-muted)">#${b.id}</td>
                                <td>
                                    <strong>${b.userFullName}</strong><br>
                                    <span class="text-sm text-muted">${b.userPhone}</span>
                                </td>
                                <td>${b.motorbikeName}</td>
                                <td style="font-weight:700;color:var(--primary)">
                                    <fmt:formatNumber value="${b.totalPrice}" type="number" groupingUsed="true"/>₫
                                </td>
                                <td><span class="badge ${b.statusBadgeClass}">${b.statusLabel}</span></td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Quick Links -->
        <div style="display:flex;gap:1rem;flex-wrap:wrap">
            <a href="${pageContext.request.contextPath}/admin/motorbikes?action=add" class="btn btn-primary">
                <i class="fa fa-plus"></i> Thêm xe mới
            </a>
            <a href="${pageContext.request.contextPath}/admin/bookings?status=pending" class="btn btn-warning">
                <i class="fa fa-clock"></i> Xử lý đặt xe chờ (${pendingCount})
            </a>
            <a href="${pageContext.request.contextPath}/admin/staff" class="btn btn-secondary">
                <i class="fa fa-user-tie"></i> Quản lý nhân viên
            </a>
        </div>
    </main>
</div>

<style>
@media(max-width:768px){.dash-grid{grid-template-columns:1fr !important}}
</style>
<jsp:include page="../common/footer.jsp"/>
