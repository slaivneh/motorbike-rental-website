<%-- 404.jsp --%>
<%@ page contentType="text/html;charset=UTF-8" %>
<jsp:include page="header.jsp"><jsp:param name="title" value="404 Không tìm thấy"/></jsp:include>
<div style="text-align:center;padding:6rem 2rem">
    <div style="font-size:6rem;font-weight:800;color:var(--text-muted);font-family:'Lexend',sans-serif">404</div>
    <h2>Trang không tồn tại</h2>
    <p class="text-muted mt-1">Đường dẫn bạn truy cập không tồn tại hoặc đã bị xóa.</p>
    <a href="${pageContext.request.contextPath}/home" class="btn btn-primary mt-3">
        <i class="fa fa-home"></i> Về trang chủ
    </a>
</div>
<jsp:include page="footer.jsp"/>
