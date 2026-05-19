<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<jsp:include page="../common/header.jsp"><jsp:param name="title" value="Quản lý địa điểm"/></jsp:include>
<div class="layout-sidebar">
<jsp:include page="../common/sidebar.jsp"/>
<main class="main-content">
<div class="page-header">
<h2>📍 Quản lý địa điểm</h2>
</div>
<div style="display:grid;grid-template-columns:1fr 380px;gap:2rem;align-items:start" class="loc-admin-grid">

<%-- DANH SÁCH ĐỊA ĐIỂM --%>
<div>
<style>
.loc-row{background:#fff;border-radius:14px;border:1px solid var(--border);padding:1.25rem 1.5rem;display:grid;grid-template-columns:auto 1fr auto;gap:1rem;align-items:center;margin-bottom:1rem;transition:box-shadow .2s}
.loc-row:hover{box-shadow:0 4px 20px rgba(0,0,0,.07)}
.loc-emoji{font-size:2rem;width:60px;height:60px;border-radius:10px;overflow:hidden;background:#f3f4f6;display:flex;align-items:center;justify-content:center;flex-shrink:0}
.loc-name{font-weight:700;font-size:1rem;margin-bottom:2px}
.loc-addr{font-size:.8rem;color:var(--text-muted)}
.loc-phone{font-size:.82rem;color:var(--text);margin-top:4px}
.status-pill{display:inline-flex;padding:4px 12px;border-radius:50px;font-size:.72rem;font-weight:600}
.s-active{background:#D1FAE5;color:#065F46}
.s-soon{background:var(--border);color:var(--text-muted)}
.loc-actions{display:flex;gap:.5rem;flex-direction:column}
</style>

<div>
<c:forEach var="loc" items="${locations}">
<div class="loc-row">
<div class="loc-emoji">
<c:choose>
    <c:when test="${not empty loc.imageUrl}">
        <c:choose>
            <c:when test="${fn:startsWith(loc.imageUrl, 'http')}">
                <img src="${loc.imageUrl}" alt="${loc.name}" style="width:100%;height:100%;object-fit:cover;">
            </c:when>
            <c:when test="${fn:startsWith(loc.imageUrl, '/')}">
                <img src="${pageContext.request.contextPath}${loc.imageUrl}" alt="${loc.name}" style="width:100%;height:100%;object-fit:cover;">
            </c:when>
            <c:otherwise>
                <img src="${pageContext.request.contextPath}/${loc.imageUrl}" alt="${loc.name}" style="width:100%;height:100%;object-fit:cover;">
            </c:otherwise>
        </c:choose>
    </c:when>
    <c:otherwise>${not empty loc.emoji ? loc.emoji : '📍'}</c:otherwise>
</c:choose>
</div>
<div>
<div style="display:flex;align-items:center;gap:.75rem;flex-wrap:wrap">
<div class="loc-name">${loc.name}</div>
<span class="status-pill ${loc.status=='active' ? 's-active' : 's-soon'}">
${loc.status=='active' ? '● Hoạt động' : '◌ Sắp khai trương'}
</span>
</div>
<div class="loc-addr">📍 ${loc.address}</div>
<div class="loc-phone">📞 ${loc.phone} &nbsp;|&nbsp; ⏰ ${loc.openingHours}</div>
</div>
<div class="loc-actions">
<a href="${pageContext.request.contextPath}/admin/locations?edit=${loc.id}" class="btn btn-info btn-sm">✏️ Sửa</a>
<form method="post" action="${pageContext.request.contextPath}/admin/locations" style="display:inline">
<input type="hidden" name="action" value="toggleStatus">
<input type="hidden" name="id" value="${loc.id}">
<button type="submit" class="btn btn-sm ${loc.status=='active' ? 'btn-warning' : 'btn-success'}">
${loc.status=='active' ? '⏸️ Tạm dừng' : '▶️ Kích hoạt'}
</button>
</form>
<form method="post" action="${pageContext.request.contextPath}/admin/locations" onsubmit="return confirm('Xóa địa điểm này?')" style="display:inline">
<input type="hidden" name="action" value="delete">
<input type="hidden" name="id" value="${loc.id}">
<button type="submit" class="btn btn-danger btn-sm">🗑️ Xóa</button>
</form>
</div>
</div>
</c:forEach>
<c:if test="${empty locations}">
<div style="text-align:center;padding:3rem;color:var(--text-muted);background:#fff;border-radius:14px;border:1px solid var(--border)">
Chưa có địa điểm nào. Thêm địa điểm đầu tiên bên phải!
</div>
</c:if>
</div>
</div>

<%-- FORM THÊM / SỬA BÊN PHẢI --%>
<div>
<div class="card">
<div class="card-body">
<c:if test="${not empty editLocation}">
<div class="alert alert-info" style="margin-bottom:1rem">
✏️ Đang chỉnh sửa: <strong>${editLocation.name}</strong>
</div>
</c:if>
<h3 style="font-size:1.05rem;font-weight:700;margin-bottom:1.25rem">
${not empty editLocation ? 'Chỉnh sửa địa điểm' : '➕ Thêm địa điểm mới'}
</h3>
<form method="post" action="${pageContext.request.contextPath}/admin/locations" enctype="multipart/form-data">
<c:choose>
<c:when test="${not empty editLocation}">
<input type="hidden" name="action" value="update">
<input type="hidden" name="id" value="${editLocation.id}">
</c:when>
<c:otherwise>
<input type="hidden" name="action" value="add">
</c:otherwise>
</c:choose>

<div style="display:grid;grid-template-columns:1fr 1fr;gap:.75rem">
<div class="form-group">
<label class="form-label">Biểu tượng (emoji)</label>
<input type="text" name="emoji" value="${not empty editLocation ? editLocation.emoji : '🏙️'}" placeholder="🏙️" class="form-control">
</div>
<div class="form-group">
<label class="form-label">Trạng thái</label>
<select name="status" class="form-control">
<option value="active" ${editLocation.status=='active' ? 'selected' : ''}>● Đang hoạt động</option>
<option value="coming_soon" ${editLocation.status=='coming_soon' ? 'selected' : ''}>◌ Sắp khai trương</option>
</select>
</div>
</div>

<%-- KHU VỰC HÌNH ẢNH CƠ SỞ ĐƯỢC FIX LẠI PREVIEW --%>
<div class="form-group">
<label class="form-label">Hình ảnh cơ sở</label>
<div id="locImgPreviewBox" style="${not empty editLocation.imageUrl ? '' : 'display:none'};margin-bottom:.6rem">
<c:choose>
    <c:when test="${fn:startsWith(editLocation.imageUrl, 'http') || fn:startsWith(editLocation.imageUrl, '/')}">
        <img id="locImgPreview" src="${not empty editLocation.imageUrl ? editLocation.imageUrl : ''}" alt="Preview" style="width:100%;height:160px;object-fit:cover;border-radius:10px;border:1px solid var(--border)">
    </c:when>
    <c:otherwise>
        <img id="locImgPreview" src="${pageContext.request.contextPath}/${editLocation.imageUrl}" alt="Preview" style="width:100%;height:160px;object-fit:cover;border-radius:10px;border:1px solid var(--border)">
    </c:otherwise>
</c:choose>
</div>
<div style="display:flex;gap:.5rem;margin-bottom:.5rem">
<button type="button" id="locTabFile" onclick="locSwitchTab('file')" style="padding:5px 12px;border-radius:6px;border:1.5px solid #e84d1c;background:#fff3ef;color:#e84d1c;font-weight:700;cursor:pointer;font-size:.78rem;font-family:inherit">
⬆️ Upload ảnh
</button>
<button type="button" id="locTabUrl" onclick="locSwitchTab('url')" style="padding:5px 12px;border-radius:6px;border:1.5px solid var(--border);background:#fff;color:var(--text-muted);font-weight:600;cursor:pointer;font-size:.78rem;font-family:inherit">
🔗 Nhập URL
</button>
</div>

<div id="locPanelFile">
<input type="file" name="imageFile" id="locImageFile" accept="image/*" onchange="locPreviewFile(this)" style="width:100%;padding:7px 10px;border:1.5px dashed var(--border);border-radius:8px;font-family:inherit;font-size:.82rem;background:#fafafa;cursor:pointer">
<div style="font-size:.7rem;color:#9ca3af;margin-top:3px">JPG, PNG, WEBP – tối đa 5MB</div>
</div>

<div id="locPanelUrl" style="display:none">
<input type="text" name="imageUrl" id="locImageUrl" value="${editLocation.imageUrl}" placeholder="https://example.com/image.jpg" oninput="if(this.value.startsWith('http'))locShowPreview(this.value)" class="form-control">
</div>
</div>

<div class="form-group">
<label class="form-label">Tên cơ sở *</label>
<input type="text" name="name" required value="${editLocation.name}" placeholder="Hà Nội – Cầu Giấy" class="form-control">
</div>

<div class="form-group">
<label class="form-label">Thành phố *</label>
<input type="text" name="city" required value="${editLocation.city}" placeholder="Hà Nội" class="form-control">
</div>

<div class="form-group">
<label class="form-label">Địa chỉ đầy đủ *</label>
<input type="text" name="address" required value="${editLocation.address}" placeholder="81 Nguyễn Khả Trạc, Cầu Giấy" class="form-control">
</div>

<div style="display:grid;grid-template-columns:1fr 1fr;gap:.75rem">
<div class="form-group">
<label class="form-label">Số điện thoại</label>
<input type="tel" name="phone" value="${editLocation.phone}" placeholder="0338023344" class="form-control">
</div>
<div class="form-group">
<label class="form-label">Giờ mở cửa</label>
<input type="text" name="openingHours" value="${editLocation.openingHours}" placeholder="07:00 – 21:00" class="form-control">
</div>
</div>

<div class="form-group">
<label class="form-label">Email</label>
<input type="email" name="email" value="${editLocation.email}" placeholder="hanoi@bikerental.vn" class="form-control">
</div>

<div class="form-group">
<label class="form-label">Google Maps Embed URL</label>
<input type="text" name="mapUrl" value="${editLocation.mapUrl}" placeholder="https://www.google.com/maps/embed?..." class="form-control">
<div style="font-size:.7rem;color:var(--text-muted);margin-top:3px">
Vào Google Maps → Chia sẻ → Nhúng bản đồ → Copy URL trong src="..."
</div>
</div>

<div class="form-group">
<label class="form-label">Mô tả</label>
<textarea name="description" rows="3" placeholder="Mô tả về cơ sở..." class="form-control">${editLocation.description}</textarea>
</div>

<button type="submit" class="btn btn-primary btn-full">
${not empty editLocation ? '💾 Lưu thay đổi' : '➕ Thêm địa điểm'}
</button>
</form>

<c:if test="${not empty editLocation}">
<a href="${pageContext.request.contextPath}/admin/locations" class="btn btn-secondary btn-full" style="margin-top:.5rem;justify-content:center">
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
@media(max-width:1024px){
.loc-admin-grid{
grid-template-columns:1fr !important
}
}
</style>

<script>
function locSwitchTab(tab) {
const isFile = tab === 'file';
document.getElementById('locPanelFile').style.display = isFile ? '' : 'none';
document.getElementById('locPanelUrl').style.display = isFile ? 'none' : '';
const tF = document.getElementById('locTabFile'), tU = document.getElementById('locTabUrl');
tF.style.background = isFile ? '#fff3ef' : '#fff';
tF.style.borderColor = isFile ? '#e84d1c' : 'var(--border)';
tF.style.color = isFile ? '#e84d1c' : 'var(--text-muted)';
tU.style.background = isFile ? '#fff' : '#fff3ef';
tU.style.borderColor = isFile ? 'var(--border)' : '#e84d1c';
tU.style.color = isFile ? 'var(--text-muted)' : '#e84d1c';
}

function locPreviewFile(input) {
const file = input.files[0];
if (!file) return;
const reader = new FileReader();
reader.onload = e => locShowPreview(e.target.result);
reader.readAsDataURL(file);
}

function locShowPreview(src) {
document.getElementById('locImgPreview').src = src;
document.getElementById('locImgPreviewBox').style.display = '';
}

// Nếu đang edit và có imageUrl → hiện tab URL
(function () {
const url = document.getElementById('locImageUrl');
if (url && url.value) locSwitchTab('url');
})();
</script>
<jsp:include page="../common/footer.jsp"/>