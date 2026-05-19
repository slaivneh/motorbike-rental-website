<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html><html lang="vi"><head>
        <meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
        <title>Tour da dat - BikeRental</title>
        <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800&family=Fraunces:wght@700&display=swap" rel="stylesheet">
        <style>
            *{
                box-sizing:border-box;
                margin:0;
                padding:0
            }
            :root{
                --accent:#e84d1c;
                --black:#0f0f0f;
                --gray-50:#f9fafb;
                --gray-100:#f3f4f6;
                --gray-200:#e5e7eb;
                --gray-400:#9ca3af;
                --gray-600:#4b5563
            }
            body{
                font-family:'Plus Jakarta Sans',sans-serif;
                background:var(--gray-50);
                min-height:100vh
            }
            .navbar{
                background:#fff;
                border-bottom:1px solid var(--gray-200);
                height:70px;
                padding:0 5%;
                display:flex;
                align-items:center;
                justify-content:space-between;
                position:sticky;
                top:0;
                z-index:100
            }
            .logo{
                font-family:'Fraunces',serif;
                font-size:1.4rem;
                font-weight:700;
                text-decoration:none;
                color:var(--black);
                display:flex;
                align-items:center;
                gap:8px
            }
            .logo span{
                color:var(--accent)
            }
            .logo-icon{
                width:32px;
                height:32px;
                background:var(--accent);
                border-radius:8px;
                display:flex;
                align-items:center;
                justify-content:center;
                color:#fff
            }
            .nav-links{
                display:flex;
                gap:1.5rem;
                align-items:center
            }
            .nav-links a{
                text-decoration:none;
                color:var(--gray-600);
                font-size:.875rem;
                font-weight:500
            }
            .nav-links a:hover{
                color:var(--accent)
            }
            .container{
                max-width:860px;
                margin:2rem auto;
                padding:0 1.5rem
            }
            .page-title{
                font-family:'Fraunces',serif;
                font-size:1.8rem;
                font-weight:700;
                margin-bottom:.4rem
            }
            .page-sub{
                color:var(--gray-400);
                font-size:.875rem;
                margin-bottom:2rem
            }
            .alert-success{
                padding:12px 16px;
                border-radius:10px;
                background:#f0fdf4;
                border:1px solid #bbf7d0;
                color:#16a34a;
                font-size:.875rem;
                margin-bottom:1.5rem
            }
            .tour-card{
                background:#fff;
                border-radius:14px;
                border:1px solid var(--gray-100);
                margin-bottom:1rem;
                padding:1.5rem;
                display:grid;
                grid-template-columns:auto 1fr 1fr auto;
                gap:1rem;
                align-items:center;
                transition:box-shadow .2s
            }
            .tour-card:hover{
                box-shadow:0 4px 20px rgba(0,0,0,.07)
            }
            .tour-emoji{
                font-size:2.5rem
            }
            .tour-name{
                font-weight:700;
                font-size:1rem;
                margin-bottom:3px
            }
            .tour-id{
                font-size:.75rem;
                color:var(--gray-400)
            }
            .tour-date{
                font-size:.875rem;
                color:var(--gray-600)
            }
            .tour-price strong{
                font-size:1.2rem;
                font-weight:800;
                color:var(--accent)
            }
            .tour-people{
                font-size:.8rem;
                color:var(--gray-400)
            }
            .status-badge{
                display:inline-flex;
                padding:5px 12px;
                border-radius:50px;
                font-size:.75rem;
                font-weight:600
            }
            .s-pending{
                background:#fef9c3;
                color:#ca8a04
            }
            .s-confirmed{
                background:#dbeafe;
                color:#2563eb
            }
            .s-completed{
                background:#f0fdf4;
                color:#16a34a
            }
            .s-cancelled{
                background:#fef2f2;
                color:#dc2626
            }
            .empty{
                text-align:center;
                padding:4rem;
                color:var(--gray-400)
            }
        </style></head><body>
        <%-- NAVBAR --%>
        <jsp:include page="../common/header.jsp" />
        <div class="container">
            <div class="page-title">&#x1F5FA; Tour đã đặt</div>
            <div class="page-sub">Lịch sử đặt tour xe máy của <strong>${sessionScope.loggedUser.fullName}</strong></div>
            <c:if test="${not empty param.booked}">
                <div class="alert-success">&#x2705; Đặt tour thành công! Chúng tôi sẽ liên hệ xác nhận trong vòng 24h.</div>
            </c:if>
            <c:forEach var="b" items="${tourBookings}">
                <div class="tour-card">
                    <div class="tour-emoji">&#x1F3CD;</div>
                    <div>
                        <div class="tour-name">${b.tourName}</div>
                        <div class="tour-id">#${b.id} &bull; ${b.contactName}</div>
                    </div>
                    <div class="tour-date">&#x1F4C5; ${b.tourDate}<br><span class="tour-people">${b.numberOfPeople} người</span></div>
                    <div class="tour-price"><strong><fmt:formatNumber value="${b.totalPrice}" pattern="#,##0"/>d</strong></div>
                    <span class="status-badge s-${b.status}">
                        <c:choose>
                            <c:when test="${b.status=='pending'}">&#x23F3; Chờ xác nhận</c:when>
                            <c:when test="${b.status=='confirmed'}">&#x2705; Đã xác nhận</c:when>
                            <c:when test="${b.status=='completed'}">&#x1F3C6; Hoàn thành</c:when>
                            <c:otherwise>&#x274C; Đã hủy</c:otherwise>
                        </c:choose>
                    </span>
                </div>
            </c:forEach>
            <c:if test="${empty tourBookings}">
                <div class="empty">&#x1F60A; Bạn chưa đặt tour nào. <a href="${pageContext.request.contextPath}/tours" style="color:var(--accent);font-weight:600">Khám phá tour ngay</a></div>
            </c:if>
        </div>
    </body></html>
