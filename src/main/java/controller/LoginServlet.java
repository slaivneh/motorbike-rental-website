package controller;

import dal.UserDAO;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class LoginServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("loggedUser") != null) {
            redirectByRole((User) session.getAttribute("loggedUser"), req, res);
            return;
        }
        req.getRequestDispatcher("/views/common/login.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String username = req.getParameter("username");
        String password = req.getParameter("password");

        User user = userDAO.login(username, password);
        if (user == null) {
            req.setAttribute("error", "Tên đăng nhập hoặc mật khẩu không đúng.");
            req.getRequestDispatcher("/views/common/login.jsp").forward(req, res);
            return;
        }
        HttpSession session = req.getSession(true);
        session.setAttribute("loggedUser", user);
        session.setMaxInactiveInterval(60 * 60);
        redirectByRole(user, req, res);
    }

    private void redirectByRole(User u, HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        String ctx = req.getContextPath();
        if (u.isAdmin())  { res.sendRedirect(ctx + "/admin/dashboard"); return; }
        if (u.isStaff())  { res.sendRedirect(ctx + "/staff/dashboard"); return; }
        res.sendRedirect(ctx + "/home");
    }
}
