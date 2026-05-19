package controller;

import model.User;

import jakarta.servlet.*;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Phân quyền 3 role: user / staff / admin
 * Tất cả mapping được khai báo trong web.xml
 */
public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig config) throws ServletException {}

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest  request  = (HttpServletRequest)  req;
        HttpServletResponse response = (HttpServletResponse) res;
        HttpSession session = request.getSession(false);

        String path = request.getServletPath();
        User user = (session != null) ? (User) session.getAttribute("loggedUser") : null;

        // --- Chưa đăng nhập → redirect login
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // --- Phân quyền theo path prefix ---
        if (path.startsWith("/admin/")) {
            boolean isExtraPathForStaff
                    = path.contains("/admin/categories")
                    || path.contains("/admin/insurance")
                    || path.contains("/admin/locations")
                    || path.contains("/admin/motorbike-from")
                    || path.contains("/admin/motorbikes")
                    || path.contains("/admin/tour-bookings")
                    || path.contains("/admin/tours");
            if (!user.isAdmin()) {
                if(user.isStaff() && isExtraPathForStaff){
                    
                }else{
                request.getRequestDispatcher("/views/common/403.jsp").forward(request, response);
                return;
                }
            }
        } else if (path.startsWith("/staff/")) {
            if (!user.isStaff() && !user.isAdmin()) {
                request.getRequestDispatcher("/views/common/403.jsp").forward(request, response);
                return;
            }
        } else if (path.startsWith("/user/")) {
            if (!user.isUser() && !user.isStaff() && !user.isAdmin()) {
                request.getRequestDispatcher("/views/common/403.jsp").forward(request, response);
                return;
            }
        }

        chain.doFilter(req, res);
    }

    @Override
    public void destroy() {}
}
