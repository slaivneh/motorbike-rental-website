package controller;

import dal.UserDAO;
import model.User;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AdminUserServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String action  = req.getParameter("action");
        if ("edit".equals(action)) {
            req.setAttribute("editUser",
                    userDAO.findById(Integer.parseInt(req.getParameter("id"))));
        }

        String keyword = req.getParameter("keyword");
        String role    = req.getParameter("role");
        String status  = req.getParameter("status");

        // FIX LỖI 12 & 14: Mặc định chỉ hiển thị role=user (Khách hàng)
        // Admin & Staff được quản lý ở trang riêng
        if (role == null || role.isEmpty()) role = "user";

        req.setAttribute("users",   userDAO.findAll(keyword, role, status));
        req.setAttribute("keyword", keyword);
        req.setAttribute("role",    role);
        req.setAttribute("status",  status);
        req.getRequestDispatcher("/views/admin/users.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");

        // FIX LỖI 16: Giữ nguyên params sau redirect
        String keyword = req.getParameter("keyword");
        String role    = req.getParameter("role");
        String status  = req.getParameter("status");
        if (role == null || role.isEmpty()) role = "user";

        String redirectUrl = req.getContextPath() + "/admin/users"
                + "?role=" + role
                + (keyword != null && !keyword.isEmpty() ? "&keyword=" + keyword : "")
                + (status  != null && !status.isEmpty()  ? "&status="  + status  : "");

        if ("toggle".equals(action)) {
            userDAO.toggleStatus(Integer.parseInt(req.getParameter("id")));
        } else if ("update".equals(action)) {
            User u = new User();
            u.setId(Integer.parseInt(req.getParameter("id")));
            u.setFullName(req.getParameter("fullName"));
            u.setEmail(req.getParameter("email"));
            u.setPhone(req.getParameter("phone"));
            u.setRole(req.getParameter("role"));
            u.setStatus(req.getParameter("status"));
            userDAO.update(u);
        }

        res.sendRedirect(redirectUrl);
    }
}