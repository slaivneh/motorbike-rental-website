<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<jsp:include page="../common/header.jsp"><jsp:param name="title" value="Danh mục xe"/></jsp:include>
<div class="layout-sidebar">
<jsp:include page="../common/sidebar.jsp"/>
<main class="main-content">
<div class="page-header">
<h2>Danh mục xe</h2>
<button class="btn btn-primary" onclick="openModal('modalAddCat')">
<i class="fa fa-plus"></i> Thêm danh mục
</button>
</div>
<div class="card">
<div class="table-wrap">
<table>
<thead><tr><th>ID</th><th>Icon / Hình ảnh</th><th>Tên danh mục</th><th>Mô tả</th><th>Thao tác</th></tr></thead>
<tbody>
<c:forEach var="cat" items="${categories}">
<tr>
<td class="text-muted">${cat.id}</td>

<td style="font-size:1.3rem; text-align: center;">
    <c:choose>
        <c:when test="${fn:startsWith(cat.icon, 'http') || fn:startsWith(cat.icon, '/')}">
            <img src="${cat.icon}" alt="Icon" style="width: 40px; height: 40px; object-fit: contain; border-radius: 4px;">
        </c:when>
        <c:otherwise>
            <i class="fa ${cat.icon}"></i>
        </c:otherwise>
    </c:choose>
</td>

<td><strong>${cat.name}</strong></td>
<td class="text-muted">${cat.description}</td>
<td>
<div style="display:flex;gap:.35rem">
<button class="btn btn-info btn-sm"
onclick="fillEdit(${cat.id},'${cat.name}','${cat.description}','${cat.icon}')">
<i class="fa fa-pen"></i>
</button>
<form method="post" action="${pageContext.request.contextPath}/admin/categories"
style="display:inline" id="delcat-${cat.id}">
<input type="hidden" name="action" value="delete">
<input type="hidden" name="id" value="${cat.id}">
<button type="button" class="btn btn-danger btn-sm"
onclick="confirmAction('Xóa danh mục ${cat.name}?','delcat-${cat.id}')">
<i class="fa fa-trash"></i>
</button>
</form>
</div>
</td>
</tr>
</c:forEach>
</tbody>
</table>
</div>
</div>
<div class="modal-overlay" id="modalAddCat">
<div class="modal-box">
<div class="modal-header">
<h3>Thêm danh mục mới</h3>
<button class="modal-close" onclick="closeModal('modalAddCat')"> ✕ </button>
</div>
<form method="post" action="${pageContext.request.contextPath}/admin/categories">
<div class="form-group">
<label class="form-label">Tên danh mục *</label>
<input type="text" name="name" class="form-control" required placeholder="Xe số">
</div>
<div class="form-group">
<label class="form-label">Mô tả</label>
<input type="text" name="description" class="form-control" placeholder="...">
</div>
<div class="form-group">
<label class="form-label">Icon (URL ảnh hoặc FontAwesome class)</label>
<input type="text" name="icon" class="form-control" value="fa-motorcycle" placeholder="Ví dụ: fa-motorcycle hoặc https://link-anh.com/anh.png">
</div>
<button type="submit" class="btn btn-primary btn-full">Thêm danh mục</button>
</form>
</div>
</div>
<div class="modal-overlay" id="modalEditCat">
<div class="modal-box">
<div class="modal-header">
<h3>Chỉnh sửa danh mục</h3>
<button class="modal-close" onclick="closeModal('modalEditCat')"> ✕ </button>
</div>
<form method="post" action="${pageContext.request.contextPath}/admin/categories">
<input type="hidden" name="id" id="editCatId">
<div class="form-group">
<label class="form-label">Tên danh mục *</label>
<input type="text" name="name" id="editCatName" class="form-control" required>
</div>
<div class="form-group">
<label class="form-label">Mô tả</label>
<input type="text" name="description" id="editCatDesc" class="form-control">
</div>
<div class="form-group">
<label class="form-label">Icon (URL ảnh hoặc FontAwesome class)</label>
<input type="text" name="icon" id="editCatIcon" class="form-control">
</div>
<button type="submit" class="btn btn-primary btn-full">Lưu thay đổi</button>
</form>
</div>
</div>
</main>
</div>
<script>
function fillEdit(id, name, desc, icon) {
document.getElementById('editCatId').value   = id;
document.getElementById('editCatName').value = name;
document.getElementById('editCatDesc').value = desc;
document.getElementById('editCatIcon').value = icon;
openModal('modalEditCat');
}
</script>
<jsp:include page="../common/footer.jsp"/>