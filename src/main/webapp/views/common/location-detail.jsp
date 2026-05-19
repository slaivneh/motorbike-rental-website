<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
    <title>${location.name} - BikeRental</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Fraunces:ital,wght@0,700;1,400&display=swap" rel="stylesheet">
    <style>
        *{box-sizing:border-box;margin:0;padding:0}
        :root{--accent:#e84d1c;--black:#0f0f0f;--gray-50:#f9fafb;--gray-100:#f3f4f6;--gray-200:#e5e7eb;--gray-400:#9ca3af;--gray-600:#4b5563;--radius:14px;--shadow:0 4px 24px rgba(0,0,0,.08)}
        body{font-family:'Plus Jakarta Sans',sans-serif;background:#fff;color:var(--black)}
        /* NAV */
        .navbar{position:sticky;top:0;z-index:100;background:rgba(255,255,255,.96);backdrop-filter:blur(20px);border-bottom:1px solid var(--gray-200);padding:0 5%;height:70px;display:flex;align-items:center;justify-content:space-between}
        .logo{font-family:'Fraunces',serif;font-size:1.4rem;font-weight:700;color:var(--black);text-decoration:none;display:flex;align-items:center;gap:8px}
        .logo-icon{width:32px;height:32px;background:var(--accent);border-radius:8px;display:flex;align-items:center;justify-content:center;color:#fff}
        .logo span{color:var(--accent)}
        .nav-links{display:flex;gap:1.5rem;align-items:center}
        .nav-links a{text-decoration:none;color:var(--gray-600);font-size:.875rem;font-weight:500;transition:color .2s}
        .nav-links a:hover{color:var(--accent)}
        .btn-book{padding:8px 18px;background:var(--accent);color:#fff;border-radius:50px;text-decoration:none;font-size:.85rem;font-weight:700}
        /* HERO */
        .hero{background:linear-gradient(135deg,#0f0f0f,#1a1a1a);color:#fff;padding:3.5rem 5%;position:relative;overflow:hidden}
        .hero::before{content:'';position:absolute;top:-150px;right:-150px;width:500px;height:500px;background:radial-gradient(circle,rgba(232,77,28,.15),transparent 60%);border-radius:50%}
        .breadcrumb{font-size:.8rem;color:rgba(255,255,255,.5);margin-bottom:1.25rem;position:relative}
        .breadcrumb a{color:rgba(255,255,255,.6);text-decoration:none}
        .breadcrumb a:hover{color:#fff}
        .breadcrumb span{margin:0 .5rem}
        .hero-body{display:flex;align-items:center;gap:1.5rem;position:relative}
        .hero-emoji{font-size:4rem;line-height:1}
        .hero-text h1{font-family:'Fraunces',serif;font-size:2.2rem;font-weight:700;margin-bottom:.5rem}
        .status-pill{display:inline-flex;align-items:center;gap:6px;padding:5px 14px;border-radius:50px;font-size:.8rem;font-weight:600}
        .pill-active{background:rgba(34,197,94,.15);color:#4ade80;border:1px solid rgba(34,197,94,.25)}
        .pill-soon{background:rgba(255,255,255,.1);color:rgba(255,255,255,.6);border:1px solid rgba(255,255,255,.15)}
        /* CONTENT */
        .container{max-width:1100px;margin:0 auto;padding:3rem 5%}
        .grid-2{display:grid;grid-template-columns:2fr 1fr;gap:2.5rem;align-items:start}
        /* INFO CARD */
        .info-section h2{font-family:'Fraunces',serif;font-size:1.4rem;font-weight:700;margin-bottom:1.5rem}
        .info-cards{display:grid;grid-template-columns:1fr 1fr;gap:1rem;margin-bottom:2.5rem}
        .info-card{background:var(--gray-50);border-radius:var(--radius);padding:1.25rem;border:1px solid var(--gray-100)}
        .info-card .ic-label{font-size:.72rem;font-weight:700;text-transform:uppercase;letter-spacing:.5px;color:var(--gray-400);margin-bottom:.4rem}
        .info-card .ic-val{font-weight:600;font-size:.95rem;color:var(--black);display:flex;align-items:center;gap:8px}
        .info-card .ic-val a{color:var(--accent);text-decoration:none}
        /* DESC */
        .desc-box{background:#fff;border-radius:var(--radius);padding:1.5rem;border:1px solid var(--gray-100);margin-bottom:2rem}
        .desc-box p{font-size:.95rem;color:var(--gray-600);line-height:1.8}
        /* MAP */
        .map-box{border-radius:var(--radius);overflow:hidden;border:1px solid var(--gray-100);margin-bottom:2.5rem;aspect-ratio:16/9;background:var(--gray-50);display:flex;align-items:center;justify-content:center}
        .map-box iframe{width:100%;height:100%;border:0}
        .map-placeholder{text-align:center;color:var(--gray-400);padding:2rem}
        .map-placeholder .map-icon{font-size:3rem;margin-bottom:.75rem}
        /* SIDEBAR */
        .sidebar-card{background:#fff;border-radius:16px;border:1px solid var(--gray-100);padding:1.5rem;position:sticky;top:90px;box-shadow:var(--shadow)}
        .sidebar-card h3{font-weight:800;font-size:1rem;margin-bottom:1.25rem}
        .quick-info{display:flex;flex-direction:column;gap:.85rem;margin-bottom:1.5rem}
        .qi-row{display:flex;align-items:flex-start;gap:10px;font-size:.875rem}
        .qi-icon{font-size:1.1rem;flex-shrink:0;margin-top:1px}
        .qi-text strong{display:block;font-weight:600;color:var(--black);font-size:.85rem}
        .qi-text span{color:var(--gray-400);font-size:.8rem}
        .btn-cta{display:block;width:100%;padding:12px;background:var(--accent);color:#fff;border:none;border-radius:10px;font-weight:700;text-align:center;text-decoration:none;font-size:.95rem;margin-bottom:.75rem;transition:background .2s;font-family:inherit}
        .btn-cta:hover{background:#c43d13}
        .btn-cta-out{display:block;width:100%;padding:11px;background:transparent;color:var(--black);border:1.5px solid var(--gray-200);border-radius:10px;font-weight:600;text-align:center;text-decoration:none;font-size:.9rem;transition:all .2s;font-family:inherit}
        .btn-cta-out:hover{border-color:var(--accent);color:var(--accent)}
        .coming-soon-box{background:var(--gray-50);border-radius:10px;padding:1.25rem;text-align:center}
        .coming-soon-box .cs-icon{font-size:2.5rem;margin-bottom:.75rem}
        .coming-soon-box p{font-size:.85rem;color:var(--gray-600);line-height:1.6}
        @media(max-width:768px){
            .grid-2{grid-template-columns:1fr}
            .info-cards{grid-template-columns:1fr}
            .sidebar-card{position:static}
        }
    </style>
</head>
<body>

<%-- NAVBAR --%>
        <jsp:include page="../common/header.jsp" />

<%-- HERO --%>
<section class="hero">
    <div class="breadcrumb">
        <a href="${pageContext.request.contextPath}/home">Trang chủ</a><span>›</span>
        <a href="${pageContext.request.contextPath}/locations">Địa điểm</a><span>›</span>
        ${location.name}
    </div>
    <div class="hero-body">
        <%-- FIX LỖI 5: Thêm fallback emoji khi null --%>
        <div class="hero-emoji">${not empty location.emoji ? location.emoji : '📍'}</div>
        <div class="hero-text">
            <h1>${location.name}</h1>
            <c:choose>
                <c:when test="${location.status=='active'}">
                    <span class="status-pill pill-active">● Đang hoạt động</span>
                </c:when>
                <c:otherwise>
                    <span class="status-pill pill-soon">◌ Sắp khai trương</span>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</section>

<%-- MAIN CONTENT --%>
<div class="container">
    <div class="grid-2">
        <div class="info-section">
            <h2>Thông tin cơ sở</h2>
            <div class="info-cards">
                <div class="info-card">
                    <div class="ic-label">📍 Địa chỉ</div>
                    <div class="ic-val">${location.address}</div>
                </div>
                <div class="info-card">
                    <div class="ic-label">⏰ Giờ mở cửa</div>
                    <div class="ic-val">${location.openingHours}</div>
                </div>
                <div class="info-card">
                    <div class="ic-label">📞 Điện thoại</div>
                    <div class="ic-val"><a href="tel:${location.phone}">${location.phone}</a></div>
                </div>
                <div class="info-card">
                    <div class="ic-label">✉️ Email</div>
                    <div class="ic-val"><a href="mailto:${location.email}">${location.email}</a></div>
                </div>
                <div class="info-card">
                    <div class="ic-label">🏍 Xe sẵn sàng</div>
                    <div class="ic-val">${location.motorbikeCount} chiếc</div>
                </div>
                <div class="info-card">
                    <div class="ic-label">🏙 Thành phố</div>
                    <div class="ic-val">${location.city}</div>
                </div>
            </div>

            <c:if test="${not empty location.description}">
                <div class="desc-box">
                    <p>${location.description}</p>
                </div>
            </c:if>

            <%-- MAP --%>
            <div class="map-box">
                <c:choose>
                    <c:when test="${not empty location.mapUrl}">
                        <iframe src="${location.mapUrl}" allowfullscreen="" loading="lazy"></iframe>
                    </c:when>
                    <c:otherwise>
                        <div class="map-placeholder">
                            <div class="map-icon">🗺️</div>
                            <p>Bản đồ chưa được cấu hình.<br>Admin có thể thêm Google Maps embed URL.</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>

            <%--
                FIX LỖI 6: Bỏ phần "Xe có sẵn tại đây" theo yêu cầu
                Không cần hiển thị danh sách xe cụ thể trong trang location detail
                Thay bằng nút CTA dẫn sang trang danh sách xe
            --%>
        </div>

        <%-- SIDEBAR --%>
        <aside>
            <div class="sidebar-card">
                <h3>📋 Thông tin nhanh</h3>
                <div class="quick-info">
                    <div class="qi-row">
                        <span class="qi-icon">📍</span>
                        <div class="qi-text">
                            <strong>${location.address}</strong>
                            <span>${location.city}</span>
                        </div>
                    </div>
                    <div class="qi-row">
                        <span class="qi-icon">⏰</span>
                        <div class="qi-text">
                            <strong>${location.openingHours}</strong>
                            <span>Giờ mở cửa hàng ngày</span>
                        </div>
                    </div>
                    <div class="qi-row">
                        <span class="qi-icon">📞</span>
                        <div class="qi-text">
                            <strong><a href="tel:${location.phone}" style="color:var(--accent);text-decoration:none">${location.phone}</a></strong>
                            <span>Hỗ trợ 24/7</span>
                        </div>
                    </div>
                    <c:if test="${location.motorbikeCount > 0}">
                        <div class="qi-row">
                            <span class="qi-icon">🏍</span>
                            <div class="qi-text">
                                <strong>${location.motorbikeCount} chiếc</strong>
                                <span>Xe đang có sẵn</span>
                            </div>
                        </div>
                    </c:if>
                </div>

                <c:choose>
                    <c:when test="${location.status=='active'}">
                        <a href="${pageContext.request.contextPath}/motorbikes" class="btn-cta">🏍 Thuê xe ngay</a>
                        <a href="tel:${location.phone}" class="btn-cta-out">📞 Gọi đặt xe</a>
                    </c:when>
                    <c:otherwise>
                        <div class="coming-soon-box">
                            <div class="cs-icon">🚧</div>
                            <p>Cơ sở này sắp khai trương.<br>Hãy theo dõi để nhận thông báo sớm nhất!</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </aside>
    </div>
</div>

</body>
</html>
