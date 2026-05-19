<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="../common/header.jsp">
    <jsp:param name="title" value="Cài đặt hệ thống"/>
</jsp:include>

<div class="layout-sidebar">
    <jsp:include page="../common/sidebar.jsp"/>
    <main class="main-content">
        <div class="page-header"><h2>⚙️ Cài đặt trang chủ</h2></div>

        <c:if test="${param.saved == '1'}">
            <div class="alert alert-success">✅ Đã lưu thành công!</div>
        </c:if>

        <div class="card" style="max-width:600px">
            <div class="card-body">
                <form method="post" action="${pageContext.request.contextPath}/admin/settings">
                    <div class="form-group">
                        <label class="form-label">URL ảnh hero trang chủ</label>
                        <c:if test="${not empty heroImageUrl}">
                            <img src="${heroImageUrl}"
                                 style="width:100%;height:180px;object-fit:cover;border-radius:10px;margin-bottom:.75rem;display:block"
                                 id="preview" alt="preview">
                        </c:if>
                        <c:if test="${empty heroImageUrl}">
                            <img id="preview" style="display:none;width:100%;height:180px;object-fit:cover;border-radius:10px;margin-bottom:.75rem" alt="preview">
                        </c:if>
                        <input type="url" name="heroImageUrl" class="form-control"
                               value="${heroImageUrl}"
                               placeholder="https://example.com/image.jpg"
                               oninput="const i=document.getElementById('preview');i.src=this.value;i.style.display=this.value?'block':'none'">
                        <small class="text-muted">Dán URL ảnh muốn hiển thị ở banner trang chủ</small>
                    </div>
                    <button type="submit" class="btn btn-primary">Lưu thay đổi</button>
                </form>
            </div>
        </div>
    </main>
</div>
<jsp:include page="../common/footer.jsp"/>