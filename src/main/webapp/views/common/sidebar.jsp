<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    model.User __su = (model.User) session.getAttribute("loggedUser");
    boolean isAdmin = __su != null && __su.isAdmin();
    String ctx = request.getContextPath();
    String sp  = request.getServletPath();
%>
<aside class="sidebar">
    <ul class="sidebar-menu">

        <!-- ===== TỔNG QUAN ===== -->
        <li class="sidebar-section">Tổng quan</li>
        <% if (isAdmin) { %>
        <li><a class="nav-link <%=sp.contains("/admin/dashboard")?"active":""%>"
               href="<%=ctx%>/admin/dashboard">
            <i class="fa fa-gauge-high"></i> Dashboard
        </a></li>
        <% } else { %>
        <li><a class="nav-link <%=sp.contains("/staff/dashboard")?"active":""%>"
               href="<%=ctx%>/staff/dashboard">
            <i class="fa fa-gauge-high"></i> Dashboard
        </a></li>
        <% } %>

        <!-- ===== QUẢN LÝ ===== -->
        <li class="sidebar-section">Quản lý</li>
        <% if (isAdmin) { %>
        <li><a class="nav-link <%=sp.contains("/admin/categories")?"active":""%>"
               href="<%=ctx%>/admin/categories">
            <i class="fa fa-tags"></i> Danh mục xe
        </a></li>
        <% } %>
        <li><a class="nav-link <%=sp.contains("/staff/motorbikes")?"active":""%>"
               href="<%=ctx%>/staff/motorbikes">
            <i class="fa fa-motorcycle"></i> Danh sách xe
        </a></li>
        <li><a class="nav-link <%=sp.contains("/admin/tours")?"active":""%>"
               href="<%=ctx%>/admin/tours">
            <i class="fa fa-map"></i> Tour xe máy
        </a></li>
        <li><a class="nav-link <%=sp.contains("/admin/insurance")?"active":""%>"
               href="<%=ctx%>/admin/insurance">
            <i class="fa fa-shield-halved"></i> Bảo hiểm xe
        </a></li>
        <li><a class="nav-link <%=sp.contains("/admin/locations")?"active":""%>"
               href="<%=ctx%>/admin/locations">
            <i class="fa fa-location-dot"></i> Cơ sở / Địa điểm
        </a></li>
        <li><a class="nav-link <%=sp.contains("/staff/bookings")?"active":""%>"
               href="<%=ctx%>/staff/bookings">
            <i class="fa fa-calendar-check"></i> Quản lý đặt xe
        </a></li>
        <li><a class="nav-link <%=sp.contains("/staff/return")?"active":""%>"
               href="<%=ctx%>/staff/return">
            <i class="fa fa-rotate-left"></i> Trả xe
        </a></li>

        <!-- ===== TÀI KHOẢN (chỉ admin) ===== -->
        <% if (isAdmin) { %>
        <li class="sidebar-section">Tài khoản</li>
        <li><a class="nav-link <%=sp.contains("/admin/users")?"active":""%>"
               href="<%=ctx%>/admin/users">
            <i class="fa fa-users"></i> Khách hàng
        </a></li>
        <li><a class="nav-link <%=sp.contains("/admin/staff")?"active":""%>"
               href="<%=ctx%>/admin/staff">
            <i class="fa fa-user-tie"></i> Nhân viên
        </a></li>
        <% } %>

        <!-- ===== HỆ THỐNG ===== -->
        <li class="sidebar-section">Hệ thống</li>
        <% if (isAdmin) { %>
        <li><a class="nav-link <%=sp.contains("/admin/settings")?"active":""%>"
               href="<%=ctx%>/admin/settings">
            <i class="fa fa-gear"></i> Cài đặt
        </a></li>
        <% } %>
        <li><a class="nav-link <%=sp.contains("/admin/profile")||sp.contains("/staff/profile")?"active":""%>"
               href="<%=ctx%>/<%= isAdmin ? "admin" : "staff" %>/profile">
            <i class="fa fa-user-pen"></i> Hồ sơ / Mật khẩu
        </a></li>
        <li><a class="nav-link" href="<%=ctx%>/home">
            <i class="fa fa-house"></i> Trang chủ
        </a></li>
        <li><a class="nav-link" href="<%=ctx%>/logout">
            <i class="fa fa-right-from-bracket"></i> Đăng xuất
        </a></li>

    </ul>
</aside>