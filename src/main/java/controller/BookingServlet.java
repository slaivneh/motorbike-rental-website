package controller;

import dal.BookingDAO;
import dal.InsuranceDAO;
import dal.MotorbikeDAO;
import model.Booking;
import model.Insurance;
import model.Motorbike;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Date;

public class BookingServlet extends HttpServlet {
    private final MotorbikeDAO  motorbikeDAO  = new MotorbikeDAO();
    private final BookingDAO    bookingDAO    = new BookingDAO();
    private final InsuranceDAO  insuranceDAO  = new InsuranceDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String idStr = req.getParameter("motorbikeId");
        if (idStr == null) { res.sendRedirect(req.getContextPath() + "/motorbikes"); return; }
        try {
            Motorbike bike = motorbikeDAO.findById(Integer.parseInt(idStr));
            if (bike == null || !bike.isAvailable()) {
                res.sendRedirect(req.getContextPath() + "/motorbikes"); return;
            }
            req.setAttribute("bike", bike);
            req.setAttribute("insurancePackages", insuranceDAO.getAllActive());
            req.getRequestDispatcher("/views/user/booking.jsp").forward(req, res);
        } catch (NumberFormatException e) { res.sendError(400); }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        User user = (User) req.getSession().getAttribute("loggedUser");

        try {
            int    motorbikeId   = Integer.parseInt(req.getParameter("motorbikeId"));
            Date   startDate     = Date.valueOf(req.getParameter("startDate"));
            Date   endDate       = Date.valueOf(req.getParameter("endDate"));
            String pickupAddress = req.getParameter("pickupLocation");
            String notes         = req.getParameter("notes");

            // Insurance (optional)
            String insParam = req.getParameter("insuranceId");
            int insId = (insParam != null && !insParam.isEmpty()) ? Integer.parseInt(insParam) : 0;

            if (!endDate.after(startDate)) {
                req.setAttribute("error", "Ngay tra phai sau ngay nhan.");
                doGet(req, res); return;
            }
            Motorbike bike = motorbikeDAO.findById(motorbikeId);
            if (bike == null || !bike.isAvailable()) {
                req.setAttribute("error", "Xe khong con trong."); doGet(req, res); return;
            }
            if (bookingDAO.isMotorbikeBooked(motorbikeId, startDate, endDate)) {
                req.setAttribute("error", "Xe da duoc dat trong khoang thoi gian nay."); doGet(req, res); return;
            }

            long days = Math.max(1, (endDate.getTime() - startDate.getTime()) / (1000 * 60 * 60 * 24));
            BigDecimal bikeTotal = bike.getPricePerDay().multiply(BigDecimal.valueOf(days));

            // Tinh phi bao hiem
            BigDecimal insCost = BigDecimal.ZERO;
            if (insId > 0) {
                Insurance ins = insuranceDAO.getById(insId);
                if (ins != null) insCost = ins.getPricePerDay().multiply(BigDecimal.valueOf(days));
            }

            Booking booking = new Booking();
            booking.setUserId(user.getId());
            booking.setMotorbikeId(motorbikeId);
            booking.setStartDate(startDate);
            booking.setEndDate(endDate);
            booking.setTotalPrice(bikeTotal.add(insCost));
            booking.setPickupAddress(pickupAddress);
            booking.setNotes(notes);
            if (insId > 0) {
                booking.setInsuranceId(insId);
                booking.setInsuranceCost(insCost);
            }

            if (bookingDAO.create(booking)) {
                req.getSession().setAttribute("successMsg", "Dat xe thanh cong! Cho nhan vien xac nhan.");
                res.sendRedirect(req.getContextPath() + "/user/rental-history");
            } else {
                req.setAttribute("error", "Dat xe that bai."); doGet(req, res);
            }
        } catch (Exception e) {
            req.setAttribute("error", "Du lieu khong hop le: " + e.getMessage());
            doGet(req, res);
        }
    }
}
