<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="header.jsp"><jsp:param name="title" value="Xe cho thuê"/></jsp:include>

<div style="max-width:1280px;margin:0 auto;padding:2rem">
    <div class="page-header">
        <div>
            <h2>Xe cho thuê</h2>
            <p class="text-muted">Tìm chiếc xe phù hợp với bạn</p>
        </div>
    </div>

    <!-- Search Bar -->
    <form method="get" action="${pageContext.request.contextPath}/motorbikes" class="search-bar">
        <input type="text" name="keyword" class="form-control"
               placeholder="🔍  Tìm theo tên xe, hãng..." value="${keyword}">
        <select name="categoryId" class="form-control" style="max-width:200px">
            <option value="">Tất cả danh mục</option>
            <c:forEach var="cat" items="${categories}">
                <option value="${cat.id}" ${param.categoryId == cat.id ? 'selected' : ''}>${cat.name}</option>
            </c:forEach>
        </select>
        <select name="minPrice" class="form-control" style="max-width:160px">
            <option value="">Giá từ...</option>
            <option value="100000" ${param.minPrice=='100000'?'selected':''}>100,000₫</option>
            <option value="200000" ${param.minPrice=='200000'?'selected':''}>200,000₫</option>
            <option value="400000" ${param.minPrice=='400000'?'selected':''}>400,000₫</option>
            <option value="600000" ${param.minPrice=='600000'?'selected':''}>600,000₫</option>
        </select>
        <select name="maxPrice" class="form-control" style="max-width:160px">
            <option value="">Giá đến...</option>
            <option value="200000" ${param.maxPrice=='200000'?'selected':''}>200,000₫</option>
            <option value="400000" ${param.maxPrice=='400000'?'selected':''}>400,000₫</option>
            <option value="600000" ${param.maxPrice=='600000'?'selected':''}>600,000₫</option>
            <option value="1000000" ${param.maxPrice=='1000000'?'selected':''}>1,000,000₫</option>
        </select>
        <button type="submit" class="btn btn-primary">
            <i class="fa fa-filter"></i> Lọc
        </button>
        <a href="${pageContext.request.contextPath}/motorbikes" class="btn btn-secondary">
            <i class="fa fa-xmark"></i> Xóa lọc
        </a>
    </form>

    <!-- Results -->
    <c:choose>
        <c:when test="${empty bikes}">
            <div class="empty-state">
                <i class="fa fa-motorcycle"></i>
                <h3>Không tìm thấy xe</h3>
                <p>Thử thay đổi bộ lọc hoặc xem tất cả xe.</p>
                <a href="${pageContext.request.contextPath}/motorbikes" class="btn btn-primary mt-2">Xem tất cả</a>
            </div>
        </c:when>
        <c:otherwise>
            <p class="text-muted mb-2">Tìm thấy <strong>${bikes.size()}</strong> xe</p>
            <div class="bikes-grid">
                <c:forEach var="bike" items="${bikes}">
                    <div class="bike-card">
                        <div class="bike-img">
                            <c:choose>
                                <c:when test="${not empty bike.imageUrl}">
                                    <img src="${bike.imageUrl}" alt="${bike.name}" loading="lazy">
                                </c:when>
                                <c:otherwise><i class="fa fa-motorcycle"></i></c:otherwise>
                            </c:choose>
                        </div>
                        <div class="bike-info">
                            <div class="bike-name">${bike.name}</div>
                            <div class="bike-brand">
                                <i class="fa fa-tag" style="font-size:.75rem"></i> ${bike.categoryName} ·
                                ${bike.brand} · ${bike.year}
                                <c:if test="${bike.engineCc != null}"> · ${bike.engineCc}cc</c:if>
                            </div>
                            <div style="display:flex;align-items:center;justify-content:space-between;margin-top:.5rem">
                                <div class="bike-price">
                                    <fmt:formatNumber value="${bike.pricePerDay}" type="number" groupingUsed="true"/>₫
                                    <span>/ngày</span>
                                </div>
                                <span class="badge ${bike.statusBadge}">${bike.statusLabel}</span>
                            </div>
                        </div>
                        <div class="bike-actions">
                            <a href="${pageContext.request.contextPath}/motorbikes/detail?id=${bike.id}"
                               class="btn btn-secondary btn-sm" style="flex:1">
                                <i class="fa fa-circle-info"></i> Chi tiết
                            </a>
                            <c:if test="${bike.available}">
                                <a href="${pageContext.request.contextPath}/user/booking?motorbikeId=${bike.id}"
                                   class="btn btn-primary btn-sm" style="flex:1">
                                    <i class="fa fa-calendar-plus"></i> Đặt xe
                                </a>
                            </c:if>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<jsp:include page="footer.jsp"/>
