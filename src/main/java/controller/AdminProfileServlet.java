package controller;

import dal.UserDAO;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AdminProfileServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.getRequestDispatcher("/views/common/profile.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        User user   = (User) req.getSession().getAttribute("loggedUser");
        String action = req.getParameter("action");
        String role   = user.getRole(); // "admin" hoặc "staff"

        if ("changePassword".equals(action)) {
            String oldPass = req.getParameter("oldPassword");
            String newPass = req.getParameter("newPassword");
            String confirm = req.getParameter("confirmNew");

            if (!oldPass.equals(user.getPassword())) {
                req.setAttribute("error", "Mật khẩu cũ không đúng.");
            } else if (!newPass.equals(confirm)) {
                req.setAttribute("error", "Mật khẩu xác nhận không khớp.");
            } else if (newPass.length() < 6) {
                req.setAttribute("error", "Mật khẩu mới phải ít nhất 6 ký tự.");
            } else {
                userDAO.changePassword(user.getId(), newPass);
                user.setPassword(newPass);
                req.getSession().setAttribute("loggedUser", user);
                req.setAttribute("success", "Đổi mật khẩu thành công.");
            }
        } else if ("updateProfile".equals(action)) {
            user.setFullName(req.getParameter("fullName"));
            user.setEmail(req.getParameter("email"));
            user.setPhone(req.getParameter("phone"));
            user.setAddress(req.getParameter("address"));
            userDAO.updateProfile(user);
            req.getSession().setAttribute("loggedUser", user);
            req.setAttribute("success", "Cập nhật thông tin thành công.");
        }

        // Redirect về đúng profile theo role
        String next = "admin".equals(role) ? "/views/common/profile.jsp" : "/views/common/profile.jsp";
        req.getRequestDispatcher(next).forward(req, res);
    }
}