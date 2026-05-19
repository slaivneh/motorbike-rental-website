package controller;

import dal.UserDAO;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class UserProfileServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.getRequestDispatcher("/views/user/profile.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        User user   = (User) req.getSession().getAttribute("loggedUser");
        String action = req.getParameter("action");

        if ("changePassword".equals(action)) {
            String oldPass = req.getParameter("oldPassword");
            String newPass = req.getParameter("newPassword");
            if (!oldPass.equals(user.getPassword())) {
                req.setAttribute("error", "Mật khẩu cũ không đúng.");
            } else {
                userDAO.changePassword(user.getId(), newPass);
                user.setPassword(newPass);
                req.getSession().setAttribute("loggedUser", user);
                req.setAttribute("success", "Đổi mật khẩu thành công.");
            }
        } else {
            user.setFullName(req.getParameter("fullName"));
            user.setEmail(req.getParameter("email"));
            user.setPhone(req.getParameter("phone"));
            user.setAddress(req.getParameter("address"));
            user.setIdCard(req.getParameter("idCard"));
            userDAO.updateProfile(user);
            req.getSession().setAttribute("loggedUser", user);
            req.setAttribute("success", "Cập nhật thông tin thành công.");
        }
        req.getRequestDispatcher("/views/user/profile.jsp").forward(req, res);
    }
}
