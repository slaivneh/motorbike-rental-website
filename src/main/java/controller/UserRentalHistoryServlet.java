package controller;

import dal.BookingDAO;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class UserRentalHistoryServlet extends HttpServlet {
    private final BookingDAO bookingDAO = new BookingDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedUser");
        req.setAttribute("bookings", bookingDAO.findByUser(user.getId()));
        req.getRequestDispatcher("/views/user/rental-history.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        User user = (User) req.getSession().getAttribute("loggedUser");
        int bookingId = Integer.parseInt(req.getParameter("bookingId"));
        bookingDAO.cancel(bookingId, user.getId());
        res.sendRedirect(req.getContextPath() + "/user/rental-history");
    }
}
