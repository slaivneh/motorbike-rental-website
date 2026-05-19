<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="../common/header.jsp"><jsp:param name="title" value="Lịch sử thuê xe"/></jsp:include>

    <div style="max-width:1100px;margin:0 auto;padding:2rem">
        <div class="page-header">
            <div>
                <h2>Lịch sử thuê xe</h2>
                <p class="text-muted">Tất cả đơn đặt xe của bạn</p>
            </div>
            <a href="${pageContext.request.contextPath}/motorbikes" class="btn btn-primary">
            <i class="fa fa-plus"></i> Đặt xe mới
        </a>
    </div>

    <c:if test="${not empty sessionScope.successMsg}">
        <div class="alert alert-success" data-auto-dismiss>
            <i class="fa fa-circle-check"></i> ${sessionScope.successMsg}
        </div>
        <% session.removeAttribute("successMsg"); %>
    </c:if>

    <c:choose>
        <c:when test="${empty bookings}">
            <div class="card">
                <div class="empty-state">
                    <i class="fa fa-calendar-xmark"></i>
                    <h3>Chưa có đơn đặt xe nào</h3>
                    <p>Hãy tìm và đặt chiếc xe phù hợp với bạn!</p>
                    <a href="${pageContext.request.contextPath}/motorbikes" class="btn btn-primary mt-2">
                        Xem xe cho thuê
                    </a>
                </div>
            </div>
        </c:when>
        <c:otherwise>
            <div class="card">
                <div class="table-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Xe</th>
                                <th>Ngày nhận</th>
                                <th>Ngày trả</th>
                                <th>Số ngày</th>
                                <th>Tổng tiền</th>
                                <th>Trạng thái</th>
                                <th>Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="b" items="${bookings}">
                                <tr>
                                    <td style="font-family:monospace;color:var(--text-muted)">#${b.id}</td>
                                    <td>
                                        <strong>${b.motorbikeName}</strong><br>
                                        <span class="text-sm text-muted">${b.motorbikeLicense}</span>
                                    </td>
                                    <td><fmt:formatDate value="${b.startDate}" pattern="dd/MM/yyyy"/></td>
                                    <td><fmt:formatDate value="${b.endDate}"   pattern="dd/MM/yyyy"/></td>
                                    <td>${b.rentalDays} ngày</td>
                                    <td style="font-weight:700;color:var(--primary)">
                                        <fmt:formatNumber value="${b.totalPrice}" type="number" groupingUsed="true"/>₫
                                    </td>
                                    <td><span class="badge ${b.statusBadgeClass}">${b.statusLabel}</span></td>
                                    <td>
                                        <c:if test="${b.status == 'pending' || b.status == 'confirmed'}">
                                            <form method="post" action="${pageContext.request.contextPath}/user/rental-history"
                                                  style="display:inline" id="cancel-${b.id}">
                                                <input type="hidden" name="bookingId" value="${b.id}">
                                                <button type="button" class="btn btn-danger btn-sm"
                                                        onclick="confirmAction('Bạn có chắc muốn hủy đơn này?', 'cancel-${b.id}')">
                                                    <i class="fa fa-xmark"></i> Hủy
                                                </button>
                                            </form>
                                        </c:if>
                                        <c:if test="${b.status == 'completed' || b.status == 'cancelled' || b.status == 'ongoing'}">
                                            <span class="text-muted text-sm">—</span>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<jsp:include page="../common/footer.jsp"/>
