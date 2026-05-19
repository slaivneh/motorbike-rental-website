package controller;

import dal.BookingDAO;
import dal.MotorbikeDAO;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class StaffDashboardServlet extends HttpServlet {
    private final BookingDAO   bookingDAO   = new BookingDAO();
    private final MotorbikeDAO motorbikeDAO = new MotorbikeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setAttribute("pendingCount",   bookingDAO.countByStatus("pending"));
        req.setAttribute("ongoingCount",   bookingDAO.countByStatus("ongoing"));
        req.setAttribute("confirmedCount", bookingDAO.countByStatus("confirmed"));
        req.setAttribute("availableCount", motorbikeDAO.countByStatus("available"));
        req.setAttribute("ongoingBookings", bookingDAO.findOngoing());
        req.setAttribute("recentBookings",  bookingDAO.findAll(null, "pending"));
        req.getRequestDispatcher("/views/staff/dashboard.jsp").forward(req, res);
    }
}
