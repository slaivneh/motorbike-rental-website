package controller;

import dal.UserDAO;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class RegisterServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.getRequestDispatcher("/views/common/register.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String confirm  = req.getParameter("confirmPassword");
        String email    = req.getParameter("email");
        String fullName = req.getParameter("fullName");
        String phone    = req.getParameter("phone");

        if (!password.equals(confirm)) {
            req.setAttribute("error", "Mật khẩu xác nhận không khớp.");
            req.getRequestDispatcher("/views/common/register.jsp").forward(req, res);
            return;
        }
        if (userDAO.usernameExists(username)) {
            req.setAttribute("error", "Tên đăng nhập đã tồn tại.");
            req.getRequestDispatcher("/views/common/register.jsp").forward(req, res);
            return;
        }
        if (userDAO.emailExists(email)) {
            req.setAttribute("error", "Email đã được sử dụng.");
            req.getRequestDispatcher("/views/common/register.jsp").forward(req, res);
            return;
        }

        User u = new User();
        u.setUsername(username);
        u.setPassword(password);
        u.setEmail(email);
        u.setFullName(fullName);
        u.setPhone(phone);

        if (userDAO.register(u)) {
            req.setAttribute("success", "Đăng ký thành công! Hãy đăng nhập.");
            req.getRequestDispatcher("/views/common/login.jsp").forward(req, res);
        } else {
            req.setAttribute("error", "Đăng ký thất bại. Vui lòng thử lại.");
            req.getRequestDispatcher("/views/common/register.jsp").forward(req, res);
        }
    }
}
