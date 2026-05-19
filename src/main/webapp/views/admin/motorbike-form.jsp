<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="../common/header.jsp">
    <jsp:param name="title" value="${bike != null ? 'Sửa xe' : 'Thêm xe mới'}"/>
</jsp:include>

<div class="layout-sidebar">
    <jsp:include page="../common/sidebar.jsp"/>
    <main class="main-content">
        <div class="page-header">
            <div>
                <h2>${bike != null ? 'Chỉnh sửa xe' : 'Thêm xe mới'}</h2>
                <div class="breadcrumb">
                    <a href="${pageContext.request.contextPath}/admin/motorbikes">Quản lý xe</a> ›
                    ${bike != null ? bike.name : 'Thêm mới'}
                </div>
            </div>
            <a href="${pageContext.request.contextPath}/admin/motorbikes" class="btn btn-secondary">
                <i class="fa fa-arrow-left"></i> Quay lại
            </a>
        </div>

        <div class="card" style="max-width:800px">
            <div class="card-header">${bike != null ? 'Thông tin xe' : 'Điền thông tin xe mới'}</div>
            <div class="card-body">
                <form method="post" enctype="multipart/form-data" action="${pageContext.request.contextPath}/admin/motorbikes">
                    <c:if test="${bike != null}">
                        <input type="hidden" name="id" value="${bike.id}">
                    </c:if>

                    <div class="grid-2">
                        <div class="form-group">
                            <label class="form-label">Tên xe *</label>
                            <input type="text" name="name" class="form-control"
                                   value="${bike.name}" required placeholder="Honda Wave Alpha 110">
                        </div>
                        <div class="form-group">
                            <label class="form-label">Danh mục *</label>
                            <select name="categoryId" class="form-control" required>
                                <option value="">-- Chọn danh mục --</option>
                                <c:forEach var="cat" items="${categories}">
                                    <option value="${cat.id}" ${bike.categoryId == cat.id ? 'selected' : ''}>${cat.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Hãng xe *</label>
                            <input type="text" name="brand" class="form-control"
                                   value="${bike.brand}" required placeholder="Honda">
                        </div>
                        <div class="form-group">
                            <label class="form-label">Model *</label>
                            <input type="text" name="model" class="form-control"
                                   value="${bike.model}" required placeholder="Wave Alpha">
                        </div>
                        <div class="form-group">
                            <label class="form-label">Năm sản xuất *</label>
                            <input type="number" name="year" class="form-control"
                                   value="${bike.year != 0 ? bike.year : 2024}"
                                   min="2000" max="2030" required>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Biển số xe *</label>
                            <input type="text" name="licensePlate" class="form-control"
                                   value="${bike.licensePlate}" required placeholder="29B1-12345">
                        </div>
                        <div class="form-group">
                            <label class="form-label">Giá thuê / ngày (₫) *</label>
                            <input type="number" name="pricePerDay" class="form-control"
                                   value="${bike.pricePerDay}" required min="1" step="1000">
                        </div>
                        <div class="form-group">
                            <label class="form-label">Dung tích (cc)</label>
                            <input type="number" name="engineCc" class="form-control"
                                   value="${bike.engineCc}" placeholder="110">
                        </div>
                        <div class="form-group">
                            <label class="form-label">Loại nhiên liệu</label>
                            <select name="fuelType" class="form-control">
                                <option value="gasoline" ${bike.fuelType=='gasoline' || bike.fuelType==null?'selected':''}>⛽ Xăng</option>
                                <option value="electric" ${bike.fuelType=='electric'?'selected':''}>⚡ Điện</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Trạng thái</label>
                            <select name="status" class="form-control">
                                <option value="available"   ${bike.status=='available'||bike.status==null?'selected':''}>Còn xe</option>
                                <option value="rented"      ${bike.status=='rented'?'selected':''}>Đang thuê</option>
                                <option value="maintenance" ${bike.status=='maintenance'?'selected':''}>Bảo dưỡng</option>
                            </select>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Ảnh xe</label>

                        <%-- Preview ảnh hiện tại --%>
                        <div id="imgPreviewBox" style="margin-bottom:.75rem;${empty bike.imageUrl ? 'display:none' : ''}">
                          <img id="imgPreview"
                               src="${not empty bike.imageUrl ? bike.imageUrl : ''}"
                               alt="Preview"
                               style="max-width:240px;max-height:160px;border-radius:10px;border:1px solid #e5e7eb;object-fit:cover">
                        </div>

                        <%-- Tab chọn cách nhập --%>
                        <div style="display:flex;gap:.5rem;margin-bottom:.6rem">
                          <button type="button" id="tabFile" onclick="switchTab('file')"
                            style="padding:6px 14px;border-radius:6px;border:1.5px solid #e84d1c;background:#fff3ef;color:#e84d1c;font-weight:700;cursor:pointer;font-size:.8rem;font-family:inherit">
                            ⬆ Upload file
                          </button>
                          <button type="button" id="tabUrl" onclick="switchTab('url')"
                            style="padding:6px 14px;border-radius:6px;border:1.5px solid #e5e7eb;background:#fff;color:#6b7280;font-weight:600;cursor:pointer;font-size:.8rem;font-family:inherit">
                            🔗 Nhập URL
                          </button>
                        </div>

                        <%-- Upload file --%>
                        <div id="panelFile">
                          <input type="file" name="imageFile" id="imageFile"
                                 accept="image/*"
                                 onchange="previewFile(this)"
                                 style="width:100%;padding:8px 12px;border:1.5px dashed #e5e7eb;border-radius:8px;font-family:inherit;font-size:.875rem;cursor:pointer;background:#fafafa">
                          <div style="font-size:.72rem;color:#9ca3af;margin-top:4px">JPG, PNG, WEBP — tối đa 5MB</div>
                        </div>

                        <%-- Nhập URL --%>
                        <div id="panelUrl" style="display:none">
                          <input type="url" name="imageUrl" id="imageUrl"
                                 class="form-control"
                                 value="${bike.imageUrl}"
                                 placeholder="https://example.com/image.jpg"
                                 oninput="previewUrl(this.value)">
                        </div>
                    </div>

                    <script>
                    function switchTab(tab) {
                        const isFile = tab === 'file';
                        document.getElementById('panelFile').style.display = isFile ? '' : 'none';
                        document.getElementById('panelUrl').style.display  = isFile ? 'none' : '';
                        const tF = document.getElementById('tabFile'), tU = document.getElementById('tabUrl');
                        tF.style.background    = isFile ? '#fff3ef' : '#fff';
                        tF.style.borderColor   = isFile ? '#e84d1c' : '#e5e7eb';
                        tF.style.color         = isFile ? '#e84d1c' : '#6b7280';
                        tU.style.background    = isFile ? '#fff'    : '#fff3ef';
                        tU.style.borderColor   = isFile ? '#e5e7eb' : '#e84d1c';
                        tU.style.color         = isFile ? '#6b7280' : '#e84d1c';
                    }
                    function previewFile(input) {
                        const file = input.files[0];
                        if (!file) return;
                        const reader = new FileReader();
                        reader.onload = e => { showPreview(e.target.result); };
                        reader.readAsDataURL(file);
                    }
                    function previewUrl(url) {
                        if (url.startsWith('http')) showPreview(url);
                    }
                    function showPreview(src) {
                        const box = document.getElementById('imgPreviewBox');
                        const img = document.getElementById('imgPreview');
                        img.src = src; box.style.display = '';
                    }
                    // Neu dang edit va co san imageUrl → hien tab URL
                    (function(){
                        const url = document.getElementById('imageUrl');
                        if (url && url.value) switchTab('url');
                    })();
                    </script>
                    <div class="form-group">
                        <label class="form-label">Mô tả</label>
                        <textarea name="description" class="form-control" rows="3">${bike.description}</textarea>
                    </div>

                    <div style="display:flex;gap:1rem">
                        <button type="submit" class="btn btn-primary">
                            <i class="fa fa-save"></i>
                            ${bike != null ? 'Cập nhật xe' : 'Thêm xe'}
                        </button>
                        <a href="${pageContext.request.contextPath}/admin/motorbikes" class="btn btn-secondary">Hủy</a>
                    </div>
                </form>
            </div>
        </div>
    </main>
</div>
<jsp:include page="../common/footer.jsp"/>
