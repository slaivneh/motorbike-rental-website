<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="../common/header.jsp"><jsp:param name="title" value="Nhận xe trả"/></jsp:include>

<div class="layout-sidebar">
    <jsp:include page="../common/sidebar.jsp"/>
    <main class="main-content">
        <div class="page-header">
            <div>
                <h2>Nhận xe trả</h2>
                <div class="breadcrumb">Xử lý khách hàng trả xe</div>
            </div>
        </div>

        <div style="display:grid;grid-template-columns:1fr 1fr;gap:1.5rem" class="return-grid">

            <!-- Left: Ongoing rentals list -->
            <div class="card">
                <div class="card-header">
                    <span><i class="fa fa-key" style="color:var(--info)"></i> Xe đang được thuê</span>
                    <span class="badge status-ongoing">${ongoingList.size()} xe</span>
                </div>
                <div class="table-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Xe</th>
                                <th>Khách</th>
                                <th>Ngày trả</th>
                                <th></th>
                            </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="b" items="${ongoingList}">
                            <tr style="${booking != null && booking.id == b.id ? 'background:rgba(255,85,0,.07)' : ''}">
                                <td class="text-muted">#${b.id}</td>
                                <td>
                                    <strong class="text-sm">${b.motorbikeName}</strong><br>
                                    <span style="font-family:monospace;font-size:.75rem;color:var(--text-muted)">${b.motorbikeLicense}</span>
                                </td>
                                <td>
                                    ${b.userFullName}<br>
                                    <span class="text-sm text-muted">${b.userPhone}</span>
                                </td>
                                <td>
                                    <fmt:formatDate value="${b.endDate}" pattern="dd/MM/yyyy"/>
                                </td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/staff/return?bookingId=${b.id}"
                                       class="btn btn-warning btn-sm">
                                        <i class="fa fa-rotate-left"></i>
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty ongoingList}">
                            <tr>
                                <td colspan="5">
                                    <div class="empty-state" style="padding:2rem">
                                        <i class="fa fa-check-circle" style="color:var(--success)"></i>
                                        <p>Không có xe nào đang được thuê</p>
                                    </div>
                                </td>
                            </tr>
                        </c:if>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Right: Return form -->
            <div>
                <c:choose>
                    <c:when test="${booking != null}">
                        <div class="card">
                            <div class="card-header">
                                <span><i class="fa fa-rotate-left" style="color:var(--warning)"></i>
                                Xử lý trả xe — Đơn #${booking.id}</span>
                            </div>
                            <div class="card-body">
                                <!-- Booking info summary -->
                                <div style="background:var(--surface);border-radius:10px;padding:1rem;margin-bottom:1.25rem">
                                    <div style="display:grid;grid-template-columns:1fr 1fr;gap:.5rem">
                                        <div>
                                            <div class="text-sm text-muted">Khách hàng</div>
                                            <strong>${booking.userFullName}</strong>
                                        </div>
                                        <div>
                                            <div class="text-sm text-muted">SĐT</div>
                                            <strong>${booking.userPhone}</strong>
                                        </div>
                                        <div>
                                            <div class="text-sm text-muted">Xe</div>
                                            <strong>${booking.motorbikeName}</strong>
                                        </div>
                                        <div>
                                            <div class="text-sm text-muted">Biển số</div>
                                            <strong style="font-family:monospace">${booking.motorbikeLicense}</strong>
                                        </div>
                                        <div>
                                            <div class="text-sm text-muted">Ngày nhận</div>
                                            <strong><fmt:formatDate value="${booking.startDate}" pattern="dd/MM/yyyy"/></strong>
                                        </div>
                                        <div>
                                            <div class="text-sm text-muted">Ngày trả (dự kiến)</div>
                                            <strong><fmt:formatDate value="${booking.endDate}" pattern="dd/MM/yyyy"/></strong>
                                        </div>
                                        <div>
                                            <div class="text-sm text-muted">Số ngày thuê</div>
                                            <strong>${booking.rentalDays} ngày</strong>
                                        </div>
                                        <div>
                                            <div class="text-sm text-muted">Tổng tiền</div>
                                            <strong style="color:var(--primary);font-size:1.1rem">
                                                <fmt:formatNumber value="${booking.totalPrice}" type="number" groupingUsed="true"/>₫
                                            </strong>
                                        </div>
                                    </div>
                                </div>

                                <!-- Return form -->
                                <form method="post" action="${pageContext.request.contextPath}/staff/return"
                                      id="returnForm-${booking.id}">
                                    <input type="hidden" name="bookingId" value="${booking.id}">

                                    <div class="form-group">
                                        <label class="form-label">Ghi chú nhân viên</label>
                                        <textarea name="staffNotes" class="form-control" rows="4"
                                                  placeholder="Tình trạng xe khi trả, vấn đề phát sinh, ghi chú thêm..."></textarea>
                                    </div>

                                    <div class="alert alert-warning">
                                        <i class="fa fa-triangle-exclamation"></i>
                                        <div>
                                            <strong>Xác nhận hoàn tất?</strong><br>
                                            Hành động này sẽ đổi trạng thái đơn thành <strong>Hoàn thành</strong>
                                            và xe sẽ trở về trạng thái <strong>Còn xe</strong>.
                                        </div>
                                    </div>

                                    <button type="button" class="btn btn-success btn-full btn-lg"
                                            onclick="confirmAction('Xác nhận khách đã trả xe?','returnForm-${booking.id}')">
                                        <i class="fa fa-check-circle"></i> Xác nhận nhận xe trả
                                    </button>
                                </form>
                            </div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="card">
                            <div class="card-body">
                                <div class="empty-state">
                                    <i class="fa fa-hand-point-left" style="font-size:2.5rem;opacity:.3"></i>
                                    <h4 style="margin-top:.75rem">Chọn đơn để xử lý</h4>
                                    <p class="text-muted">Nhấn nút <strong>trả xe</strong> ở danh sách bên trái để bắt đầu xử lý.</p>
                                </div>
                            </div>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </main>
</div>

<style>
@media(max-width:768px){ .return-grid{ grid-template-columns:1fr !important; } }
</style>

<jsp:include page="../common/footer.jsp"/>
