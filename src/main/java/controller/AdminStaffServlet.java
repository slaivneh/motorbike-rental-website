package controller;

import dal.UserDAO;
import model.User;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AdminStaffServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setAttribute("staffList", userDAO.findByRole("staff"));
        req.getRequestDispatcher("/views/admin/staff.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");

        if ("toggle".equals(action)) {
            userDAO.toggleStatus(Integer.parseInt(req.getParameter("id")));
            // FIX LỖI 16: redirect đơn giản, giữ nguyên trang
            res.sendRedirect(req.getContextPath() + "/admin/staff");
            return;
        }

        if ("add".equals(action)) {
            String username = req.getParameter("username");
            String email    = req.getParameter("email");
            String password = req.getParameter("password");
            String fullName = req.getParameter("fullName");
            String phone    = req.getParameter("phone");

            if (username == null || username.trim().isEmpty() ||
                password == null || password.trim().isEmpty() ||
                fullName == null || fullName.trim().isEmpty()) {
                req.setAttribute("error", "Vui lòng điền đầy đủ thông tin bắt buộc.");
                req.setAttribute("staffList", userDAO.findByRole("staff"));
                req.getRequestDispatcher("/views/admin/staff.jsp").forward(req, res);
                return;
            }

            if (userDAO.usernameExists(username.trim())) {
                req.setAttribute("error", "Tên đăng nhập '" + username + "' đã tồn tại!");
                req.setAttribute("staffList", userDAO.findByRole("staff"));
                req.getRequestDispatcher("/views/admin/staff.jsp").forward(req, res);
                return;
            }

            if (email != null && !email.trim().isEmpty() && userDAO.emailExists(email.trim())) {
                req.setAttribute("error", "Email '" + email + "' đã được sử dụng!");
                req.setAttribute("staffList", userDAO.findByRole("staff"));
                req.getRequestDispatcher("/views/admin/staff.jsp").forward(req, res);
                return;
            }

            User u = new User();
            u.setUsername(username.trim());
            u.setPassword(password);
            u.setEmail(email != null ? email.trim() : "");
            u.setFullName(fullName.trim());
            u.setPhone(phone != null ? phone.trim() : "");
            u.setRole("staff");
            u.setStatus("active");

            if (userDAO.save(u)) {
                res.sendRedirect(req.getContextPath() + "/admin/staff?added=1");
            } else {
                req.setAttribute("error", "Tạo tài khoản thất bại. Vui lòng thử lại!");
                req.setAttribute("staffList", userDAO.findByRole("staff"));
                req.getRequestDispatcher("/views/admin/staff.jsp").forward(req, res);
            }
            return;
        }

        res.sendRedirect(req.getContextPath() + "/admin/staff");
    }
}