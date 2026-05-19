<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%-- FIX LỖI 17: Dùng header/sidebar chung thay vì sidebar inline --%>
<jsp:include page="../common/header.jsp"><jsp:param name="title" value="Quản lý bảo hiểm"/></jsp:include>

<div class="layout-sidebar">
    <jsp:include page="../common/sidebar.jsp"/>

    <main class="main-content">
        <div class="page-header">
            <h2>🛡 Quản lý gói bảo hiểm</h2>
        </div>

        <style>
            .pkg-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(280px,1fr));gap:1.5rem;margin-bottom:2rem}
            .pkg-card{background:#fff;border-radius:14px;border:1px solid var(--border);padding:1.5rem;transition:all .3s}
            .pkg-card:hover{box-shadow:0 6px 24px rgba(0,0,0,.08);transform:translateY(-2px)}
            .pkg-header{display:flex;justify-content:space-between;align-items:flex-start;margin-bottom:1rem}
            .pkg-name{font-weight:800;font-size:1.05rem}
            .pkg-active{display:inline-flex;padding:3px 10px;border-radius:50px;font-size:.72rem;font-weight:600;background:#D1FAE5;color:#065F46}
            .pkg-inactive{background:var(--border);color:var(--text-muted)}
            .pkg-desc{font-size:.85rem;color:var(--text-muted);margin-bottom:.75rem;line-height:1.5}
            .pkg-price{font-size:1.4rem;font-weight:800;color:var(--primary);margin-bottom:.75rem}
            .pkg-price span{font-size:.78rem;color:var(--text-muted);font-weight:400}
            .coverage-tags{display:flex;flex-wrap:wrap;gap:5px;margin-bottom:1rem}
            .ctag{background:var(--surface);border-radius:50px;padding:3px 10px;font-size:.75rem;color:var(--text-muted)}
            .pkg-actions{display:flex;gap:.5rem;padding-top:1rem;border-top:1px solid var(--border)}
        </style>

        <%-- Danh sách gói bảo hiểm --%>
        <div class="pkg-grid">
            <c:forEach var="pkg" items="${packages}">
                <div class="pkg-card">
                    <div class="pkg-header">
                        <div class="pkg-name">${pkg.name}</div>
                        <span class="pkg-active ${pkg.active ? '' : 'pkg-inactive'}">
                            ${pkg.active ? '● Đang bán' : '◌ Tạm dừng'}
                        </span>
                    </div>
                    <div class="pkg-desc">${pkg.description}</div>
                    <div class="pkg-price">
                        <fmt:formatNumber value="${pkg.pricePerDay}" pattern="#,##0"/>đ
                        <span>/ ngày</span>
                    </div>
                    <div class="coverage-tags">
                        <c:forTokens var="item" items="${pkg.coverageDetails}" delims="|">
                            <span class="ctag">${item}</span>
                        </c:forTokens>
                    </div>
                    <div class="pkg-actions">
                        <button class="btn btn-info btn-sm"
                                onclick="openEditModal(${pkg.id},'${pkg.name}','${pkg.description}',${pkg.pricePerDay},'${pkg.coverageDetails}',${pkg.active})">
                            ✏ Sửa
                        </button>
                        <c:choose>
                            <c:when test="${pkg.active}">
                                <form method="post" action="${pageContext.request.contextPath}/admin/insurance" style="display:inline">
                                    <input type="hidden" name="action" value="toggle">
                                    <input type="hidden" name="id" value="${pkg.id}">
                                    <input type="hidden" name="active" value="false">
                                    <button type="submit" class="btn btn-warning btn-sm">⏸ Tạm dừng</button>
                                </form>
                            </c:when>
                            <c:otherwise>
                                <form method="post" action="${pageContext.request.contextPath}/admin/insurance" style="display:inline">
                                    <input type="hidden" name="action" value="toggle">
                                    <input type="hidden" name="id" value="${pkg.id}">
                                    <input type="hidden" name="active" value="true">
                                    <button type="submit" class="btn btn-success btn-sm">▶ Kích hoạt</button>
                                </form>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </c:forEach>
        </div>

        <%-- Form thêm gói mới --%>
        <div class="card">
            <div class="card-header">➕ Thêm gói bảo hiểm mới</div>
            <div class="card-body">
                <form method="post" action="${pageContext.request.contextPath}/admin/insurance">
                    <input type="hidden" name="action" value="add">
                    <div class="grid-2">
                        <div class="form-group">
                            <label class="form-label">Tên gói *</label>
                            <input type="text" name="name" required
                                   placeholder="Vd: Cơ bản, Nâng cao, Toàn diện" class="form-control">
                        </div>
                        <div class="form-group">
                            <label class="form-label">Giá / ngày (đ) *</label>
                            <input type="number" name="pricePerDay" required
                                   placeholder="30000" min="0" class="form-control">
                        </div>
                        <div class="form-group">
                            <label class="form-label">Mô tả ngắn</label>
                            <input type="text" name="description"
                                   placeholder="Mô tả ngắn gọn về gói bảo hiểm" class="form-control">
                        </div>
                        <div class="form-group">
                            <label class="form-label">Quyền lợi (phân cách bằng dấu |)</label>
                            <input type="text" name="coverageDetails"
                                   placeholder="Bồi thường hỏng hóc|Hỗ trợ tai nạn|Cứu hộ 24/7" class="form-control">
                        </div>
                    </div>
                    <button type="submit" class="btn btn-primary">Thêm gói bảo hiểm</button>
                </form>
            </div>
        </div>
    </main>
</div>

<%-- Modal Sửa gói bảo hiểm --%>
<div class="modal-overlay" id="editModal">
    <div class="modal-box">
        <div class="modal-header">
            <h3>✏ Chỉnh sửa gói bảo hiểm</h3>
            <button class="modal-close" onclick="closeModal('editModal')">✕</button>
        </div>
        <form method="post" action="${pageContext.request.contextPath}/admin/insurance">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="id" id="editId">
            <div style="display:flex;flex-direction:column;gap:1rem">
                <div class="form-group">
                    <label class="form-label">Tên gói *</label>
                    <input type="text" name="name" id="editName" required class="form-control">
                </div>
                <div class="form-group">
                    <label class="form-label">Giá / ngày (đ) *</label>
                    <input type="number" name="pricePerDay" id="editPrice" required class="form-control">
                </div>
                <div class="form-group">
                    <label class="form-label">Mô tả</label>
                    <input type="text" name="description" id="editDesc" class="form-control">
                </div>
                <div class="form-group">
                    <label class="form-label">Quyền lợi (phân cách |)</label>
                    <textarea name="coverageDetails" id="editCoverage" rows="3" class="form-control"></textarea>
                </div>
                <div class="form-group">
                    <label class="form-label">Trạng thái</label>
                    <select name="isActive" id="editActive" class="form-control">
                        <option value="1">● Đang bán</option>
                        <option value="0">◌ Tạm dừng</option>
                    </select>
                </div>
            </div>
            <div style="display:flex;gap:.75rem;justify-content:flex-end;margin-top:1.5rem">
                <button type="button" class="btn btn-secondary" onclick="closeModal('editModal')">Hủy</button>
                <button type="submit" class="btn btn-primary">Lưu thay đổi</button>
            </div>
        </form>
    </div>
</div>

<script>
function openEditModal(id, name, desc, price, coverage, active) {
    document.getElementById('editId').value       = id;
    document.getElementById('editName').value     = name;
    document.getElementById('editDesc').value     = desc;
    document.getElementById('editPrice').value    = price;
    document.getElementById('editCoverage').value = coverage;
    document.getElementById('editActive').value   = active ? '1' : '0';
    openModal('editModal');
}
</script>

<jsp:include page="../common/footer.jsp"/>
