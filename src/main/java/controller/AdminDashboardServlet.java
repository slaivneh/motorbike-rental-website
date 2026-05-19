package controller;

import dal.BookingDAO;
import dal.MotorbikeDAO;
import dal.UserDAO;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AdminDashboardServlet extends HttpServlet {
    private final BookingDAO   bookingDAO   = new BookingDAO();
    private final MotorbikeDAO motorbikeDAO = new MotorbikeDAO();
    private final UserDAO      userDAO      = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setAttribute("totalRevenue",     bookingDAO.totalRevenue());
        req.setAttribute("monthRevenue",     bookingDAO.revenueThisMonth());
        req.setAttribute("pendingCount",     bookingDAO.countByStatus("pending"));
        req.setAttribute("ongoingCount",     bookingDAO.countByStatus("ongoing"));
        req.setAttribute("completedCount",   bookingDAO.countByStatus("completed"));
        req.setAttribute("availableCount",   motorbikeDAO.countByStatus("available"));
        req.setAttribute("rentedCount",      motorbikeDAO.countByStatus("rented"));
        req.setAttribute("maintenanceCount", motorbikeDAO.countByStatus("maintenance"));
        req.setAttribute("userCount",        userDAO.countByRole("user"));
        req.setAttribute("staffCount",       userDAO.countByRole("staff"));
        req.setAttribute("recentBookings",   bookingDAO.findAll(null, null));
        req.getRequestDispatcher("/views/admin/dashboard.jsp").forward(req, res);
    }
}
