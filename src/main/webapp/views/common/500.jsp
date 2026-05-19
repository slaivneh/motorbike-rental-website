<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
    <title>500 | BikeRental</title>
    <link href="https://fonts.googleapis.com/css2?family=Lexend:wght@700;800&family=DM+Sans:wght@400;500&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div style="text-align:center;padding:6rem 2rem;min-height:100vh;background:var(--surface)">
    <div style="font-size:6rem;font-weight:800;color:var(--danger);font-family:'Lexend',sans-serif">500</div>
    <h2 style="margin:.5rem 0 1rem">Lỗi hệ thống</h2>
    <p style="color:var(--text-muted)">Đã xảy ra lỗi không mong muốn. Vui lòng thử lại sau.</p>
    <c:if test="${not empty pageContext.errorData.throwable}">
        <details style="margin-top:1.5rem;text-align:left;max-width:600px;margin-inline:auto;
                        background:#fff;padding:1rem;border-radius:10px;font-family:monospace;font-size:.8rem">
            <summary style="cursor:pointer;font-weight:600">Chi tiết lỗi (developer)</summary>
            ${pageContext.errorData.throwable.message}
        </details>
    </c:if>
    <a href="${pageContext.request.contextPath}/home" class="btn btn-primary mt-3" style="margin-top:2rem;display:inline-flex">
        <i class="fa fa-home"></i> Về trang chủ
    </a>
</div>
</body>
</html>
