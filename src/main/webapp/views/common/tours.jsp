<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Tour xe máy - BikeRental</title>
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Fraunces:wght@700&display=swap" rel="stylesheet">
<style>
*{box-sizing:border-box;margin:0;padding:0}
:root{--accent:#e84d1c;--black:#0f0f0f;--gray-50:#f9fafb;--gray-100:#f3f4f6;--gray-200:#e5e7eb;--gray-400:#9ca3af;--gray-600:#4b5563;--gold:#f59e0b;--radius:14px;--shadow-lg:0 16px 48px rgba(0,0,0,.12)}
body{font-family:'Plus Jakarta Sans',sans-serif;background:var(--gray-50);color:var(--black)}
.navbar{position:sticky;top:0;z-index:100;background:rgba(255,255,255,.97);backdrop-filter:blur(20px);border-bottom:1px solid var(--gray-200);height:70px;padding:0 5%;display:flex;align-items:center;justify-content:space-between}
.logo{font-family:'Fraunces',serif;font-size:1.4rem;font-weight:700;text-decoration:none;color:var(--black);display:flex;align-items:center;gap:8px}
.logo-icon{width:32px;height:32px;background:var(--accent);border-radius:8px;display:flex;align-items:center;justify-content:center;color:#fff}
.logo span{color:var(--accent)}
.nav-links{display:flex;align-items:center;gap:1.5rem}
.nav-links a{text-decoration:none;color:var(--gray-600);font-size:.875rem;font-weight:500}
.nav-links a:hover{color:var(--accent)}
.btn-nav{padding:8px 18px;background:var(--accent);color:#fff;border-radius:50px;font-size:.82rem;font-weight:700;text-decoration:none}
/* HERO */
.page-hero{background:linear-gradient(135deg,#0f0f0f,#1a1a2e);color:#fff;padding:3rem 5%;position:relative;overflow:hidden;text-align:center}
.page-hero::before{content:'';position:absolute;top:-100px;left:50%;transform:translateX(-50%);width:500px;height:500px;background:radial-gradient(circle,rgba(232,77,28,.15),transparent 60%);border-radius:50%}
.page-hero h1{font-family:'Fraunces',serif;font-size:2.2rem;font-weight:700;position:relative;margin-bottom:.5rem}
.page-hero p{color:rgba(255,255,255,.6);position:relative;font-size:.95rem}
/* GRID */
.container{max-width:1100px;margin:2.5rem auto;padding:0 5%}
.tours-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(320px,1fr));gap:2rem}
.tour-card{background:#fff;border-radius:var(--radius);overflow:hidden;border:1px solid var(--gray-100);transition:all .3s;text-decoration:none;color:inherit;display:block}
.tour-card:hover{transform:translateY(-6px);box-shadow:var(--shadow-lg);border-color:transparent}
.tc-img{height:220px;position:relative;overflow:hidden}
.tc-img img{width:100%;height:100%;object-fit:cover;transition:transform .4s}
.tour-card:hover .tc-img img{transform:scale(1.06)}
.tc-img .no-img{width:100%;height:100%;display:flex;align-items:center;justify-content:center;font-size:5rem}
.tc-dur{position:absolute;bottom:12px;left:12px;background:rgba(0,0,0,.6);color:#fff;padding:5px 12px;border-radius:50px;font-size:.78rem;font-weight:600;backdrop-filter:blur(8px)}
.tc-body{padding:1.5rem}
.tc-rating{display:flex;align-items:center;gap:6px;font-size:.82rem;color:var(--gray-400);margin-bottom:.6rem}
.stars{color:var(--gold)}
.tc-name{font-weight:800;font-size:1.05rem;margin-bottom:.5rem;line-height:1.4}
.tc-desc{font-size:.85rem;color:var(--gray-600);line-height:1.6;margin-bottom:1rem;display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden}
.tc-meta{display:flex;align-items:center;gap:.75rem;flex-wrap:wrap;margin-bottom:1rem;font-size:.8rem;color:var(--gray-400)}
.tc-footer{display:flex;align-items:center;justify-content:space-between;padding-top:1rem;border-top:1px solid var(--gray-100)}
.tc-price strong{font-size:1.3rem;font-weight:800;color:var(--accent)}
.tc-price span{font-size:.75rem;color:var(--gray-400)}
.btn-book{padding:9px 20px;background:var(--accent);color:#fff;border:none;border-radius:8px;font-weight:700;font-size:.875rem;cursor:pointer;text-decoration:none;transition:background .2s}
.btn-book:hover{background:#c43d13}
.empty{text-align:center;padding:5rem;color:var(--gray-400);background:#fff;border-radius:var(--radius)}
</style>
</head>
<body>

<nav class="navbar">
  <a href="${pageContext.request.contextPath}/home" class="logo">
    <div class="logo-icon">🏍</div>Bike<span>Rental</span>
  </a>
  <div class="nav-links">
    <a href="${pageContext.request.contextPath}/home">Trang chủ</a>
    <a href="${pageContext.request.contextPath}/motorbikes">Thuê xe</a>
    <a href="${pageContext.request.contextPath}/locations">Địa điểm</a>
    <c:if test="${not empty sessionScope.loggedUser}">
      <c:choose>
        <c:when test="${sessionScope.userRole=='admin'}">
          <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn-nav">Dashboard</a>
        </c:when>
        <c:when test="${sessionScope.userRole=='staff'}">
          <a href="${pageContext.request.contextPath}/staff/dashboard" class="btn-nav">Dashboard</a>
        </c:when>
        <c:otherwise>
          <a href="${pageContext.request.contextPath}/user/tour-history">Tour đã đặt</a>
        </c:otherwise>
      </c:choose>
      <a href="${pageContext.request.contextPath}/logout">Đăng xuất</a>
    </c:if>
    <c:if test="${empty sessionScope.loggedUser}">
      <a href="${pageContext.request.contextPath}/login" class="btn-nav">Đăng nhập</a>
    </c:if>
  </div>
</nav>

<section class="page-hero">
  <h1>🗺 Tour xe máy</h1>
  <p>Khám phá những cung đường đẹp nhất Việt Nam cùng hướng dẫn viên giàu kinh nghiệm</p>
</section>

<div class="container">
  <div class="tours-grid">
    <c:forEach var="t" items="${tours}">
      <a href="${pageContext.request.contextPath}/tours?id=${t.id}" class="tour-card">
        <div class="tc-img">
          <c:choose>
            <c:when test="${not empty t.imageUrl}">
              <img src="${t.imageUrl}" alt="${t.name}"
                   style="width:100%;height:100%;object-fit:cover"
                   onerror="this.style.display='none'">
            </c:when>
            <c:otherwise>
              <%-- FIX: Bỏ t.bgColor (không có trong model Location gốc, dùng màu mặc định) --%>
              <div class="no-img" style="background:linear-gradient(135deg,#d1fae5,#a7f3d0)">
                ${not empty t.emoji ? t.emoji : '🗺️'}
              </div>
            </c:otherwise>
          </c:choose>
          <span class="tc-dur">📅 ${t.duration}</span>
        </div>
        <div class="tc-body">
          <div class="tc-rating">
            <span class="stars">★★★★★</span>
            <span>${t.rating} (${t.reviewCount} đánh giá)</span>
          </div>
          <div class="tc-name">${t.name}</div>
          <div class="tc-desc">${t.description}</div>
          <div class="tc-meta">
            <span>📍 ${not empty t.startLocation ? t.startLocation : 'Hà Nội'}</span>
            <span>👥 Tối đa ${t.maxPeople} người</span>
            <c:if test="${not empty t.difficulty}">
              <span>
                <c:choose>
                  <c:when test="${t.difficulty=='easy'}">🟢 Dễ</c:when>
                  <c:when test="${t.difficulty=='medium'}">🟡 Trung bình</c:when>
                  <c:otherwise>🔴 Khó</c:otherwise>
                </c:choose>
              </span>
            </c:if>
          </div>
          <div class="tc-footer">
            <div class="tc-price">
              <strong><fmt:formatNumber value="${t.pricePerPerson}" pattern="#,##0"/>đ</strong>
              <span>/người</span>
            </div>
            <span class="btn-book">Đặt tour →</span>
          </div>
        </div>
      </a>
    </c:forEach>

    <c:if test="${empty tours}">
      <div class="empty" style="grid-column:1/-1">
        <div style="font-size:3rem;margin-bottom:1rem">😊</div>
        <p>Hiện chưa có tour nào. Vui lòng quay lại sau!</p>
      </div>
    </c:if>
  </div>
</div>

</body>
</html>
