package controller;

import dal.BookingDAO;
import dal.MotorbikeDAO;
import model.Booking;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class StaffBookingServlet extends HttpServlet {
    private final BookingDAO   bookingDAO   = new BookingDAO();
    private final MotorbikeDAO motorbikeDAO = new MotorbikeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        String status  = req.getParameter("status");
        List<Booking> bookings = bookingDAO.findAll(keyword, status);
        req.setAttribute("bookings", bookings);
        req.setAttribute("keyword",  keyword);
        req.setAttribute("status",   status);
        req.getRequestDispatcher("/views/staff/bookings.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        req.setCharacterEncoding("UTF-8");
        User   staff     = (User) req.getSession().getAttribute("loggedUser");
        String action    = req.getParameter("action");
        int    bookingId = Integer.parseInt(req.getParameter("bookingId"));

        if ("confirm".equals(action)) {
            bookingDAO.confirm(bookingId, staff.getId());
        } else if ("start".equals(action)) {
            bookingDAO.startRental(bookingId);
            Booking b = bookingDAO.findById(bookingId);
            if (b != null) motorbikeDAO.updateStatus(b.getMotorbikeId(), "rented");
        }
        res.sendRedirect(req.getContextPath() + "/staff/bookings");
    }
}
