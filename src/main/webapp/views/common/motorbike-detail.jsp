<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="header.jsp"><jsp:param name="title" value="${bike.name}"/></jsp:include>

<div style="max-width:960px;margin:0 auto;padding:2rem">
    <!-- Breadcrumb -->
    <div style="margin-bottom:1.5rem;font-size:.85rem;color:var(--text-muted)">
        <a href="${pageContext.request.contextPath}/home">Trang chủ</a> ›
        <a href="${pageContext.request.contextPath}/motorbikes">Xe cho thuê</a> ›
        ${bike.name}
    </div>

    <div style="display:grid;grid-template-columns:1fr 1fr;gap:2rem" class="detail-grid">
        <!-- Image -->
        <div class="card" style="overflow:hidden">
            <div style="width:100%;height:320px;display:flex;align-items:center;justify-content:center;
                        background:linear-gradient(135deg,#1A1A2E,#16213E);color:rgba(255,255,255,.12);font-size:8rem">
                <c:choose>
                    <c:when test="${not empty bike.imageUrl}">
                        <img src="${bike.imageUrl}" alt="${bike.name}"
                             style="width:100%;height:100%;object-fit:cover">
                    </c:when>
                    <c:otherwise><i class="fa fa-motorcycle"></i></c:otherwise>
                </c:choose>
            </div>
        </div>

        <!-- Info -->
        <div>
            <div style="display:flex;align-items:flex-start;justify-content:space-between;margin-bottom:.5rem">
                <h1 style="font-size:1.6rem">${bike.name}</h1>
                <span class="badge ${bike.statusBadge}">${bike.statusLabel}</span>
            </div>
            <p class="text-muted" style="margin-bottom:1.5rem">${bike.brand} · ${bike.categoryName}</p>

            <div class="card mb-3">
                <div class="card-body" style="padding:1rem">
                    <table style="width:100%">
                        <tr>
                            <td style="padding:.4rem 0;color:var(--text-muted);font-size:.875rem;width:40%">Hãng xe</td>
                            <td style="font-weight:600">${bike.brand}</td>
                        </tr>
                        <tr>
                            <td style="padding:.4rem 0;color:var(--text-muted);font-size:.875rem">Model</td>
                            <td style="font-weight:600">${bike.model}</td>
                        </tr>
                        <tr>
                            <td style="padding:.4rem 0;color:var(--text-muted);font-size:.875rem">Năm sản xuất</td>
                            <td style="font-weight:600">${bike.year}</td>
                        </tr>
                        <tr>
                            <td style="padding:.4rem 0;color:var(--text-muted);font-size:.875rem">Biển số</td>
                            <td style="font-weight:600;font-family:monospace">${bike.licensePlate}</td>
                        </tr>
                        <c:if test="${bike.engineCc != null}">
                        <tr>
                            <td style="padding:.4rem 0;color:var(--text-muted);font-size:.875rem">Dung tích</td>
                            <td style="font-weight:600">${bike.engineCc}cc</td>
                        </tr>
                        </c:if>
                        <tr>
                            <td style="padding:.4rem 0;color:var(--text-muted);font-size:.875rem">Nhiên liệu</td>
                            <td style="font-weight:600">
                                <c:choose>
                                    <c:when test="${bike.fuelType == 'electric'}">⚡ Điện</c:when>
                                    <c:otherwise>⛽ Xăng</c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </table>
                </div>
            </div>

            <div style="display:flex;align-items:center;justify-content:space-between;
                        padding:1.25rem;background:var(--surface);border-radius:12px;margin-bottom:1.25rem">
                <div>
                    <div style="font-size:.8rem;color:var(--text-muted)">Giá thuê</div>
                    <div style="font-family:'Lexend',sans-serif;font-size:2rem;font-weight:800;color:var(--primary)">
                        <fmt:formatNumber value="${bike.pricePerDay}" type="number" groupingUsed="true"/>₫
                        <span style="font-size:.9rem;font-weight:400;color:var(--text-muted)">/ngày</span>
                    </div>
                </div>
            </div>

            <c:if test="${bike.available}">
                <a href="${pageContext.request.contextPath}/user/booking?motorbikeId=${bike.id}"
                   class="btn btn-primary btn-lg btn-full">
                    <i class="fa fa-calendar-plus"></i> Đặt xe ngay
                </a>
            </c:if>
            <c:if test="${!bike.available}">
                <div class="alert alert-warning">
                    <i class="fa fa-triangle-exclamation"></i>
                    Xe hiện không trống. Vui lòng chọn xe khác.
                </div>
            </c:if>
        </div>
    </div>

    <!-- Description -->
    <c:if test="${not empty bike.description}">
        <div class="card mt-3">
            <div class="card-header">Mô tả xe</div>
            <div class="card-body">
                <p>${bike.description}</p>
            </div>
        </div>
    </c:if>
</div>

<style>
@media(max-width:768px){
    .detail-grid { grid-template-columns:1fr !important; }
}
</style>
<jsp:include page="footer.jsp"/>
