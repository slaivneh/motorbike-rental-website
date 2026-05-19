<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="../common/header.jsp"><jsp:param name="title" value="Danh sách xe"/></jsp:include>

<div class="layout-sidebar">
    <jsp:include page="../common/sidebar.jsp"/>
    <main class="main-content">
        <div class="page-header">
            <div>
                <h2>Danh sách xe</h2>
                <div class="breadcrumb">Xem tình trạng tất cả xe</div>
            </div>
        </div>

        <!-- Status summary pills -->
        <div style="display:flex;gap:.75rem;margin-bottom:1.5rem;flex-wrap:wrap">
            <c:set var="availCnt" value="0"/>
            <c:set var="rentCnt"  value="0"/>
            <c:set var="maintCnt" value="0"/>
            <c:forEach var="b" items="${bikes}">
                <c:if test="${b.status == 'available'}">   <c:set var="availCnt" value="${availCnt + 1}"/></c:if>
                <c:if test="${b.status == 'rented'}">      <c:set var="rentCnt"  value="${rentCnt  + 1}"/></c:if>
                <c:if test="${b.status == 'maintenance'}"> <c:set var="maintCnt" value="${maintCnt + 1}"/></c:if>
            </c:forEach>
            <span class="badge badge-available" style="font-size:.9rem;padding:.4rem .9rem">
                <i class="fa fa-check-circle"></i> Còn xe: ${availCnt}
            </span>
            <span class="badge badge-rented" style="font-size:.9rem;padding:.4rem .9rem">
                <i class="fa fa-key"></i> Đang thuê: ${rentCnt}
            </span>
            <span class="badge badge-maintenance" style="font-size:.9rem;padding:.4rem .9rem">
                <i class="fa fa-wrench"></i> Bảo dưỡng: ${maintCnt}
            </span>
        </div>

        <div class="card">
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Tên xe</th>
                            <th>Danh mục</th>
                            <th>Biển số</th>
                            <th>Nhiên liệu</th>
                            <th>Giá/ngày</th>
                            <th>Trạng thái</th>
                        </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="bike" items="${bikes}">
                        <tr>
                            <td class="text-muted">#${bike.id}</td>
                            <td>
                                <strong>${bike.name}</strong><br>
                                <span class="text-sm text-muted">
                                    ${bike.brand} · ${bike.year}
                                    <c:if test="${bike.engineCc != null}"> · ${bike.engineCc}cc</c:if>
                                </span>
                            </td>
                            <td>${bike.categoryName}</td>
                            <td style="font-family:monospace;font-weight:600">${bike.licensePlate}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${bike.fuelType == 'electric'}">⚡ Điện</c:when>
                                    <c:otherwise>⛽ Xăng</c:otherwise>
                                </c:choose>
                            </td>
                            <td style="font-weight:700;color:var(--primary)">
                                <fmt:formatNumber value="${bike.pricePerDay}" type="number" groupingUsed="true"/>₫
                            </td>
                            <td>
                                <span class="badge ${bike.statusBadge}">${bike.statusLabel}</span>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty bikes}">
                        <tr><td colspan="7" style="text-align:center;padding:2rem;color:var(--text-muted)">
                            Không có xe nào trong hệ thống
                        </td></tr>
                    </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </main>
</div>

<jsp:include page="../common/footer.jsp"/>
