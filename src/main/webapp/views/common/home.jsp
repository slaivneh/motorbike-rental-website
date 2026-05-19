<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%--<jsp:include page="../common/header.jsp"><jsp:param name="title" value="Admin Dashboard"/></jsp:include>--%>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
        <title>BikeRental - Thuê Xe Máy Chuyên Nghiệp</title>
        <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&family=Fraunces:ital,wght@0,700;1,400&display=swap" rel="stylesheet">
        <style>
            *,*::before,*::after{
                box-sizing:border-box;
                margin:0;
                padding:0
            }
            :root{
                --black:#0f0f0f;
                --white:#fff;
                --gray-50:#f9fafb;
                --gray-100:#f3f4f6;
                --gray-200:#e5e7eb;
                --gray-400:#9ca3af;
                --gray-600:#4b5563;
                --accent:#e84d1c;
                --accent-light:#fff3ef;
                --accent-dark:#c43d13;
                --gold:#f59e0b;
                --radius:14px;
                --shadow:0 4px 24px rgba(0,0,0,.08);
                --shadow-lg:0 16px 64px rgba(0,0,0,.12)
            }
            html{
                scroll-behavior:smooth
            }
            body{
                font-family:'Plus Jakarta Sans',sans-serif;
                background:#fff;
                color:var(--black);
                line-height:1.6;
                overflow-x:hidden
            }
            .navbar{
                position:fixed;
                top:0;
                left:0;
                right:0;
                z-index:1000;
                background:rgba(255,255,255,.95);
                backdrop-filter:blur(20px);
                border-bottom:1px solid var(--gray-200);
                padding:0 5%;
                height:70px;
                display:flex;
                align-items:center;
                justify-content:space-between
            }
            .nav-logo{
                font-family:'Fraunces',serif;
                font-size:1.5rem;
                font-weight:700;
                color:var(--black);
                text-decoration:none;
                display:flex;
                align-items:center;
                gap:8px
            }
            .nav-logo span{
                color:var(--accent)
            }
            .logo-icon{
                width:36px;
                height:36px;
                background:var(--accent);
                border-radius:8px;
                display:flex;
                align-items:center;
                justify-content:center;
                color:#fff;
                font-size:1.1rem
            }
            .nav-links{
                display:flex;
                align-items:center;
                gap:2rem
            }
            .nav-links a{
                text-decoration:none;
                color:var(--gray-600);
                font-size:.9rem;
                font-weight:500;
                transition:color .2s
            }
            .nav-links a:hover{
                color:var(--accent)
            }
            .nav-actions{
                display:flex;
                align-items:center;
                gap:.75rem
            }
            .btn-outline{
                padding:8px 20px;
                border:1.5px solid var(--gray-200);
                border-radius:50px;
                background:#fff;
                font-size:.85rem;
                font-weight:600;
                cursor:pointer;
                color:var(--black);
                text-decoration:none;
                transition:all .2s
            }
            .btn-outline:hover{
                border-color:var(--accent);
                color:var(--accent)
            }
            .btn-primary{
                padding:8px 20px;
                border:none;
                border-radius:50px;
                background:var(--accent);
                font-size:.85rem;
                font-weight:600;
                cursor:pointer;
                color:#fff;
                text-decoration:none;
                transition:all .2s
            }
            .btn-primary:hover{
                background:var(--accent-dark);
                transform:translateY(-1px)
            }
            /* HERO */
            .hero{
                min-height:100vh;
                padding:100px 5% 60px;
                display:grid;
                grid-template-columns:1fr 1fr;
                gap:4rem;
                align-items:center;
                background:linear-gradient(135deg,#fff 0%,#fdf8f6 100%);
                position:relative;
                overflow:hidden
            }
            .hero::before{
                content:'';
                position:absolute;
                top:-200px;
                right:-200px;
                width:600px;
                height:600px;
                background:radial-gradient(circle,rgba(232,77,28,.06) 0%,transparent 70%);
                border-radius:50%
            }
            .hero-badge{
                display:inline-flex;
                align-items:center;
                gap:8px;
                background:var(--accent-light);
                color:var(--accent);
                padding:6px 14px;
                border-radius:50px;
                font-size:.8rem;
                font-weight:600;
                margin-bottom:1.5rem
            }
            .hero h1{
                font-family:'Fraunces',serif;
                font-size:clamp(2.5rem,4vw,4rem);
                font-weight:700;
                line-height:1.1;
                margin-bottom:1.5rem
            }
            .hero h1 em{
                font-style:italic;
                color:var(--accent)
            }
            .hero>div>p{
                font-size:1.05rem;
                color:var(--gray-600);
                max-width:480px;
                margin-bottom:2.5rem
            }
            .hero-stats{
                display:flex;
                gap:2rem;
                margin-bottom:2rem
            }
            .hero-stat strong{
                display:block;
                font-size:1.8rem;
                font-weight:800
            }
            .hero-stat span{
                font-size:.8rem;
                color:var(--gray-400)
            }
            .hero-visual{
                position:relative
            }
            .hero-card{
                background:#fff;
                border-radius:24px;
                padding:2rem;
                box-shadow:var(--shadow-lg);
                border:1px solid var(--gray-100)
            }
            .hero-bike-img{
                height:220px;
                background:linear-gradient(135deg,#f8f4f2,#ffe8e0);
                border-radius:16px;
                display:flex;
                align-items:center;
                justify-content:center;
                font-size:5rem;
                margin-bottom:1rem
            }
            .hero-bike-name{
                font-weight:700;
                font-size:1.1rem;
                margin-bottom:4px
            }
            .hero-bike-price{
                color:var(--accent);
                font-weight:800;
                font-size:1.3rem
            }
            .hero-bike-price span{
                font-size:.8rem;
                color:var(--gray-400);
                font-weight:400
            }
            .float-card{
                position:absolute;
                background:#fff;
                border-radius:14px;
                padding:12px 16px;
                box-shadow:var(--shadow-lg);
                border:1px solid var(--gray-100)
            }
            .float-1{
                bottom:20px;
                left:-30px;
                display:flex;
                align-items:center;
                gap:10px
            }
            .float-2{
                top:20px;
                right:-20px;
                text-align:center
            }
            .fc-icon{
                width:40px;
                height:40px;
                border-radius:10px;
                background:#e8f5e9;
                display:flex;
                align-items:center;
                justify-content:center;
                font-size:1.2rem
            }
            .fc-title{
                font-weight:700;
                font-size:.9rem
            }
            .fc-sub{
                font-size:.75rem;
                color:var(--gray-400)
            }
            .stars{
                color:var(--gold);
                font-size:.85rem
            }
            /* BOOKING */
            .booking-section{
                padding:4rem 5%;
                background:#fff
            }
            .booking-card{
                background:var(--black);
                border-radius:24px;
                padding:2.5rem;
                max-width:1100px;
                margin:0 auto
            }
            .booking-card h2{
                color:#fff;
                font-size:1.5rem;
                font-weight:700;
                margin-bottom:.5rem
            }
            .booking-card>p{
                color:var(--gray-400);
                font-size:.9rem;
                margin-bottom:2rem
            }
            .booking-tabs{
                display:flex;
                gap:.5rem;
                margin-bottom:2rem
            }
            .tab{
                padding:8px 20px;
                border-radius:50px;
                border:1.5px solid rgba(255,255,255,.2);
                background:transparent;
                color:rgba(255,255,255,.6);
                font-size:.85rem;
                font-weight:600;
                cursor:pointer;
                transition:all .2s;
                font-family:inherit
            }
            .tab.active{
                background:var(--accent);
                border-color:var(--accent);
                color:#fff
            }
            .booking-grid{
                display:grid;
                grid-template-columns:1fr 1fr 1fr 1fr auto;
                gap:1rem;
                align-items:end
            }
            .form-group label{
                display:block;
                color:rgba(255,255,255,.5);
                font-size:.75rem;
                font-weight:600;
                text-transform:uppercase;
                letter-spacing:.5px;
                margin-bottom:8px
            }
            .form-control{
                width:100%;
                padding:12px 16px;
                background:rgba(255,255,255,.08);
                border:1.5px solid rgba(255,255,255,.15);
                border-radius:8px;
                color:#fff;
                font-size:.9rem;
                font-family:inherit;
                outline:none;
                transition:border-color .2s
            }
            .form-control:focus{
                border-color:var(--accent)
            }
            .form-control option{
                background:#1a1a1a
            }
            .btn-search{
                padding:12px 28px;
                background:var(--accent);
                border:none;
                border-radius:8px;
                color:#fff;
                font-weight:700;
                font-size:.95rem;
                cursor:pointer;
                white-space:nowrap;
                font-family:inherit;
                transition:all .2s
            }
            .btn-search:hover{
                background:var(--accent-dark)
            }
            /* SECTIONS */
            .section{
                padding:5rem 5%
            }
            .section.gray{
                background:var(--gray-50)
            }
            .sec-header{
                text-align:center;
                margin-bottom:3rem
            }
            .sec-tag{
                display:inline-block;
                background:var(--accent-light);
                color:var(--accent);
                padding:5px 14px;
                border-radius:50px;
                font-size:.8rem;
                font-weight:700;
                text-transform:uppercase;
                letter-spacing:.5px;
                margin-bottom:1rem
            }
            .sec-header h2{
                font-family:'Fraunces',serif;
                font-size:clamp(1.8rem,3vw,2.5rem);
                font-weight:700;
                margin-bottom:.75rem
            }
            .sec-header p{
                color:var(--gray-600);
                max-width:520px;
                margin:0 auto;
                font-size:1rem
            }
            /* WHY */
            .why-grid{
                display:grid;
                grid-template-columns:repeat(4,1fr);
                gap:2rem;
                max-width:1100px;
                margin:0 auto
            }
            .why-card{
                text-align:center;
                padding:2rem 1.5rem;
                border-radius:var(--radius);
                border:1px solid transparent;
                transition:all .3s
            }
            .why-card:hover{
                background:var(--accent-light);
                border-color:rgba(232,77,28,.1);
                transform:translateY(-4px)
            }
            .why-icon{
                width:64px;
                height:64px;
                border-radius:16px;
                background:var(--accent-light);
                display:flex;
                align-items:center;
                justify-content:center;
                font-size:1.8rem;
                margin:0 auto 1.25rem;
                transition:background .3s
            }
            .why-card:hover .why-icon{
                background:var(--accent)
            }
            .why-card h3{
                font-weight:700;
                font-size:1rem;
                margin-bottom:8px
            }
            .why-card p{
                font-size:.85rem;
                color:var(--gray-600);
                line-height:1.6
            }
            /* BIKES */
            .bikes-grid{
                display:grid;
                grid-template-columns:repeat(auto-fill,minmax(270px,1fr));
                gap:1.5rem;
                max-width:1200px;
                margin:0 auto
            }
            .bike-card{
                background:#fff;
                border-radius:var(--radius);
                overflow:hidden;
                border:1px solid var(--gray-100);
                transition:all .3s;
                position:relative
            }
            .bike-card:hover{
                transform:translateY(-6px);
                box-shadow:var(--shadow-lg);
                border-color:transparent
            }
            .bike-badge{
                position:absolute;
                top:14px;
                left:14px;
                background:var(--accent);
                color:#fff;
                padding:4px 10px;
                border-radius:50px;
                font-size:.72rem;
                font-weight:700;
                z-index:1
            }
            .bike-badge.hot{
                background:#ef4444
            }
            .bike-badge.new{
                background:#10b981
            }
            .bike-img{
                height:200px;
                background:linear-gradient(135deg,#fdf4f1,#ffe8e0);
                display:flex;
                align-items:center;
                justify-content:center;
                font-size:4rem;
                transition:transform .3s;
                overflow:hidden
            }
            .bike-img img{
                width:100%;
                height:100%;
                object-fit:cover;
                transition:transform .3s
            }
            .bike-card:hover .bike-img img{
                transform:scale(1.05)
            }
            .bike-card:hover .bike-img{
                transform:scale(1.05)
            }
            .bike-info{
                padding:1.25rem
            }
            .bike-cat{
                font-size:.72rem;
                font-weight:600;
                color:var(--accent);
                text-transform:uppercase;
                letter-spacing:.5px;
                margin-bottom:4px
            }
            .bike-name{
                font-weight:700;
                font-size:1rem;
                margin-bottom:4px
            }
            .bike-cc{
                color:var(--gray-400);
                font-size:.82rem;
                margin-bottom:1rem
            }
            .bike-features{
                display:flex;
                flex-wrap:wrap;
                gap:6px;
                margin-bottom:1rem
            }
            .bike-feat{
                font-size:.75rem;
                color:var(--gray-600);
                background:var(--gray-50);
                padding:3px 8px;
                border-radius:50px
            }
            .bike-footer{
                display:flex;
                align-items:center;
                justify-content:space-between;
                padding-top:1rem;
                border-top:1px solid var(--gray-100)
            }
            .bike-price strong{
                font-size:1.3rem;
                font-weight:800;
                color:var(--accent)
            }
            .bike-price span{
                font-size:.75rem;
                color:var(--gray-400)
            }
            .bike-rating{
                font-size:.82rem;
                color:var(--gray-600)
            }
            .star{
                color:var(--gold)
            }
            .btn-book{
                display:block;
                width:100%;
                margin-top:1rem;
                padding:11px;
                background:var(--black);
                color:#fff;
                border:none;
                border-radius:8px;
                font-weight:600;
                font-size:.9rem;
                cursor:pointer;
                text-align:center;
                text-decoration:none;
                transition:all .2s;
                font-family:inherit
            }
            .btn-book:hover{
                background:var(--accent)
            }
            /* LOCATIONS */
            .loc-grid{
                display:grid;
                grid-template-columns:repeat(auto-fill,minmax(240px,1fr));
                gap:1.25rem;
                max-width:1100px;
                margin:0 auto
            }
            .loc-card{
                background:#fff;
                border-radius:var(--radius);
                overflow:hidden;
                border:1px solid var(--gray-100);
                cursor:pointer;
                transition:all .3s;
                text-decoration:none;
                color:inherit
            }
            .loc-card:hover{
                transform:translateY(-4px);
                box-shadow:var(--shadow-lg)
            }
            .loc-img{
                height:160px;
                display:flex;
                align-items:center;
                justify-content:center;
                font-size:3rem;
                position:relative
            }
            .loc-hn{
                background:linear-gradient(135deg,#dbeafe,#bfdbfe)
            }
            .loc-hg{
                background:linear-gradient(135deg,#d1fae5,#a7f3d0)
            }
            .loc-dn{
                background:linear-gradient(135deg,#fce7f3,#fbcfe8)
            }
            .loc-hcm{
                background:linear-gradient(135deg,#fef3c7,#fde68a)
            }
            .loc-status{
                position:absolute;
                top:12px;
                right:12px;
                background:#fff;
                border-radius:50px;
                padding:3px 10px;
                font-size:.72rem;
                font-weight:600
            }
            .open{
                color:#10b981
            }
            .soon{
                color:var(--gray-400)
            }
            .loc-info{
                padding:1.25rem
            }
            .loc-info h3{
                font-weight:700;
                font-size:1rem;
                margin-bottom:4px
            }
            .loc-info p{
                font-size:.82rem;
                color:var(--gray-400)
            }
            /* TOURS */
            .tours-grid{
                display:grid;
                grid-template-columns:repeat(auto-fill,minmax(320px,1fr));
                gap:1.5rem;
                max-width:1100px;
                margin:0 auto
            }
            .tour-card{
                border-radius:var(--radius);
                overflow:hidden;
                border:1px solid var(--gray-100);
                transition:all .3s
            }
            .tour-card:hover{
                transform:translateY(-4px);
                box-shadow:var(--shadow-lg)
            }
            .tour-img{
                height:200px;
                position:relative;
                display:flex;
                align-items:center;
                justify-content:center;
                font-size:4rem
            }
            .tour-dur{
                position:absolute;
                bottom:12px;
                left:12px;
                background:rgba(0,0,0,.6);
                color:#fff;
                padding:4px 10px;
                border-radius:50px;
                font-size:.75rem;
                font-weight:600
            }
            .tour-info{
                padding:1.25rem
            }
            .tour-rating{
                display:flex;
                align-items:center;
                gap:6px;
                margin-bottom:8px;
                font-size:.8rem;
                color:var(--gray-400)
            }
            .tour-info h3{
                font-weight:700;
                font-size:1rem;
                margin-bottom:8px;
                line-height:1.4
            }
            .tour-footer{
                display:flex;
                align-items:center;
                justify-content:space-between;
                padding-top:1rem;
                border-top:1px solid var(--gray-100)
            }
            .tour-price strong{
                font-size:1.2rem;
                font-weight:800;
                color:var(--accent)
            }
            .tour-price span{
                font-size:.75rem;
                color:var(--gray-400)
            }
            .btn-tour{
                padding:8px 18px;
                background:var(--accent);
                color:#fff;
                border:none;
                border-radius:8px;
                font-weight:600;
                font-size:.85rem;
                cursor:pointer;
                font-family:inherit;
                transition:background .2s
            }
            .btn-tour:hover{
                background:var(--accent-dark)
            }
            /* REVIEWS */
            .reviews-grid{
                display:grid;
                grid-template-columns:repeat(3,1fr);
                gap:1.5rem;
                max-width:1100px;
                margin:0 auto
            }
            .review-card{
                background:#fff;
                border-radius:var(--radius);
                padding:1.75rem;
                border:1px solid var(--gray-100);
                transition:all .3s
            }
            .review-card:hover{
                box-shadow:var(--shadow);
                transform:translateY(-2px)
            }
            .review-header{
                display:flex;
                align-items:center;
                gap:12px;
                margin-bottom:1rem
            }
            .avatar{
                width:44px;
                height:44px;
                border-radius:50%;
                background:var(--accent-light);
                display:flex;
                align-items:center;
                justify-content:center;
                font-weight:700;
                font-size:1rem;
                color:var(--accent)
            }
            .rev-name{
                font-weight:700;
                font-size:.9rem
            }
            .rev-date{
                font-size:.75rem;
                color:var(--gray-400)
            }
            .rev-stars{
                color:var(--gold);
                font-size:.9rem;
                margin-bottom:.75rem
            }
            .rev-text{
                font-size:.875rem;
                color:var(--gray-600);
                line-height:1.7
            }
            /* CTA */
            .cta{
                padding:5rem 5%;
                background:var(--black);
                text-align:center
            }
            .cta h2{
                font-family:'Fraunces',serif;
                font-size:clamp(1.8rem,3vw,2.8rem);
                color:#fff;
                margin-bottom:1rem
            }
            .cta h2 em{
                font-style:italic;
                color:var(--accent)
            }
            .cta p{
                color:var(--gray-400);
                font-size:1rem;
                margin-bottom:2rem;
                max-width:480px;
                margin-left:auto;
                margin-right:auto
            }
            .cta-btns{
                display:flex;
                gap:1rem;
                justify-content:center;
                flex-wrap:wrap
            }
            .btn-cta{
                padding:14px 32px;
                background:var(--accent);
                color:#fff;
                border:none;
                border-radius:50px;
                font-weight:700;
                font-size:1rem;
                cursor:pointer;
                text-decoration:none;
                transition:all .2s;
                font-family:inherit
            }
            .btn-cta:hover{
                background:var(--accent-dark);
                transform:translateY(-2px)
            }
            .btn-cta-out{
                padding:14px 32px;
                background:transparent;
                color:#fff;
                border:1.5px solid rgba(255,255,255,.3);
                border-radius:50px;
                font-weight:600;
                font-size:1rem;
                cursor:pointer;
                text-decoration:none;
                transition:all .2s;
                font-family:inherit
            }
            .btn-cta-out:hover{
                border-color:#fff
            }
            /* FOOTER */
            footer{
                background:#0a0a0a;
                padding:4rem 5% 2rem;
                color:rgba(255,255,255,.6)
            }
            .footer-grid{
                display:grid;
                grid-template-columns:1.5fr 1fr 1fr 1fr;
                gap:3rem;
                margin-bottom:3rem
            }
            .footer-brand p{
                font-size:.875rem;
                line-height:1.7;
                margin:1rem 0 1.5rem
            }
            .social-links{
                display:flex;
                gap:10px
            }
            .soc-btn{
                width:36px;
                height:36px;
                border-radius:8px;
                background:rgba(255,255,255,.08);
                display:flex;
                align-items:center;
                justify-content:center;
                font-size:.8rem;
                font-weight:700;
                cursor:pointer;
                transition:background .2s;
                text-decoration:none;
                color:#fff
            }
            .soc-btn:hover{
                background:var(--accent)
            }
            .footer-col h4{
                color:#fff;
                font-weight:700;
                font-size:.9rem;
                margin-bottom:1.25rem
            }
            .footer-col ul{
                list-style:none
            }
            .footer-col ul li{
                margin-bottom:.6rem
            }
            .footer-col ul li a{
                text-decoration:none;
                color:rgba(255,255,255,.5);
                font-size:.875rem;
                transition:color .2s
            }
            .footer-col ul li a:hover{
                color:#fff
            }
            .footer-bottom{
                border-top:1px solid rgba(255,255,255,.08);
                padding-top:1.5rem;
                display:flex;
                justify-content:space-between;
                align-items:center;
                font-size:.8rem
            }
            /* CHAT */
            .chat-widget{
                position:fixed;
                bottom:24px;
                right:24px;
                z-index:999;
                display:flex;
                flex-direction:column;
                align-items:flex-end;
                gap:10px
            }
            .chat-opts{
                display:flex;
                flex-direction:column;
                gap:8px;
                opacity:0;
                transform:translateY(10px);
                transition:all .3s;
                pointer-events:none
            }
            .chat-opts.show{
                opacity:1;
                transform:translateY(0);
                pointer-events:all
            }
            .chat-opt{
                display:flex;
                align-items:center;
                gap:10px;
                background:#fff;
                border-radius:50px;
                padding:10px 18px 10px 12px;
                box-shadow:var(--shadow-lg);
                cursor:pointer;
                text-decoration:none;
                color:var(--black);
                font-size:.875rem;
                font-weight:600;
                transition:transform .2s
            }
            .chat-opt:hover{
                transform:translateX(-4px)
            }
            .opt-icon{
                width:32px;
                height:32px;
                border-radius:50%;
                display:flex;
                align-items:center;
                justify-content:center;
                font-size:1rem
            }
            .opt-zalo{
                background:#0068FF;
                color:#fff
            }
            .opt-mess{
                background:#0084FF;
                color:#fff
            }
            .opt-phone{
                background:#25D366;
                color:#fff
            }
            .chat-btn{
                width:56px;
                height:56px;
                border-radius:50%;
                background:var(--accent);
                border:none;
                color:#fff;
                font-size:1.4rem;
                cursor:pointer;
                box-shadow:var(--shadow-lg);
                display:flex;
                align-items:center;
                justify-content:center;
                transition:all .3s
            }
            .chat-btn:hover{
                transform:scale(1.05)
            }
            .chat-btn.open{
                background:var(--black)
            }
            @media(max-width:1024px){
                .hero{
                    grid-template-columns:1fr;
                    text-align:center;
                    padding-top:90px
                }
                .hero-visual{
                    display:none
                }
                .hero>div>p,.hero-stats{
                    margin-left:auto;
                    margin-right:auto;
                    justify-content:center
                }
                .booking-grid{
                    grid-template-columns:1fr 1fr
                }
                .why-grid{
                    grid-template-columns:repeat(2,1fr)
                }
                .reviews-grid{
                    grid-template-columns:1fr 1fr
                }
                .footer-grid{
                    grid-template-columns:1fr 1fr
                }
            }
            @media(max-width:768px){
                .nav-links{
                    display:none
                }
                .booking-grid{
                    grid-template-columns:1fr
                }
                .reviews-grid{
                    grid-template-columns:1fr
                }
                .footer-grid{
                    grid-template-columns:1fr 1fr
                }
            }
        </style>
    </head>
    <body>

        <%-- NAVBAR --%>
        <jsp:include page="../common/header.jsp" />

        <%-- HERO --%>
        <section class="hero">
            <div>
                <div class="hero-badge">✨ Dịch vụ thuê xe máy #1 Việt Nam</div>
                <h1>Tự do <em>khám phá</em><br>mọi nẻo đường</h1>

                <span style="justify-content: center;">Xe mới 100%, giá tốt nhất, giao xe tận nơi. Trải nghiệm thuê xe máy đơn giản và đáng tin cậy nhất.</span>
                <div class="hero-stats" style="justify-content:center;gap:3rem">
                    <div class="hero-stat" style="text-align:center">
                        <strong>5,000+</strong><span>Khách hàng</span>
                    </div>
                    <div class="hero-stat" style="text-align:center">
                        <strong>200+</strong><span>Chiếc xe</span>
                    </div>
                    <div class="hero-stat" style="text-align:center">
                        <strong>4.9★</strong><span>Đánh giá</span>
                    </div>
                </div>

                <a href="${pageContext.request.contextPath}/motorbikes" class="btn-primary"
                   style="padding:14px 28px;font-size:1rem;display:inline-block;margin-top:.5rem">
                    Xem danh sách xe →
                </a>
            </div>
            <div class="hero-visual">
                <div class="hero-card">
                    <div class="hero-bike-img" style="padding:0;overflow:hidden">
                        <c:choose>
                            <c:when test="${not empty heroImageUrl}">
                                <img src="${heroImageUrl}" alt="Hero bike"
                                     style="width:100%;height:100%;object-fit:cover;border-radius:16px">
                            </c:when>
                            <c:otherwise>🏍️</c:otherwise>
                        </c:choose>
                    </div>
                    <div class="hero-bike-name">Honda AirBlade 125cc</div>
                    <div class="hero-bike-price">200.000 đ <span>/ ngày</span></div>
                </div>
                <div class="float-card float-1">
                    <div class="fc-icon">✅</div>
                    <div><div class="fc-title">Giao xe miễn phí</div><div class="fc-sub">Trong vòng 5km</div></div>
                </div>
                <div class="float-card float-2">
                    <div class="stars">★★★★★</div>
                    <div class="fc-title">4.9 / 5.0</div>
                    <div class="fc-sub">1,200+ đánh giá</div>
                </div>
            </div>
        </section>

        <%-- WHY --%>
        <section class="section" id="why">
            <div class="sec-header">
                <div class="sec-tag">Tại sao chọn chúng tôi</div>
                <h2>Trải nghiệm thuê xe khác biệt</h2>
                <p>Cam kết mang lại dịch vụ tốt nhất cho mọi hành trình</p>
            </div>
            <div class="why-grid">
                <%-- FIX LỖI 3: Dùng emoji đơn, tránh ghép 2 emoji (🚫💵) bị vỡ --%>
                <div class="why-card">
                    <div class="why-icon">💳</div>
                    <h3>Không cần đặt cọc</h3>
                    <p>Chỉ cần CCCD hoặc hộ chiếu là đủ điều kiện thuê xe ngay.</p>
                </div>
                <div class="why-card">
                    <div class="why-icon">⏰</div>
                    <h3>1 ngày = 24 tiếng</h3>
                    <p>Tính giờ theo 24h thực tế, không tính theo ngày lịch.</p>
                </div>
                <div class="why-card">
                    <div class="why-icon">🚚</div>
                    <h3>Giao xe tận nơi</h3>
                    <p>Giao và nhận xe tại nhà, khách sạn hay bất kỳ đâu bạn muốn.</p>
                </div>
                <div class="why-card">
                    <div class="why-icon">🛡️</div>
                    <h3>Bảo hiểm hỏng hóc</h3>
                    <p>Gói bảo hiểm chỉ từ 30.000đ/ngày. An tâm mọi hành trình.</p>
                </div>
            </div>
        </section>

        <%-- BIKES --%>
        <section class="section gray" id="bikes">
            <div class="sec-header">
                <div class="sec-tag">Danh sách xe</div>
                <h2>Chọn xe phù hợp với bạn</h2>
                <p>Đội xe đa dạng, mới 100%, bảo dưỡng định kỳ trước mỗi lần bàn giao</p>
            </div>
            <div class="bikes-grid">
                <c:forEach var="bike" items="${featuredBikes}">
                    <div class="bike-card">
                        <div class="bike-img">
                            <c:choose>
                                <c:when test="${not empty bike.imageUrl}">
                                    <img src="${bike.imageUrl}" alt="${bike.name}" onerror="this.parentNode.innerHTML='🏍️'">
                                </c:when>
                                <c:otherwise>🏍️</c:otherwise>
                            </c:choose>
                        </div>
                        <div class="bike-info">
                            <div class="bike-cat">${bike.categoryName}</div>
                            <div class="bike-name">${bike.name}</div>
                            <%-- FIX: Dùng engineCc thay vì cc (alias) để tránh null --%>
                            <div class="bike-cc">${not empty bike.engineCc ? bike.engineCc : ''}cc</div>
                            <div class="bike-features">
                                <span class="bike-feat">🪖 2 mũ bảo hiểm</span>
                                <span class="bike-feat">🌧 Áo mưa</span>
                                <span class="bike-feat">📱 Giá đỡ điện thoại</span>
                            </div>
                            <div class="bike-footer">
                                <%-- FIX LỖI 4: Hiển thị giá đúng định dạng --%>
                                <div class="bike-price">
                                    <strong><fmt:formatNumber value="${bike.pricePerDay}" pattern="#,##0"/>đ</strong>
                                    <span>/ngày</span>
                                </div>
                                <div class="bike-rating"><span class="star">★</span> 4.8</div>
                            </div>
                            <%-- FIX LỖI 7: Dùng context path --%>
                            <a href="${pageContext.request.contextPath}/motorbikes/detail?id=${bike.id}" class="btn-book">
                                Đặt xe ngay
                            </a>
                        </div>
                    </div>
                </c:forEach>

                <%-- Fallback nếu chưa có xe trong DB --%>
                <c:if test="${empty featuredBikes}">
                    <div class="bike-card"><span class="bike-badge hot">Hot</span><div class="bike-img">🛵</div><div class="bike-info"><div class="bike-cat">Xe ga</div><div class="bike-name">Honda Vision</div><div class="bike-cc">110cc</div><div class="bike-features"><span class="bike-feat">🪖 2 mũ bảo hiểm</span><span class="bike-feat">🌧 Áo mưa</span></div><div class="bike-footer"><div class="bike-price"><strong>180.000đ</strong><span>/ngày</span></div><div class="bike-rating"><span class="star">★</span> 4.9</div></div><a href="${pageContext.request.contextPath}/motorbikes" class="btn-book">Đặt xe ngay</a></div></div>
                    <div class="bike-card"><div class="bike-img">🏍️</div><div class="bike-info"><div class="bike-cat">Xe ga cao cấp</div><div class="bike-name">Honda AirBlade</div><div class="bike-cc">125cc</div><div class="bike-features"><span class="bike-feat">🪖 2 mũ bảo hiểm</span><span class="bike-feat">🌧 Áo mưa</span></div><div class="bike-footer"><div class="bike-price"><strong>200.000đ</strong><span>/ngày</span></div><div class="bike-rating"><span class="star">★</span> 4.8</div></div><a href="${pageContext.request.contextPath}/motorbikes" class="btn-book">Đặt xe ngay</a></div></div>
                    <div class="bike-card"><span class="bike-badge new">Mới</span><div class="bike-img">🏍</div><div class="bike-info"><div class="bike-cat">Xe côn thể thao</div><div class="bike-name">Honda Winner X</div><div class="bike-cc">150cc</div><div class="bike-features"><span class="bike-feat">🪖 2 mũ bảo hiểm</span><span class="bike-feat">🌧 Áo mưa</span></div><div class="bike-footer"><div class="bike-price"><strong>300.000đ</strong><span>/ngày</span></div><div class="bike-rating"><span class="star">★</span> 4.9</div></div><a href="${pageContext.request.contextPath}/motorbikes" class="btn-book">Đặt xe ngay</a></div></div>
                    <div class="bike-card"><div class="bike-img">🛵</div><div class="bike-info"><div class="bike-cat">Xe số</div><div class="bike-name">Yamaha Sirius</div><div class="bike-cc">110cc</div><div class="bike-features"><span class="bike-feat">🪖 2 mũ bảo hiểm</span><span class="bike-feat">🌧 Áo mưa</span></div><div class="bike-footer"><div class="bike-price"><strong>130.000đ</strong><span>/ngày</span></div><div class="bike-rating"><span class="star">★</span> 4.7</div></div><a href="${pageContext.request.contextPath}/motorbikes" class="btn-book">Đặt xe ngay</a></div></div>
                </c:if>
            </div>
        </section>

        <%-- LOCATIONS --%>
        <section class="section" id="locations">
            <div class="sec-header">
                <div class="sec-tag">Địa điểm</div>
                <h2>Có mặt trên khắp Việt Nam</h2>
                <p>Hệ thống cửa hàng đang mở rộng để phục vụ bạn tại nhiều tỉnh thành hơn</p>
            </div>
            <div class="loc-grid">
                <c:choose>
                    <c:when test="${not empty locations}">
                        <c:forEach var="loc" items="${locations}">
                            <%-- FIX LỖI 7: Dùng context path --%>
                            <a href="${pageContext.request.contextPath}/locations?id=${loc.id}" class="loc-card">
                                <div class="loc-img" style="background:linear-gradient(135deg,#f0f4ff,#dbeafe);font-size:3.5rem;position:relative;overflow:hidden">
                                    <c:choose>
                                        <c:when test="${not empty loc.imageUrl}">
                                            <img src="${loc.imageUrl}" alt="${loc.name}"
                                                 style="width:100%;height:100%;object-fit:cover;position:absolute;inset:0"
                                                 onerror="this.style.display='none'">
                                        </c:when>
                                        <c:otherwise>
                                            <span style="position:relative;z-index:1">${not empty loc.emoji ? loc.emoji : '📍'}</span>
                                        </c:otherwise>
                                    </c:choose>
                                    <span class="loc-status ${loc.status=='active' ? 'open' : 'soon'}" style="position:relative;z-index:2">
                                        ${loc.status=='active' ? '● Đang hoạt động' : '◌ Sắp khai trương'}
                                    </span>
                                </div>
                                <div class="loc-info">
                                    <h3>${loc.name}</h3>
                                    <c:choose>
                                        <c:when test="${loc.status=='active' and loc.motorbikeCount > 0}">
                                            <p>${loc.motorbikeCount} xe sẵn sàng cho thuê</p>
                                        </c:when>
                                        <c:when test="${loc.status=='active'}">
                                            <p>${loc.city} • Đang hoạt động</p>
                                        </c:when>
                                        <c:otherwise>
                                            <p>${loc.city} • Sắp khai trương</p>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </a>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/locations" class="loc-card"><div class="loc-img loc-hn">🏙️<span class="loc-status open">● Đang hoạt động</span></div><div class="loc-info"><h3>Hà Nội</h3><p>3 cơ sở cho thuê xe máy</p></div></a>
                        <a href="${pageContext.request.contextPath}/locations" class="loc-card"><div class="loc-img loc-hg">⛰️<span class="loc-status open">● Đang hoạt động</span></div><div class="loc-info"><h3>Hà Giang</h3><p>1 cơ sở cho thuê xe máy</p></div></a>
                        <a href="${pageContext.request.contextPath}/locations" class="loc-card"><div class="loc-img loc-dn">🌊<span class="loc-status soon">◌ Sắp khai trương</span></div><div class="loc-info"><h3>Đà Nẵng</h3><p>Dự kiến Q3/2026</p></div></a>
                        <a href="${pageContext.request.contextPath}/locations" class="loc-card"><div class="loc-img loc-hcm">🌆<span class="loc-status soon">◌ Sắp khai trương</span></div><div class="loc-info"><h3>TP. Hồ Chí Minh</h3><p>Dự kiến Q4/2026</p></div></a>
                    </c:otherwise>
                </c:choose>
            </div>
        </section>

        <%-- TOURS --%>
        <section class="section gray" id="tours">
            <div class="sec-header">
                <div class="sec-tag">Tour xe máy</div>
                <h2>Hành trình đáng nhớ cùng xe máy</h2>
                <p>Khám phá những cung đường đẹp nhất Việt Nam cùng hướng dẫn viên giàu kinh nghiệm</p>
            </div>
            <div class="tours-grid">
                <c:choose>
                    <c:when test="${not empty featuredTours}">
                        <c:forEach var="t" items="${featuredTours}" end="2">
                            <div class="tour-card">
                                <div class="tour-img" style="${not empty t.bgColor ? t.bgColor : 'background:linear-gradient(135deg,#d1fae5,#a7f3d0)'}">
                                    <c:choose>
                                        <c:when test="${not empty t.imageUrl}"><img src="${t.imageUrl}" alt="${t.name}" style="width:100%;height:100%;object-fit:cover"></c:when>
                                        <c:otherwise>${not empty t.emoji ? t.emoji : '🗺️'}</c:otherwise>
                                    </c:choose>
                                    <span class="tour-dur">📅 ${t.duration}</span>
                                </div>
                                <div class="tour-info">
                                    <div class="tour-rating"><span class="stars">★★★★★</span><span>${t.rating} (${t.reviewCount} đánh giá)</span></div>
                                    <h3>${t.name}</h3>
                                    <div class="tour-footer">
                                        <div class="tour-price">
                                            <strong><fmt:formatNumber value="${t.pricePerPerson}" pattern="#,##0"/>đ</strong>
                                            <span>/người</span>
                                        </div>
                                        <a href="${pageContext.request.contextPath}/tours?id=${t.id}" class="btn-tour" style="text-decoration:none">Đặt tour</a>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="tour-card"><div class="tour-img" style="background:linear-gradient(135deg,#d1fae5,#a7f3d0)">⛰️<span class="tour-dur">📅 3 ngày 2 đêm</span></div><div class="tour-info"><div class="tour-rating"><span class="stars">★★★★★</span><span>4.9 (128 đánh giá)</span></div><h3>Tour xe máy Hà Giang Loop</h3><div class="tour-footer"><div class="tour-price"><strong>2.500.000đ</strong><span>/người</span></div><a href="${pageContext.request.contextPath}/tours" class="btn-tour" style="text-decoration:none">Đặt tour</a></div></div></div>
                        <div class="tour-card"><div class="tour-img" style="background:linear-gradient(135deg,#dbeafe,#bfdbfe)">🏛️<span class="tour-dur">📅 1 ngày</span></div><div class="tour-info"><div class="tour-rating"><span class="stars">★★★★★</span><span>4.8 (94 đánh giá)</span></div><h3>Tour xe máy làng cổ Đường Lâm</h3><div class="tour-footer"><div class="tour-price"><strong>1.500.000đ</strong><span>/người</span></div><a href="${pageContext.request.contextPath}/tours" class="btn-tour" style="text-decoration:none">Đặt tour</a></div></div></div>
                        <div class="tour-card"><div class="tour-img" style="background:linear-gradient(135deg,#fef3c7,#fde68a)">🌃<span class="tour-dur">📅 Buổi tối</span></div><div class="tour-info"><div class="tour-rating"><span class="stars">★★★★☆</span><span>4.7 (67 đánh giá)</span></div><h3>Tour xe máy Hà Nội về đêm</h3><div class="tour-footer"><div class="tour-price"><strong>300.000đ</strong><span>/người</span></div><a href="${pageContext.request.contextPath}/tours" class="btn-tour" style="text-decoration:none">Đặt tour</a></div></div></div>
                    </c:otherwise>
                </c:choose>
            </div>
        </section>

        <%-- REVIEWS --%>
        <section class="section" id="reviews">
            <div class="sec-header">
                <div class="sec-tag">Đánh giá khách hàng</div>
                <h2>Hàng nghìn khách hàng đã tin tưởng</h2>
                <p>Đánh giá thật từ khách hàng thật — không chỉnh sửa, không làm đẹp</p>
            </div>
            <div class="reviews-grid">
                <div class="review-card"><div class="review-header"><div class="avatar">NT</div><div><div class="rev-name">Nguyễn Thành</div><div class="rev-date">Hà Nội • 2 tuần trước</div></div></div><div class="rev-stars">★★★★★</div><p class="rev-text">Xe mới, sạch, nhân viên nhiệt tình. Dịch vụ giao xe tận nhà rất tiện lợi. Chắc chắn sẽ quay lại!</p></div>
                <div class="review-card"><div class="review-header"><div class="avatar" style="background:#e0f2fe;color:#0284c7">LH</div><div><div class="rev-name">Linh Hương</div><div class="rev-date">TP.HCM • 1 tháng trước</div></div></div><div class="rev-stars">★★★★★</div><p class="rev-text">Đặt xe cho chuyến phượt Hà Giang, xe Honda Winner X rất ngon. Không cần cọc, thủ tục nhanh!</p></div>
                <div class="review-card"><div class="review-header"><div class="avatar" style="background:#f0fdf4;color:#16a34a">MQ</div><div><div class="rev-name">Minh Quân</div><div class="rev-date">Hà Nội • 3 tuần trước</div></div></div><div class="rev-stars">★★★★★</div><p class="rev-text">Đã thuê 3 lần rồi. Lần nào xe cũng tốt, giá cả hợp lý. Nhân viên hỗ trợ 24/7 rất chu đáo!</p></div>
            </div>
        </section>

        <%-- CTA --%>
        <section class="cta">
            <h2>Sẵn sàng cho <em>hành trình</em> tiếp theo?</h2>
            <p>Đặt xe ngay hôm nay và nhận ưu đãi 15% cho lần thuê đầu tiên.</p>
            <div class="cta-btns">
                <a href="${pageContext.request.contextPath}/motorbikes" class="btn-cta">🏍 Xem danh sách xe</a>
                <a href="${pageContext.request.contextPath}/register" class="btn-cta-out">Đăng ký ngay →</a>
            </div>
        </section>

        <%-- FOOTER --%>
        <footer>
            <div class="footer-grid">
                <div class="footer-brand">
                    <a href="${pageContext.request.contextPath}/home" class="nav-logo" style="color:#fff">
                        <div class="logo-icon">🏍</div>Bike<span style="color:var(--accent)">Rental</span>
                    </a>
                    <p>Dịch vụ thuê xe máy chuyên nghiệp, uy tín hàng đầu Việt Nam. Xe mới, giá tốt, giao tận nơi.</p>
                    <div class="social-links">
                        <a class="soc-btn" href="#">f</a>
                        <a class="soc-btn" href="#">in</a>
                        <a class="soc-btn" href="#">yt</a>
                    </div>
                </div>
                <div class="footer-col"><h4>Dịch vụ</h4><ul><li><a href="#">Thuê xe tự lái</a></li><li><a href="#">Tour xe máy</a></li><li><a href="#">Giao xe tận nơi</a></li><li><a href="#">Bảo hiểm hỏng hóc</a></li></ul></div>
                <div class="footer-col"><h4>Thông tin</h4><ul><li><a href="#">Giới thiệu</a></li><li><a href="#">Chính sách thuê xe</a></li><li><a href="#">Hệ thống cửa hàng</a></li><li><a href="#">Câu hỏi thường gặp</a></li></ul></div>
                <div class="footer-col"><h4>Liên hệ</h4><ul><li><a href="#">📞 0338 023 344</a></li><li><a href="#">✉️ contact@bikerental.vn</a></li><li><a href="#">📍 81 Nguyễn Khả Trạc, HN</a></li><li><a href="#">⏰ Hỗ trợ 24/7</a></li></ul></div>
            </div>
            <div class="footer-bottom">
                <span>© 2026 BikeRental Vietnam. All rights reserved.</span>
                <span>Chính sách bảo mật · Điều khoản</span>
            </div>
        </footer>

        <%-- CHAT WIDGET --%>
        <div class="chat-widget">
            <div class="chat-opts" id="chatOpts">
                <a href="tel:0338023344" class="chat-opt"><div class="opt-icon opt-phone">📞</div>Gọi điện</a>
                <a href="#" class="chat-opt"><div class="opt-icon opt-mess">💬</div>Messenger</a>
                <a href="#" class="chat-opt"><div class="opt-icon opt-zalo">Z</div>Zalo</a>
            </div>
            <button class="chat-btn" id="chatBtn" onclick="toggleChat()">💬</button>
        </div>

        <script>
            // Set ngày mặc định
            const today = new Date(), t1 = new Date(today), t2 = new Date(today);
            t1.setDate(t1.getDate() + 1);
            t2.setDate(t2.getDate() + 3);
            document.getElementById('sd').value = t1.toISOString().split('T')[0];
            document.getElementById('ed').value = t2.toISOString().split('T')[0];

            function toggleChat() {
                const o = document.getElementById('chatOpts'), b = document.getElementById('chatBtn');
                o.classList.toggle('show');
                b.classList.toggle('open');
                b.textContent = o.classList.contains('show') ? '✕' : '💬';
            }

            window.addEventListener('scroll', () => {
                document.querySelector('.navbar').style.boxShadow = window.scrollY > 20 ? '0 2px 20px rgba(0,0,0,.08)' : '';
            });

            // Animation on scroll
            const obs = new IntersectionObserver(entries => {
                entries.forEach(e => {
                    if (e.isIntersecting) {
                        e.target.style.opacity = '1';
                        e.target.style.transform = 'translateY(0)'
                    }
                });
            }, {threshold: .1});
            document.querySelectorAll('.bike-card,.why-card,.tour-card,.review-card,.loc-card').forEach(el => {
                el.style.opacity = '0';
                el.style.transform = 'translateY(20px)';
                el.style.transition = 'opacity .5s ease,transform .5s ease';
                obs.observe(el);
            });

            // Booking tabs
            document.querySelectorAll('.tab').forEach(t => t.addEventListener('click', function () {
                    document.querySelectorAll('.tab').forEach(x => x.classList.remove('active'));
                    this.classList.add('active');
                }));
        </script>
    </body>
</html>
