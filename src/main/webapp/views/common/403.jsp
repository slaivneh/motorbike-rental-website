<%-- 403.jsp --%>
<%@ page contentType="text/html;charset=UTF-8" %>
<jsp:include page="header.jsp"><jsp:param name="title" value="403 Không có quyền"/></jsp:include>
<div style="text-align:center;padding:6rem 2rem">
    <div style="font-size:6rem;font-weight:800;color:var(--primary);font-family:'Lexend',sans-serif">403</div>
    <h2 style="margin:.5rem 0 1rem">Bạn không có quyền truy cập</h2>
    <p class="text-muted">Trang này yêu cầu quyền cao hơn tài khoản hiện tại của bạn.</p>
    <div style="display:flex;gap:1rem;justify-content:center;margin-top:2rem">
        <a href="${pageContext.request.contextPath}/home" class="btn btn-primary">
            <i class="fa fa-home"></i> Về trang chủ
        </a>
        <a href="${pageContext.request.contextPath}/logout" class="btn btn-secondary">Đăng xuất</a>
    </div>
</div>
<jsp:include page="footer.jsp"/>
