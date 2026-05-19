<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
        <title>Cơ sở / Địa điểm - BikeRental</title>
        <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Fraunces:wght@700&display=swap" rel="stylesheet">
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
                --radius:14px;
                --shadow-lg:0 16px 48px rgba(0,0,0,.12)
            }
            body{
                font-family:'Plus Jakarta Sans',sans-serif;
                background:var(--gray-50);
                color:var(--black)
            }
            .navbar{
                position:sticky;
                top:0;
                z-index:100;
                background:rgba(255,255,255,.97);
                backdrop-filter:blur(20px);
                border-bottom:1px solid var(--gray-200);
                height:70px;
                padding:0 5%;
                display:flex;
                align-items:center;
                justify-content:space-between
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
            .logo span{
                color:var(--accent)
            }
            .nav-links{
                display:flex;
                align-items:center;
                gap:1.5rem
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
            .btn-nav{
                padding:8px 18px;
                background:var(--accent);
                color:#fff;
                border-radius:50px;
                font-size:.82rem;
                font-weight:700;
                text-decoration:none
            }

            /* HERO */
            .page-hero{
                background:linear-gradient(135deg,#0f0f0f,#1a1a2e);
                color:#fff;
                padding:3rem 5%;
                text-align:center;
                position:relative;
                overflow:hidden
            }
            .page-hero::before{
                content:'';
                position:absolute;
                top:-100px;
                right:-100px;
                width:400px;
                height:400px;
                background:radial-gradient(circle,rgba(232,77,28,.15),transparent 60%);
                border-radius:50%
            }
            .page-hero h1{
                font-family:'Fraunces',serif;
                font-size:2rem;
                font-weight:700;
                position:relative;
                margin-bottom:.5rem
            }
            .page-hero p{
                color:rgba(255,255,255,.6);
                font-size:.95rem;
                position:relative
            }

            /* GRID */
            .container{
                max-width:1100px;
                margin:2.5rem auto;
                padding:0 5%
            }
            .loc-grid{
                display:grid;
                grid-template-columns:repeat(auto-fill,minmax(300px,1fr));
                gap:1.5rem
            }
            .loc-card{
                background:#fff;
                border-radius:var(--radius);
                overflow:hidden;
                border:1px solid var(--gray-100);
                transition:all .3s;
                text-decoration:none;
                color:inherit;
                display:block
            }
            .loc-card:hover{
                transform:translateY(-6px);
                box-shadow:var(--shadow-lg);
                border-color:transparent
            }
            .loc-card.coming-soon{
                opacity:.85
            }

            .lc-img{
                height:180px;
                position:relative;
                overflow:hidden;
                display:flex;
                align-items:center;
                justify-content:center;
                font-size:4.5rem
            }
            .lc-img img{
                width:100%;
                height:100%;
                object-fit:cover;
                transition:transform .4s;
                position:absolute;
                inset:0
            }
            .loc-card:hover .lc-img img{
                transform:scale(1.06)
            }
            .lc-status{
                position:absolute;
                top:12px;
                right:12px;
                padding:4px 12px;
                border-radius:50px;
                font-size:.75rem;
                font-weight:700;
                backdrop-filter:blur(8px)
            }
            .st-active{
                background:rgba(22,163,74,.85);
                color:#fff
            }
            .st-soon{
                background:rgba(255,255,255,.85);
                color:var(--gray-600)
            }

            .lc-body{
                padding:1.25rem
            }
            .lc-name{
                font-weight:800;
                font-size:1rem;
                margin-bottom:.25rem
            }
            .lc-city{
                font-size:.8rem;
                color:var(--accent);
                font-weight:600;
                text-transform:uppercase;
                letter-spacing:.5px;
                margin-bottom:.75rem
            }
            .lc-info{
                display:flex;
                flex-direction:column;
                gap:.4rem;
                margin-bottom:.75rem
            }
            .lc-row{
                display:flex;
                align-items:center;
                gap:8px;
                font-size:.82rem;
                color:var(--gray-600)
            }
            .lc-foot{
                display:flex;
                align-items:center;
                justify-content:space-between;
                padding-top:.75rem;
                border-top:1px solid var(--gray-100)
            }
            .lc-bikes{
                font-size:.8rem;
                color:var(--gray-400)
            }
            .btn-detail{
                padding:7px 16px;
                background:var(--black);
                color:#fff;
                border-radius:8px;
                font-size:.8rem;
                font-weight:700;
                text-decoration:none;
                transition:background .2s
            }
            .btn-detail:hover{
                background:var(--accent)
            }
            .btn-soon{
                padding:7px 16px;
                background:var(--gray-100);
                color:var(--gray-400);
                border-radius:8px;
                font-size:.8rem;
                font-weight:600
            }

            .section-title{
                font-size:1rem;
                font-weight:700;
                color:var(--gray-400);
                text-transform:uppercase;
                letter-spacing:.5px;
                margin-bottom:1rem;
                margin-top:2rem
            }
        </style>
    </head>
    <body>

        <jsp:include page="/views/common/header.jsp" />
        <section class="page-hero">
            <h1>&#x1F4CD; Cơ sở & Địa điểm</h1>
            <p>Hệ thống cho thuê xe máy của BikeRental trên khắp Việt Name</p>
        </section>

        <div class="container">

            <%-- Loc active truoc --%>
            <c:set var="hasActive" value="false"/>
            <c:forEach var="loc" items="${locations}">
                <c:if test="${loc.status=='active'}"><c:set var="hasActive" value="true"/></c:if>
            </c:forEach>

            <c:if test="${hasActive}">
                <div class="section-title">&#x25CF; Đang hoạt động</div>
                <div class="loc-grid">
                    <c:forEach var="loc" items="${locations}">
                        <c:if test="${loc.status=='active'}">
                            <a href="${pageContext.request.contextPath}/locations?id=${loc.id}" class="loc-card">
                                <div class="lc-img" style="${not empty loc.bgColor ? loc.bgColor : 'background:linear-gradient(135deg,#dbeafe,#bfdbfe)'}">
                                    <c:if test="${not empty loc.imageUrl}">
                                        <img src="${loc.imageUrl}" alt="${loc.name}" onerror="this.style.display='none'">
                                    </c:if>
                                    <span style="position:relative;z-index:1">${loc.emoji}</span>
                                    <span class="lc-status st-active">&#x25CF; Đang hoạt động</span>
                                </div>
                                <div class="lc-body">
                                    <div class="lc-city">${loc.city}</div>
                                    <div class="lc-name">${loc.name}</div>
                                    <div class="lc-info">
                                        <div class="lc-row">&#x1F4CD; ${loc.address}</div>
                                        <div class="lc-row">&#x23F0; ${loc.openingHours}</div>
                                        <div class="lc-row">&#x1F4DE; ${loc.phone}</div>
                                    </div>
                                    <div class="lc-foot">
                                        <span class="lc-bikes">&#x1F3CD; ${loc.motorbikeCount} Xe sẵn sàng</span>
                                        <span class="btn-detail">Xem chi tiet &#x2192;</span>
                                    </div>
                                </div>
                            </a>
                        </c:if>
                    </c:forEach>
                </div>
            </c:if>

            <div class="section-title">&#x25CB; Sắp khai trương</div>
            <div class="loc-grid">
                <c:forEach var="loc" items="${locations}">
                    <c:if test="${loc.status!='active'}">
                        <div class="loc-card coming-soon">
                            <div class="lc-img" style="${not empty loc.bgColor ? loc.bgColor : 'background:linear-gradient(135deg,#f3f4f6,#e5e7eb)'}">
                                <c:if test="${not empty loc.imageUrl}">
                                    <img src="${loc.imageUrl}" alt="${loc.name}" onerror="this.style.display='none'">
                                </c:if>
                                <span style="position:relative;z-index:1">${loc.emoji}</span>
                                <span class="lc-status st-soon">&#x25CB; Sắp khai trương</span>
                            </div>
                            <div class="lc-body">
                                <div class="lc-city">${loc.city}</div>
                                <div class="lc-name">${loc.name}</div>
                                <div class="lc-info">
                                    <div class="lc-row">&#x1F4CD; ${loc.address}</div>
                                </div>
                                <div class="lc-foot">
                                    <span class="lc-bikes">Sắp mở cửa</span>
                                    <span class="btn-soon">Sắp có</span>
                                </div>
                            </div>
                        </div>
                    </c:if>
                </c:forEach>
            </div>

            <c:if test="${empty locations}">
                <div style="text-align:center;padding:5rem;color:var(--gray-400)">Chưa có địa điểm nào.</div>
            </c:if>

        </div>
    </body>
</html>
