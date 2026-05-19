<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    model.User __u = (model.User) session.getAttribute("loggedUser");
    String __path  = request.getServletPath();
%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>${param.title != null ? param.title.concat(' | ') : ''}BikeRental</title>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link href="https://fonts.googleapis.com/css2?family=Lexend:wght@400;600;700;800&family=DM+Sans:ital,wght@0,400;0,500;0,600;1,400&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    </head>
    <body>

        <nav class="navbar">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/home">
                <i class="fa-solid fa-motorcycle"></i>
                Bike<span class="brand-dot">Rental</span>
            </a>

            <ul class="navbar-nav">
                <% if (__u == null) { %>
                <li><a class="nav-link" href="${pageContext.request.contextPath}/home">Trang chủ</a></li>
                <li><a class="nav-link" href="${pageContext.request.contextPath}/motorbikes">Xe cho thuê</a></li>
                <li><a class="nav-link" href="${pageContext.request.contextPath}/login">Đăng nhập</a></li>
                <li><a class="nav-link nav-btn" href="${pageContext.request.contextPath}/register">Đăng ký</a></li>
                    <% } else if (__u.isAdmin()) { %>
                <li><a class="nav-link" href="${pageContext.request.contextPath}/home">Trang chủ</a></li>
                <li><a class="nav-link" href="${pageContext.request.contextPath}/motorbikes">Xe cho thuê</a></li>
                <li><a class="nav-link" href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
                <li><a class="nav-link" href="${pageContext.request.contextPath}/user/profile"><i class="fa fa-user-circle"></i> <%=__u.getFullName()%></a></li>
                <li><a class="nav-link nav-btn" href="${pageContext.request.contextPath}/logout"><i class="fa fa-right-from-bracket"></i></a></li>
                        <% } else if (__u.isStaff()) { %>
                <li><a class="nav-link" href="${pageContext.request.contextPath}/home">Trang chủ</a></li>
                <li><a class="nav-link" href="${pageContext.request.contextPath}/motorbikes">Xe cho thuê</a></li>
                <li><a class="nav-link" href="${pageContext.request.contextPath}/staff/dashboard">Dashboard</a></li>
                <li><a class="nav-link" href="${pageContext.request.contextPath}/user/profile"><i class="fa fa-user-circle"></i> <%=__u.getFullName()%></a></li>
                <li><a class="nav-link nav-btn" href="${pageContext.request.contextPath}/logout"><i class="fa fa-right-from-bracket"></i></a></li>
                        <% } else { %>
                <li><a class="nav-link" href="${pageContext.request.contextPath}/home">Trang chủ</a></li>
                <li><a class="nav-link" href="${pageContext.request.contextPath}/motorbikes">Xe cho thuê</a></li>
                <li><a class="nav-link" href="${pageContext.request.contextPath}/user/rental-history">Lịch sử</a></li>
                <li><a class="nav-link" href="${pageContext.request.contextPath}/user/profile"><i class="fa fa-user-circle"></i> <%=__u.getFullName()%></a></li>
                <li><a class="nav-link nav-btn" href="${pageContext.request.contextPath}/logout">Đăng xuất</a></li>
                    <% } %>
            </ul>
        </nav>
