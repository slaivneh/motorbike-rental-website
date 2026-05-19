<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
        <title>Bảo hiểm xe - BikeRental</title>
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
                --gray-600:#4b5563;
                --gold:#f59e0b;
                --green:#16a34a
            }
            body{
                font-family:'Plus Jakarta Sans',sans-serif;
                background:var(--gray-50);
                min-height:100vh;
                padding:0
            }
            .navbar{
                background:#fff;
                border-bottom:1px solid var(--gray-200);
                padding:0 5%;
                height:70px;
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
                color:var(--black);
                text-decoration:none;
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
            .nav-right a{
                text-decoration:none;
                color:var(--gray-600);
                font-size:.875rem;
                margin-left:1.5rem
            }
            .nav-right a:hover{
                color:var(--accent)
            }

            .container{
                max-width:860px;
                margin:2.5rem auto;
                padding:0 1.5rem
            }
            .page-header{
                margin-bottom:2rem
            }
            .back-link{
                font-size:.85rem;
                color:var(--accent);
                text-decoration:none;
                display:inline-flex;
                align-items:center;
                gap:6px;
                margin-bottom:1rem
            }
            .back-link:hover{
                text-decoration:underline
            }
            .page-header h1{
                font-family:'Fraunces',serif;
                font-size:1.8rem;
                font-weight:700;
                margin-bottom:.4rem
            }
            .page-header p{
                color:var(--gray-600);
                font-size:.95rem
            }

            /* Booking summary */
            .booking-summary{
                background:#fff;
                border-radius:16px;
                border:1px solid var(--gray-200);
                padding:1.25rem 1.5rem;
                display:flex;
                align-items:center;
                justify-content:space-between;
                margin-bottom:2rem;
                flex-wrap:wrap;
                gap:1rem
            }
            .bs-left{
                display:flex;
                align-items:center;
                gap:14px
            }
            .bs-icon{
                font-size:2.2rem
            }
            .bs-bike{
                font-weight:700;
                font-size:1rem
            }
            .bs-dates{
                font-size:.8rem;
                color:var(--gray-400);
                margin-top:2px
            }
            .bs-price strong{
                font-size:1.3rem;
                font-weight:800;
                color:var(--accent)
            }
            .bs-price span{
                font-size:.78rem;
                color:var(--gray-400)
            }
            .bs-status{
                display:inline-flex;
                padding:4px 12px;
                border-radius:50px;
                font-size:.75rem;
                font-weight:600;
                background:#fef9c3;
                color:#ca8a04
            }

            /* Error */
            .alert-err{
                padding:12px 16px;
                border-radius:10px;
                background:#fef2f2;
                border:1px solid #fecaca;
                color:#dc2626;
                font-size:.875rem;
                margin-bottom:1.5rem
            }

            /* Insurance packages */
            .ins-grid{
                display:grid;
                grid-template-columns:repeat(auto-fill,minmax(240px,1fr));
                gap:1.25rem;
                margin-bottom:2rem
            }

            /* "Không bảo hiểm" card */
            .ins-card{
                background:#fff;
                border-radius:16px;
                border:2px solid var(--gray-200);
                padding:1.5rem;
                cursor:pointer;
                transition:all .25s;
                position:relative
            }
            .ins-card:hover{
                border-color:var(--accent);
                box-shadow:0 6px 24px rgba(232,77,28,.1)
            }
            .ins-card.selected{
                border-color:var(--accent);
                background:#fff9f7;
                box-shadow:0 6px 24px rgba(232,77,28,.12)
            }
            .ins-card.none-card{
                border-style:dashed
            }
            .ins-card input[type=radio]{
                display:none
            }
            .selected-badge{
                display:none;
                position:absolute;
                top:12px;
                right:12px;
                background:var(--accent);
                color:#fff;
                border-radius:50%;
                width:22px;
                height:22px;
                align-items:center;
                justify-content:center;
                font-size:.8rem;
                font-weight:700
            }
            .ins-card.selected .selected-badge{
                display:flex
            }

            .ins-tier{
                display:inline-block;
                font-size:.7rem;
                font-weight:700;
                text-transform:uppercase;
                letter-spacing:.5px;
                padding:3px 10px;
                border-radius:50px;
                margin-bottom:.75rem
            }
            .tier-none{
                background:var(--gray-100);
                color:var(--gray-400)
            }
            .tier-basic{
                background:#dbeafe;
                color:#1d4ed8
            }
            .tier-standard{
                background:#fef9c3;
                color:#b45309
            }
            .tier-premium{
                background:#f0fdf4;
                color:#15803d
            }

            .ins-name{
                font-weight:800;
                font-size:1.05rem;
                margin-bottom:.4rem
            }
            .ins-desc{
                font-size:.82rem;
                color:var(--gray-600);
                margin-bottom:1rem;
                line-height:1.5
            }
            .ins-price{
                display:flex;
                align-items:baseline;
                gap:4px;
                margin-bottom:1rem
            }
            .ins-price strong{
                font-size:1.35rem;
                font-weight:800;
                color:var(--accent)
            }
            .ins-price span{
                font-size:.78rem;
                color:var(--gray-400)
            }
            .ins-price .free{
                font-size:1.1rem;
                font-weight:700;
                color:var(--gray-400)
            }

            .coverage-list{
                list-style:none;
                display:flex;
                flex-direction:column;
                gap:5px
            }
            .coverage-list li{
                font-size:.8rem;
                color:var(--gray-600);
                display:flex;
                align-items:center;
                gap:6px
            }
            .coverage-list li::before{
                content:'✓';
                color:var(--green);
                font-weight:700;
                flex-shrink:0
            }
            .coverage-list li.no::before{
                content:'✗';
                color:var(--gray-400)
            }

            /* Price summary */
            .price-summary{
                background:#fff;
                border-radius:16px;
                border:1px solid var(--gray-200);
                padding:1.5rem;
                margin-bottom:1.5rem
            }
            .price-summary h3{
                font-weight:700;
                font-size:1rem;
                margin-bottom:1rem
            }
            .pr{
                display:flex;
                justify-content:space-between;
                font-size:.875rem;
                color:var(--gray-600);
                margin-bottom:.6rem
            }
            .pr.total{
                font-weight:800;
                font-size:1.05rem;
                color:var(--black);
                padding-top:.75rem;
                border-top:1px solid var(--gray-200);
                margin-top:.25rem
            }
            .pr.total span:last-child{
                color:var(--accent)
            }

            .btn-confirm{
                width:100%;
                padding:14px;
                background:var(--accent);
                border:none;
                border-radius:12px;
                color:#fff;
                font-weight:700;
                font-size:1rem;
                cursor:pointer;
                font-family:inherit;
                transition:all .2s
            }
            .btn-confirm:hover{
                background:#c43d13;
                transform:translateY(-1px)
            }
            .btn-skip{
                width:100%;
                padding:12px;
                background:transparent;
                border:1.5px solid var(--gray-200);
                border-radius:12px;
                color:var(--gray-600);
                font-weight:600;
                font-size:.9rem;
                cursor:pointer;
                font-family:inherit;
                margin-top:.75rem;
                text-decoration:none;
                display:block;
                text-align:center;
                transition:all .2s
            }
            .btn-skip:hover{
                border-color:var(--gray-400);
                color:var(--black)
            }
        </style>
    </head>
    <body>

        <%-- NAVBAR --%>
        <jsp:include page="../common/header.jsp" />

        <div class="container">
            <div class="page-header">
                <a href="${pageContext.request.contextPath}/user/rental-history" class="back-link">← Quay lại lịch sử thuê</a>
                <h1>🛡 Bảo hiểm xe máy</h1>
                <p>Bảo vệ hành trình của bạn với các gói bảo hiểm hỏng hóc từ BikeRental</p>
            </div>

            <!-- Booking summary -->
            <div class="booking-summary">
                <div class="bs-left">
                    <div class="bs-icon">🏍️</div>
                    <div>
                        <div class="bs-bike">${booking.motorbikeName}</div>
                        <div class="bs-dates">📅 ${booking.startDate} → ${booking.endDate}</div>
                    </div>
                </div>
                <div style="display:flex;align-items:center;gap:1.5rem;flex-wrap:wrap">
                    <span class="bs-status">⏳ Chờ duyệt</span>
                    <div class="bs-price">
                        <strong><fmt:formatNumber value="${booking.totalPrice}" pattern="#,##0"/>đ</strong>
                        <span>tổng đơn hiện tại</span>
                    </div>
                </div>
            </div>

            <c:if test="${not empty error}">
                <div class="alert-err">⚠ ${error}</div>
            </c:if>

            <form method="post" action="${pageContext.request.contextPath}/user/insurance" id="insForm">
                <input type="hidden" name="bookingId" value="${booking.id}">

                <div class="ins-grid">

                    <!-- Không mua bảo hiểm -->
                    <label class="ins-card none-card ${empty booking.insuranceId ? 'selected' : ''}">
                        <input type="radio" name="insuranceId" value="0" ${empty booking.insuranceId ? 'checked' : ''} onchange="calcTotal(0, 0)">
                        <div class="selected-badge">✓</div>
                        <div class="ins-tier tier-none">Không bảo hiểm</div>
                        <div class="ins-name">Không mua</div>
                        <div class="ins-desc">Bạn tự chịu toàn bộ chi phí nếu xe bị hỏng hóc hoặc tai nạn.</div>
                        <div class="ins-price"><span class="free">Miễn phí</span></div>
                        <ul class="coverage-list">
                            <li class="no">Không bồi thường hỏng hóc</li>
                            <li class="no">Không hỗ trợ tai nạn</li>
                            <li class="no">Tự trả toàn bộ chi phí sửa chữa</li>
                        </ul>
                    </label>

                    <!-- Các gói bảo hiểm từ DB -->
                    <c:forEach var="ins" items="${insurancePackages}">
                        <label class="ins-card ${not empty booking.insuranceId and booking.insuranceId == ins.id ? 'selected' : ''}"
                               onclick="calcTotal(${ins.id}, ${ins.pricePerDay})">
                            <input type="radio" name="insuranceId" value="${ins.id}"
                                   ${not empty booking.insuranceId and booking.insuranceId == ins.id ? 'checked' : ''}
                                   onchange="calcTotal(${ins.id}, ${ins.pricePerDay})">
                            <div class="selected-badge">✓</div>
                            <div class="ins-tier
                                 <c:choose>
                                     <c:when test="${ins.pricePerDay <= 25000}">tier-basic</c:when>
                                     <c:when test="${ins.pricePerDay <= 40000}">tier-standard</c:when>
                                     <c:otherwise>tier-premium</c:otherwise>
                                 </c:choose>
                                 ">${ins.name}</div>
                            <div class="ins-name">${ins.name}</div>
                            <div class="ins-desc">${ins.description}</div>
                            <div class="ins-price">
                                <strong><fmt:formatNumber value="${ins.pricePerDay}" pattern="#,##0"/>đ</strong>
                                <span>/ ngày</span>
                            </div>
                            <ul class="coverage-list">
                                <c:forTokens var="item" items="${ins.coverageDetails}" delims="|">
                                    <li>${item}</li>
                                    </c:forTokens>
                            </ul>
                        </label>
                    </c:forEach>

                </div><!-- end ins-grid -->

                <!-- Price summary -->
                <div class="price-summary">
                    <h3>📊 Tóm tắt chi phí</h3>
                    <div class="pr">
                        <span>Thuê xe (<c:out value="${days}"/> ngày)</span>
                        <span id="bikeCostDisplay"><fmt:formatNumber value="${bikeCost}" pattern="#,##0"/>đ</span>
                    </div>
                    <div class="pr">
                        <span>Phí bảo hiểm</span>
                        <span id="insCostDisplay"><c:choose>
                                <c:when test="${not empty booking.insuranceCost}"><fmt:formatNumber value="${booking.insuranceCost}" pattern="#,##0"/>đ</c:when>
                                <c:otherwise>0đ</c:otherwise>
                            </c:choose></span>
                    </div>
                    <div class="pr total">
                        <span>Tổng cộng</span>
                        <span id="totalDisplay"><fmt:formatNumber value="${booking.totalPrice}" pattern="#,##0"/>đ</span>
                    </div>
                </div>

                <button type="submit" class="btn-confirm">💾 Xác nhận lựa chọn bảo hiểm</button>
                <a href="${pageContext.request.contextPath}/user/rental-history" class="btn-skip">Bỏ qua, quay lại lịch sử</a>
            </form>
        </div>

        <script>
        // Tính từ server
            const days = ${days};
            const bikeCost = ${bikeCost};

            function fmt(n) {
                return new Intl.NumberFormat('vi-VN').format(Math.round(n)) + 'đ';
            }

            function calcTotal(insId, pricePerDay) {
                const insCost = pricePerDay * days;
                const total = bikeCost + insCost;
                document.getElementById('insCostDisplay').textContent = fmt(insCost);
                document.getElementById('totalDisplay').textContent = fmt(total);

                // highlight selected card
                document.querySelectorAll('.ins-card').forEach(c => c.classList.remove('selected'));
                const radio = document.querySelector('input[name="insuranceId"][value="' + insId + '"]');
                if (radio)
                    radio.closest('.ins-card').classList.add('selected');
            }

        // Init
            const checkedRadio = document.querySelector('input[name="insuranceId"]:checked');
            if (checkedRadio)
                calcTotal(
                        parseInt(checkedRadio.value),
                        parseFloat(checkedRadio.closest('.ins-card').dataset.ppd || 0)
                        );
        </script>
    </body>
</html>
