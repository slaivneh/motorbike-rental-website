<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%-- FIX LỖI 17: Dùng header/sidebar chung --%>
<jsp:include page="../common/header.jsp"><jsp:param name="title" value="Quản lý tour xe máy"/></jsp:include>

<div class="layout-sidebar">
    <jsp:include page="../common/sidebar.jsp"/>

    <main class="main-content">
        <div class="page-header">
            <h2>🗺 Quản lý tour xe máy</h2>
            <div style="display:flex;gap:.75rem">
                <a href="${pageContext.request.contextPath}/admin/tours?view=bookings" class="btn btn-secondary">
                    📝 Đơn đặt tour
                </a>
                <a href="${pageContext.request.contextPath}/tours" class="btn btn-secondary" target="_blank">
                    🌐 Xem trang
                </a>
            </div>
        </div>

        <div style="display:grid;grid-template-columns:1fr 380px;gap:2rem;align-items:start" class="tour-admin-grid">

            <%-- Danh sách tour --%>
            <div>
                <style>
                    .tour-row{background:#fff;border-radius:14px;border:1px solid var(--border);padding:1.25rem;display:grid;grid-template-columns:64px 1fr auto;gap:1rem;align-items:center;margin-bottom:1rem;transition:box-shadow .2s}
                    .tour-row:hover{box-shadow:0 4px 16px rgba(0,0,0,.07)}
                    .tour-thumb{width:64px;height:64px;border-radius:10px;overflow:hidden;background:var(--surface);display:flex;align-items:center;justify-content:center;font-size:2rem;flex-shrink:0}
                    .tour-thumb img{width:100%;height:100%;object-fit:cover}
                    .t-active{background:#D1FAE5;color:#065F46;padding:3px 10px;border-radius:50px;font-size:.72rem;font-weight:600}
                    .t-inactive{background:var(--border);color:var(--text-muted);padding:3px 10px;border-radius:50px;font-size:.72rem;font-weight:600}
                    .row-actions{display:flex;gap:.4rem;flex-direction:column}
                </style>

                <c:forEach var="t" items="${tours}">
                    <div class="tour-row">
                        <div class="tour-thumb">
                            <c:choose>
                                <c:when test="${not empty t.imageUrl}">
                                    <img src="${t.imageUrl}" alt="${t.name}" onerror="this.parentNode.innerHTML='${t.emoji}'">
                                </c:when>
                                <c:otherwise>${not empty t.emoji ? t.emoji : '🗺️'}</c:otherwise>
                            </c:choose>
                        </div>
                        <div>
                            <div style="display:flex;align-items:center;gap:.5rem;flex-wrap:wrap;margin-bottom:3px">
                                <div style="font-weight:700;font-size:.95rem">${t.name}</div>
                                <span class="${t.active ? 't-active' : 't-inactive'}">${t.active ? 'Đang bán' : 'Tạm dừng'}</span>
                            </div>
                            <div style="font-size:.78rem;color:var(--text-muted)">
                                📅 ${t.duration} • 👥 ${t.maxPeople} người • ⭐ ${t.rating}
                            </div>
                            <div style="color:var(--primary);font-weight:700;font-size:.95rem">
                                <fmt:formatNumber value="${t.pricePerPerson}" pattern="#,##0"/>đ/người
                            </div>
                        </div>
                        <div class="row-actions">
                            <a href="${pageContext.request.contextPath}/admin/tours?edit=${t.id}"
                               class="btn btn-info btn-sm">Sửa</a>
                            <form method="post" action="${pageContext.request.contextPath}/admin/tours" style="display:inline">
                                <input type="hidden" name="action" value="toggle">
                                <input type="hidden" name="id" value="${t.id}">
                                <input type="hidden" name="active" value="${!t.active}">
                                <button type="submit" class="btn btn-sm ${t.active ? 'btn-warning' : 'btn-success'}">
                                    ${t.active ? 'Dừng' : 'Mở'}
                                </button>
                            </form>
                            <form method="post" action="${pageContext.request.contextPath}/admin/tours"
                                  onsubmit="return confirm('Xóa tour này?')" style="display:inline">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="id" value="${t.id}">
                                <button type="submit" class="btn btn-danger btn-sm">Xóa</button>
                            </form>
                        </div>
                    </div>
                </c:forEach>

                <c:if test="${empty tours}">
                    <div style="background:#fff;border-radius:14px;padding:3rem;text-align:center;color:var(--text-muted);border:1px solid var(--border)">
                        Chưa có tour nào. Thêm tour mới bên phải!
                    </div>
                </c:if>
            </div>

            <%-- Form thêm/sửa tour --%>
            <div>
                <div class="card">
                    <div class="card-body">
                        <c:if test="${not empty editTour}">
                            <div class="alert alert-info" style="margin-bottom:1rem">
                                Đang sửa: <strong>${editTour.name}</strong>
                            </div>
                        </c:if>

                        <h3 style="font-weight:700;font-size:1rem;margin-bottom:1.25rem">
                            ${not empty editTour ? 'Chỉnh sửa tour' : '+ Thêm tour mới'}
                        </h3>

                        <form method="post"
                              action="${pageContext.request.contextPath}/admin/tours"
                              enctype="multipart/form-data">
                            <input type="hidden" name="action" value="${not empty editTour ? 'update' : 'add'}">
                            <c:if test="${not empty editTour}">
                                <input type="hidden" name="id" value="${editTour.id}">
                            </c:if>

                            <div class="form-group">
                                <label class="form-label">Tên tour *</label>
                                <input type="text" name="name" required
                                       value="${editTour.name}"
                                       placeholder="Tour Hà Giang Loop..." class="form-control">
                            </div>

                            <div class="form-group">
                                <label class="form-label">Mô tả ngắn</label>
                                <textarea name="description" rows="2" class="form-control">${editTour.description}</textarea>
                            </div>

                            <div class="grid-2">
                                <div class="form-group">
                                    <label class="form-label">Thời gian *</label>
                                    <input type="text" name="duration" required
                                           value="${editTour.duration}"
                                           placeholder="3 ngày 2 đêm" class="form-control">
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Giá/người (đ) *</label>
                                    <input type="number" name="pricePerPerson" required
                                           value="${editTour.pricePerPerson}"
                                           min="0" step="50000" class="form-control">
                                </div>
                            </div>

                            <div class="grid-2">
                                <div class="form-group">
                                    <label class="form-label">Số người tối đa</label>
                                    <input type="number" name="maxPeople"
                                           value="${editTour.maxPeople > 0 ? editTour.maxPeople : 10}"
                                           min="1" class="form-control">
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Độ khó</label>
                                    <select name="difficulty" class="form-control">
                                        <option value="easy"   ${editTour.difficulty=='easy'   ?'selected':''}>Dễ</option>
                                        <option value="medium" ${editTour.difficulty=='medium' ?'selected':''}>Trung bình</option>
                                        <option value="hard"   ${editTour.difficulty=='hard'   ?'selected':''}>Khó</option>
                                    </select>
                                </div>
                            </div>

                            <%--
                                FIX LỖI 18: Sửa "startLọcation" (có ký tự ọ - tiếng Việt) thành "startLocation"
                                Phải khớp với tên field trong model Tour và AdminTourServlet
                            --%>
                            <div class="form-group">
                                <label class="form-label">Điểm xuất phát</label>
                                <input type="text" name="startLocation"
                                       value="${editTour.startLocation}"
                                       placeholder="Hà Nội – Cầu Giấy" class="form-control">
                            </div>

                            <div class="form-group">
                                <label class="form-label">Lộ trình chi tiết</label>
                                <textarea name="itinerary" rows="3"
                                          placeholder="Ngày 1: Hà Nội → Mai Châu&#10;Ngày 2: ..."
                                          class="form-control">${editTour.itinerary}</textarea>
                            </div>

                            <%-- Hình ảnh --%>
                            <div class="form-group">
                                <label class="form-label">Hình ảnh</label>
                                <c:if test="${not empty editTour.imageUrl}">
                                    <img src="${editTour.imageUrl}"
                                         style="width:100%;height:120px;border-radius:8px;object-fit:cover;margin-bottom:.5rem;display:block"
                                         id="imgPreview" alt="preview">
                                </c:if>
                                <c:if test="${empty editTour.imageUrl}">
                                    <img style="width:100%;height:120px;border-radius:8px;object-fit:cover;margin-bottom:.5rem;display:none"
                                         id="imgPreview" alt="preview">
                                </c:if>
                                <input type="file" name="imageFile" accept="image/*"
                                       style="width:100%;padding:7px 10px;border:1.5px dashed var(--border);border-radius:8px;font-family:inherit;font-size:.82rem;background:#fafafa;cursor:pointer"
                                       onchange="if(this.files[0]){const r=new FileReader();r.onload=e=>{const i=document.getElementById('imgPreview');i.src=e.target.result;i.style.display='block'};r.readAsDataURL(this.files[0])}">
                                <input type="url" name="imageUrl" value="${editTour.imageUrl}"
                                       placeholder="hoặc nhập URL ảnh"
                                       style="margin-top:.4rem" class="form-control"
                                       oninput="if(this.value){const i=document.getElementById('imgPreview');i.src=this.value;i.style.display='block'}">
                            </div>

                            <div class="grid-2">
                                <div class="form-group">
                                    <label class="form-label">Emoji</label>
                                    <input type="text" name="emoji"
                                           value="${not empty editTour.emoji ? editTour.emoji : '🗺️'}"
                                           placeholder="🗺️" class="form-control">
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Đánh giá (1–5)</label>
                                    <input type="number" name="rating" step="0.1" min="1" max="5"
                                           value="${editTour.rating > 0 ? editTour.rating : 4.8}" class="form-control">
                                </div>
                            </div>

                            <div class="grid-2">
                                <div class="form-group">
                                    <label class="form-label">Số lượt đánh giá</label>
                                    <input type="number" name="reviewCount"
                                           value="${editTour.reviewCount}" min="0" class="form-control">
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Trạng thái</label>
                                    <select name="isActive" class="form-control">
                                        <option value="1" ${editTour.active || empty editTour ? 'selected' : ''}>Đang bán</option>
                                        <option value="0" ${!editTour.active && not empty editTour ? 'selected' : ''}>Tạm dừng</option>
                                    </select>
                                </div>
                            </div>

                            <button type="submit" class="btn btn-primary btn-full">
                                ${not empty editTour ? 'Lưu thay đổi' : 'Thêm tour'}
                            </button>
                        </form>

                        <c:if test="${not empty editTour}">
                            <a href="${pageContext.request.contextPath}/admin/tours"
                               class="btn btn-secondary btn-full" style="margin-top:.5rem;justify-content:center">
                                Hủy chỉnh sửa
                            </a>
                        </c:if>
                    </div>
                </div>
            </div>
        </div>
    </main>
</div>

<style>
    @media(max-width:1024px){.tour-admin-grid{grid-template-columns:1fr !important}}
</style>

<jsp:include page="../common/footer.jsp"/>
