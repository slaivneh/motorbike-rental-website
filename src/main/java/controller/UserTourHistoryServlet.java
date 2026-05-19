package controller;

import dal.TourDAO;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class UserTourHistoryServlet extends HttpServlet {
    private final TourDAO tourDAO = new TourDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedUser");
        req.setAttribute("tourBookings", tourDAO.getBookingsByUser(user.getId()));
        req.getRequestDispatcher("/views/user/tour-history.jsp").forward(req, res);
    }
}