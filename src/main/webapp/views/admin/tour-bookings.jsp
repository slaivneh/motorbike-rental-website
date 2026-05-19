<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html><html lang="vi"><head>
        <meta charset="UTF-8"><title>Don dat tour - Admin</title>
        <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800&display=swap" rel="stylesheet">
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
                --sidebar:220px
            }
            body{
                font-family:'Plus Jakarta Sans',sans-serif;
                background:var(--gray-50);
                display:flex;
                min-height:100vh
            }
            .sidebar{
                width:var(--sidebar);
                background:var(--black);
                padding:1.5rem 0;
                display:flex;
                flex-direction:column;
                position:fixed;
                top:0;
                left:0;
                bottom:0;
                overflow-y:auto
            }
            .s-logo{
                padding:0 1.5rem 2rem;
                font-size:1.3rem;
                font-weight:800;
                color:#fff;
                font-family:serif
            }
            .s-logo span{
                color:var(--accent)
            }
            .s-nav a{
                display:flex;
                align-items:center;
                gap:10px;
                padding:.75rem 1.5rem;
                color:rgba(255,255,255,.6);
                text-decoration:none;
                font-size:.875rem;
                font-weight:500;
                transition:all .2s
            }
            .s-nav a:hover,.s-nav a.active{
                color:#fff;
                background:rgba(255,255,255,.08)
            }
            .s-nav a.active{
                border-right:3px solid var(--accent)
            }
            .main{
                margin-left:var(--sidebar);
                flex:1;
                padding:2rem
            }
            h1{
                font-size:1.5rem;
                font-weight:800;
                margin-bottom:2rem
            }
            table{
                width:100%;
                background:#fff;
                border-radius:14px;
                border-collapse:collapse;
                border:1px solid var(--gray-100)
            }
            th{
                background:var(--gray-50);
                padding:12px 16px;
                text-align:left;
                font-size:.75rem;
                font-weight:700;
                color:var(--gray-400);
                text-transform:uppercase;
                letter-spacing:.5px
            }
            td{
                padding:12px 16px;
                border-top:1px solid var(--gray-100);
                font-size:.875rem;
                vertical-align:middle
            }
            tr:hover td{
                background:#fafafa
            }
            .sb{
                display:inline-flex;
                padding:4px 10px;
                border-radius:50px;
                font-size:.72rem;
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
            select.ss{
                padding:4px 8px;
                border-radius:6px;
                border:1px solid #e5e7eb;
                font-size:.8rem;
                font-family:inherit
            }
        </style></head><body>
        <aside class="sidebar">
            <div class="s-logo">&#x1F3CD; Bike<span>Rental</span></div>
            <nav class="s-nav">
                <a href="${pageContext.request.contextPath}/admin/dashboard">&#x1F4CA; Dashboard</a>
                <a href="${pageContext.request.contextPath}/admin/motorbikes">&#x1F3CD; Quản lý xe</a>
                <a href="${pageContext.request.contextPath}/admin/bookings">&#x1F4CB; Đơn thuê xe</a>
                <a href="${pageContext.request.contextPath}/admin/tours">&#x1F5FA; Tour xe máy</a>
                <a href="${pageContext.request.contextPath}/admin/tours?view=bookings" class="active">&#x1F4DD; Don dat tour</a>
                <a href="${pageContext.request.contextPath}/admin/categories">&#x1F3F7; Danh muc xe</a>
                <a href="${pageContext.request.contextPath}/admin/insurance">&#x1F6E1; Bảo hiểm</a>
                <a href="${pageContext.request.contextPath}/admin/locations">&#x1F4CD; Cơ sở</a>
                <a href="${pageContext.request.contextPath}/admin/users">&#x1F465; Khách hàng</a>
                <a href="${pageContext.request.contextPath}/admin/staff">&#x1F464; Nhân viên</a>
                <a href="${pageContext.request.contextPath}/logout" style="margin-top:auto">&#x1F6AA; Đăng xuất</a>
            </nav>
        </aside>
        <main class="main">
            <h1>&#x1F4DD; Don dat tour xe máy</h1>
            <table>
                <thead><tr><th>#</th><th>Tour</th><th>Khách hàng</th><th>Ngày đi</th><th>Số người</th><th>Tong tien</th><th>Liên hệ</th><th>Trạng thái</th></tr></thead>
                <tbody>
                    <c:forEach var="b" items="${tourBookings}">
                        <tr>
                            <td>#${b.id}</td>
                            <td><strong>${b.tourName}</strong></td>
                            <td>${b.userFullName}</td>
                            <td>${b.tourDate}</td>
                            <td>${b.numberOfPeople} người</td>
                            <td><strong style="color:#e84d1c"><fmt:formatNumber value="${b.totalPrice}" pattern="#,##0"/>d</strong></td>
                            <td style="font-size:.8rem">${b.contactPhone}</td>
                            <td>
                                <form method="post" action="${pageContext.request.contextPath}/admin/tours" style="display:inline">
                                    <input type="hidden" name="action" value="updateBooking">
                                    <input type="hidden" name="id" value="${b.id}">
                                    <select name="status" class="ss" onchange="this.form.submit()">
                                        <option value="pending"   ${b.status=='pending'  ?'selected':''}>Cho xác nhận</option>
                                        <option value="confirmed" ${b.status=='confirmed'?'selected':''}>Da xác nhận</option>
                                        <option value="completed" ${b.status=='completed'?'selected':''}>Hoàn thành</option>
                                        <option value="cancelled" ${b.status=='cancelled'?'selected':''}>Đã hủy</option>
                                    </select>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </main></body></html>
