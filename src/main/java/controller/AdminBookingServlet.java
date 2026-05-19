package controller;

import dal.BookingDAO;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AdminBookingServlet extends HttpServlet {
    private final BookingDAO bookingDAO = new BookingDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        String status  = req.getParameter("status");
        req.setAttribute("bookings", bookingDAO.findAll(keyword, status));
        req.setAttribute("keyword", keyword);
        req.setAttribute("status", status);
        req.getRequestDispatcher("/views/admin/bookings.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        String action    = req.getParameter("action");
        int    bookingId = Integer.parseInt(req.getParameter("bookingId"));

        // FIX LỖI 10: Thêm quyền confirm cho admin
        if ("cancel".equals(action)) {
            bookingDAO.cancelByAdmin(bookingId);
        } else if ("confirm".equals(action)) {
            // Admin xác nhận đơn - staffId = 0 (hệ thống)
            bookingDAO.confirm(bookingId, 0);
        } else if ("start".equals(action)) {
            bookingDAO.startRental(bookingId);
        }

        res.sendRedirect(req.getContextPath() + "/admin/bookings");
    }
}