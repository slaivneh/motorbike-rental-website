package controller;

import dal.BookingDAO;
import dal.InsuranceDAO;
import model.Booking;
import model.Insurance;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;

public class InsuranceServlet extends HttpServlet {
    private final InsuranceDAO insuranceDAO = new InsuranceDAO();
    private final BookingDAO   bookingDAO   = new BookingDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String bidParam = req.getParameter("bookingId");
        if (bidParam == null) {
            res.sendRedirect(req.getContextPath() + "/user/rental-history");
            return;
        }
        Booking booking = bookingDAO.getById(Integer.parseInt(bidParam));
        if (booking == null) { res.sendError(404); return; }

        if (!"pending".equals(booking.getStatus())) {
            req.setAttribute("error", "Chi co the thay doi bao hiem cho don dang cho duyet.");
        }

        // Tinh so ngay de JSP hien thi
        long days = calcDays(booking);
        BigDecimal bikeCost = booking.getTotalPrice()
                .subtract(booking.getInsuranceCost() != null ? booking.getInsuranceCost() : BigDecimal.ZERO);

        req.setAttribute("booking", booking);
        req.setAttribute("insurancePackages", insuranceDAO.getAllActive());
        req.setAttribute("days", days);
        req.setAttribute("bikeCost", bikeCost);
        req.getRequestDispatcher("/views/user/insurance.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        User loggedUser = (User) req.getSession().getAttribute("loggedUser");

        int    bookingId = Integer.parseInt(req.getParameter("bookingId"));
        String insParam  = req.getParameter("insuranceId");
        int    insId     = (insParam != null && !insParam.isEmpty()) ? Integer.parseInt(insParam) : 0;

        Booking booking = bookingDAO.getById(bookingId);
        if (booking == null || booking.getUserId() != loggedUser.getId()) {
            res.sendError(403); return;
        }
        if (!"pending".equals(booking.getStatus())) {
            res.sendRedirect(req.getContextPath() + "/user/rental-history");
            return;
        }

        long days = calcDays(booking);

        BigDecimal bikeCost = booking.getTotalPrice()
                .subtract(booking.getInsuranceCost() != null ? booking.getInsuranceCost() : BigDecimal.ZERO);
        BigDecimal insCost = BigDecimal.ZERO;

        if (insId > 0) {
            Insurance ins = insuranceDAO.getById(insId);
            if (ins != null) insCost = ins.getPricePerDay().multiply(BigDecimal.valueOf(days));
        }

        BigDecimal newTotal = bikeCost.add(insCost);
        bookingDAO.updateInsurance(bookingId,
                insId > 0 ? insId : null,
                insId > 0 ? insCost : null,
                newTotal);

        res.sendRedirect(req.getContextPath() + "/user/rental-history?insUpdated=1");
    }

    /**
     * Tinh so ngay thue -- dung java.sql.Date.getTime() de tranh loi
     * "java.sql.Date cannot be converted to java.time.temporal.Temporal"
     */
    private long calcDays(Booking booking) {
        if (booking.getStartDate() == null || booking.getEndDate() == null) return 1;
        long diff = booking.getEndDate().getTime() - booking.getStartDate().getTime();
        return Math.max(1, diff / (1000L * 60 * 60 * 24));
    }
}