<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html><html lang="vi"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>${tour.name} - BikeRental</title>
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800&family=Fraunces:ital,wght@0,700;1,400&display=swap" rel="stylesheet">
<style>
*{box-sizing:border-box;margin:0;padding:0}
:root{--accent:#e84d1c;--black:#0f0f0f;--gray-50:#f9fafb;--gray-100:#f3f4f6;--gray-200:#e5e7eb;--gray-400:#9ca3af;--gray-600:#4b5563;--gold:#f59e0b;--green:#16a34a;--radius:14px}
body{font-family:'Plus Jakarta Sans',sans-serif;background:var(--gray-50);color:var(--black)}
.navbar{position:sticky;top:0;z-index:100;background:rgba(255,255,255,.97);backdrop-filter:blur(20px);border-bottom:1px solid var(--gray-200);height:70px;padding:0 5%;display:flex;align-items:center;justify-content:space-between}
.logo{font-family:'Fraunces',serif;font-size:1.4rem;font-weight:700;text-decoration:none;color:var(--black);display:flex;align-items:center;gap:8px}
.logo-icon{width:32px;height:32px;background:var(--accent);border-radius:8px;display:flex;align-items:center;justify-content:center;color:#fff}
.logo span{color:var(--accent)}
.nav-links{display:flex;gap:1.5rem;align-items:center}
.nav-links a{text-decoration:none;color:var(--gray-600);font-size:.875rem;font-weight:500}
.nav-links a:hover{color:var(--accent)}
.btn-nav{padding:8px 18px;background:var(--accent);color:#fff;border-radius:50px;font-size:.82rem;font-weight:700;text-decoration:none}

/* HERO */
.tour-hero{height:420px;position:relative;overflow:hidden;background:linear-gradient(135deg,#1a1a2e,#16213e)}
.tour-hero img{width:100%;height:100%;object-fit:cover}
.tour-hero .no-img{width:100%;height:100%;display:flex;align-items:center;justify-content:center;font-size:8rem}
.hero-overlay{position:absolute;inset:0;background:linear-gradient(to top,rgba(0,0,0,.7) 0%,transparent 50%)}
.hero-content{position:absolute;bottom:0;left:0;right:0;padding:2rem 5%;color:#fff}
.hero-content .breadcrumb{font-size:.8rem;color:rgba(255,255,255,.6);margin-bottom:.75rem}
.hero-content .breadcrumb a{color:rgba(255,255,255,.7);text-decoration:none}
.hero-content h1{font-family:'Fraunces',serif;font-size:2.2rem;font-weight:700;margin-bottom:.75rem;max-width:800px}
.hero-meta{display:flex;flex-wrap:wrap;gap:.75rem;align-items:center}
.meta-pill{display:inline-flex;align-items:center;gap:5px;padding:5px 12px;border-radius:50px;font-size:.8rem;font-weight:600}
.pill-dur{background:rgba(0,0,0,.5);color:#fff;backdrop-filter:blur(8px)}
.pill-rating{background:rgba(245,158,11,.9);color:#fff}
.pill-diff{background:rgba(255,255,255,.15);color:#fff;backdrop-filter:blur(8px)}

/* MAIN GRID */
.container{max-width:1100px;margin:2.5rem auto;padding:0 5%;display:grid;grid-template-columns:1fr 360px;gap:2.5rem;align-items:start}
.info-section h2{font-family:'Fraunces',serif;font-size:1.4rem;font-weight:700;margin-bottom:1rem}
.desc-card{background:#fff;border-radius:var(--radius);border:1px solid var(--gray-100);padding:1.75rem;margin-bottom:1.5rem}
.desc-card p{line-height:1.8;color:var(--gray-600);font-size:.95rem}

/* HIGHLIGHTS */
.highlights{display:grid;grid-template-columns:1fr 1fr;gap:.75rem;margin-bottom:1.5rem}
.hl{background:#fff;border-radius:var(--radius);border:1px solid var(--gray-100);padding:1rem 1.25rem;display:flex;align-items:flex-start;gap:.75rem}
.hl-icon{font-size:1.4rem;flex-shrink:0}
.hl-label{font-size:.72rem;color:var(--gray-400);font-weight:600;text-transform:uppercase;letter-spacing:.5px}
.hl-val{font-weight:700;font-size:.9rem;margin-top:2px}

/* ITINERARY */
.itinerary-card{background:#fff;border-radius:var(--radius);border:1px solid var(--gray-100);padding:1.75rem;margin-bottom:1.5rem}
.itinerary-card h2{font-family:'Fraunces',serif;font-size:1.3rem;font-weight:700;margin-bottom:1.25rem}
.itin-content{font-size:.9rem;color:var(--gray-600);line-height:1.9;white-space:pre-wrap}

/* BOOKING CARD */
.booking-card{background:#fff;border-radius:16px;border:1px solid var(--gray-100);padding:1.75rem;position:sticky;top:90px;box-shadow:0 8px 32px rgba(0,0,0,.08)}
.booking-card .price{font-size:2rem;font-weight:800;color:var(--accent);margin-bottom:.25rem}
.booking-card .price span{font-size:.85rem;color:var(--gray-400);font-weight:400}
.booking-card .rating-row{display:flex;align-items:center;gap:.5rem;font-size:.85rem;color:var(--gray-600);margin-bottom:1.5rem}
.stars{color:var(--gold)}
.form-group{margin-bottom:1.1rem}
.form-group label{display:block;font-size:.8rem;font-weight:700;color:var(--gray-600);margin-bottom:5px;text-transform:uppercase;letter-spacing:.4px}
.form-group input,.form-group select,.form-group textarea{width:100%;padding:10px 14px;border:1.5px solid var(--gray-200);border-radius:10px;font-size:.9rem;font-family:inherit;outline:none;transition:border-color .2s}
.form-group input:focus,.form-group select:focus,.form-group textarea:focus{border-color:var(--accent)}
.price-breakdown{background:var(--gray-50);border-radius:10px;padding:1rem;margin-bottom:1.25rem}
.pb-row{display:flex;justify-content:space-between;font-size:.875rem;color:var(--gray-600);margin-bottom:.5rem}
.pb-total{display:flex;justify-content:space-between;font-weight:800;font-size:1.1rem;border-top:1px solid var(--gray-200);padding-top:.75rem;margin-top:.25rem}
.pb-total span:last-child{color:var(--accent)}
.btn-book{width:100%;padding:14px;background:var(--accent);color:#fff;border:none;border-radius:12px;font-weight:700;font-size:1rem;cursor:pointer;font-family:inherit;transition:all .2s}
.btn-book:hover{background:#c43d13;transform:translateY(-1px)}
.login-note{background:#fff3ef;border-radius:10px;padding:1rem;text-align:center;font-size:.875rem}
.login-note a{color:var(--accent);font-weight:700;text-decoration:none}
.alert-err{padding:12px;border-radius:10px;background:#fef2f2;border:1px solid #fecaca;color:#dc2626;font-size:.875rem;margin-bottom:1rem}
.frow{display:grid;grid-template-columns:1fr 1fr;gap:.75rem}

@media(max-width:768px){.container{grid-template-columns:1fr}.booking-card{position:static}.tour-hero{height:280px}.hero-content h1{font-size:1.6rem}.highlights{grid-template-columns:1fr}}
</style>
</head><body>
<nav class="navbar">
  <a href="${pageContext.request.contextPath}/home" class="logo"><div class="logo-icon">🏍</div>Bike<span>Rental</span></a>
  <div class="nav-links">
    <a href="${pageContext.request.contextPath}/home">Trang chủ</a>
    <a href="${pageContext.request.contextPath}/tours">Tất cả tour</a>
    <c:if test="${not empty sessionScope.loggedUser}">
      <c:choose>
        <c:when test="${sessionScope.userRole=='admin'}">
          <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn-nav">Dashboard</a>
        </c:when>
        <c:when test="${sessionScope.userRole=='staff'}">
          <a href="${pageContext.request.contextPath}/staff/dashboard" class="btn-nav">Dashboard</a>
        </c:when>
        <c:otherwise>
          <a href="${pageContext.request.contextPath}/user/tour-history">Tour của tôi</a>
        </c:otherwise>
      </c:choose>
      <a href="${pageContext.request.contextPath}/logout">Đăng xuất</a>
    </c:if>
    <c:if test="${empty sessionScope.loggedUser}">
      <a href="${pageContext.request.contextPath}/login" class="btn-nav">Đăng nhập</a>
    </c:if>
  </div>
</nav>

<!-- HERO -->
<div class="tour-hero">
  <c:choose>
    <c:when test="${not empty tour.imageUrl}">
      <img src="${tour.imageUrl}" alt="${tour.name}" onerror="this.style.display='none'">
    </c:when>
    <c:otherwise>
      <div class="no-img" style="background:${not empty tour.bgColor ? tour.bgColor : 'linear-gradient(135deg,#d1fae5,#a7f3d0)'}">${tour.emoji}</div>
    </c:otherwise>
  </c:choose>
  <div class="hero-overlay"></div>
  <div class="hero-content">
    <div class="breadcrumb">
      <a href="${pageContext.request.contextPath}/home">Trang chủ</a> ›
      <a href="${pageContext.request.contextPath}/tours">Tour xe máy</a> ›
      ${tour.name}
    </div>
    <h1>${tour.name}</h1>
    <div class="hero-meta">
      <span class="meta-pill pill-dur">&#x1F4C5; ${tour.duration}</span>
      <span class="meta-pill pill-rating">&#x2605; ${tour.rating} (${tour.reviewCount} đánh giá)</span>
      <c:if test="${not empty tour.difficulty}">
        <span class="meta-pill pill-diff">
          <c:choose>
            <c:when test="${tour.difficulty=='easy'}">&#x1F7E2; De</c:when>
            <c:when test="${tour.difficulty=='medium'}">&#x1F7E1; Trung bình</c:when>
            <c:otherwise>&#x1F534; Kho</c:otherwise>
          </c:choose>
        </span>
      </c:if>
    </div>
  </div>
</div>

<!-- CONTENT -->
<div class="container">
  <div>
    <!-- Highlights -->
    <div class="highlights">
      <div class="hl"><div class="hl-icon">&#x1F4CD;</div><div><div class="hl-label">Xuất phát</div><div class="hl-val">${not empty tour.startLocation ? tour.startLocation : 'Ha Noi'}</div></div></div>
      <div class="hl"><div class="hl-icon">&#x23F0;</div><div><div class="hl-label">Thoi gian</div><div class="hl-val">${tour.duration}</div></div></div>
      <div class="hl"><div class="hl-icon">&#x1F465;</div><div><div class="hl-label">Số người tối đa</div><div class="hl-val">${tour.maxPeople > 0 ? tour.maxPeople : 12} người/tour</div></div></div>
      <div class="hl"><div class="hl-icon">&#x1F4B0;</div><div><div class="hl-label">Gia tu</div><div class="hl-val" style="color:var(--accent)"><fmt:formatNumber value="${tour.pricePerPerson}" pattern="#,##0"/>d/người</div></div></div>
    </div>

    <!-- Mô tả -->
    <div class="desc-card">
      <h2>Giới thiệu tour</h2>
      <p>${not empty tour.description ? tour.description : 'Trai nghiem hành trình tuyet voi cung xe máy.'}</p>
    </div>

    <!-- Lộ trình -->
    <c:if test="${not empty tour.itinerary}">
    <div class="itinerary-card">
      <h2>&#x1F5FA; Lộ trình chi tiết</h2>
      <div class="itin-content">${tour.itinerary}</div>
    </div>
    </c:if>

    <!-- Bao gồm -->
    <div class="desc-card">
      <h2>&#x2705; Bao gồm trong tour</h2>
      <ul style="list-style:none;display:flex;flex-direction:column;gap:.6rem;margin-top:.5rem">
        <li style="display:flex;gap:10px;font-size:.9rem;color:var(--gray-600)">&#x1F3CD; Xe máy cho thue ca tour</li>
        <li style="display:flex;gap:10px;font-size:.9rem;color:var(--gray-600)">&#x1FA96; Mu bảo hiểm cho toan bo thanh vien</li>
        <li style="display:flex;gap:10px;font-size:.9rem;color:var(--gray-600)">&#x1F9ED; Hướng dẫn viên kinh nghiệm</li>
        <li style="display:flex;gap:10px;font-size:.9rem;color:var(--gray-600)">&#x1F527; Hỗ trợ sua xe tren duong</li>
        <li style="display:flex;gap:10px;font-size:.9rem;color:var(--gray-600)">&#x1F4DE; Duong day ho tro 24/7</li>
      </ul>
    </div>
  </div>

  <!-- BOOKING SIDEBAR -->
  <aside>
    <div class="booking-card">
      <div class="price"><fmt:formatNumber value="${tour.pricePerPerson}" pattern="#,##0"/>d <span>/người</span></div>
      <div class="rating-row"><span class="stars">&#9733;&#9733;&#9733;&#9733;&#9733;</span>&nbsp;${tour.rating} &bull; ${tour.reviewCount} đánh giá</div>

      <c:if test="${not empty error}"><div class="alert-err">&#x274C; ${error}</div></c:if>

      <c:choose>
        <c:when test="${not empty sessionScope.loggedUser}">
          <form method="post" action="${pageContext.request.contextPath}/tours">
            <input type="hidden" name="tourId" value="${tour.id}">
            <div class="form-group">
              <label>&#x1F4C5; Ngày đi tour *</label>
              <input type="date" name="tourDate" required id="tourDate">
            </div>
            <div class="form-group">
              <label>&#x1F465; Số người *</label>
              <select name="numberOfPeople" id="numPeople" onchange="calcTotal()" required>
                <c:forEach begin="1" end="${tour.maxPeople > 0 ? tour.maxPeople : 10}" var="i">
                  <option value="${i}">${i} người</option>
                </c:forEach>
              </select>
            </div>
            <div class="frow">
              <div class="form-group">
                <label>Tên liên hệ *</label>
                <input type="text" name="contactName" value="${sessionScope.loggedUser.fullName}" required>
              </div>
              <div class="form-group">
                <label>Số điện thoại</label>
                <input type="tel" name="contactPhone" value="${sessionScope.loggedUser.phone}">
              </div>
            </div>
            <div class="form-group">
              <label>Ghi chú</label>
              <textarea name="notes" rows="2" placeholder="Yeu cau dac biet..."></textarea>
            </div>
            <div class="price-breakdown">
              <div class="pb-row"><span>Gia tour:</span><span><fmt:formatNumber value="${tour.pricePerPerson}" pattern="#,##0"/>d/người</span></div>
              <div class="pb-row"><span>Số người:</span><span id="pplDisplay">1 người</span></div>
              <div class="pb-total"><span>Tổng cộng:</span><span id="totalDisplay"><fmt:formatNumber value="${tour.pricePerPerson}" pattern="#,##0"/>d</span></div>
            </div>
            <button type="submit" class="btn-book">&#x1F3CD; Đặt tour ngay</button>
          </form>
          <script>
          const ppd = ${tour.pricePerPerson};
          function calcTotal(){
            const n = parseInt(document.getElementById('numPeople').value);
            document.getElementById('pplDisplay').textContent = n + ' người';
            document.getElementById('totalDisplay').textContent = new Intl.NumberFormat('vi-VN').format(n*ppd) + 'd';
          }
          // Set min date = tomorrow
          const tmr = new Date(); tmr.setDate(tmr.getDate()+1);
          document.getElementById('tourDate').min = tmr.toISOString().split('T')[0];
          document.getElementById('tourDate').value = tmr.toISOString().split('T')[0];
          </script>
        </c:when>
        <c:otherwise>
          <div class="login-note">
            Vui lòng <a href="${pageContext.request.contextPath}/login">dang nhap</a> de dat tour.<br>
            <small style="color:var(--gray-400)">Chưa có tai khoan? <a href="${pageContext.request.contextPath}/register">Đăng ký ngay</a></small>
          </div>
        </c:otherwise>
      </c:choose>
    </div>
  </aside>
</div>
</body></html>
