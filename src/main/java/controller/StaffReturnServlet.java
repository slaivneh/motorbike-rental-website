package controller;

import dal.BookingDAO;
import dal.MotorbikeDAO;
import model.Booking;
import model.User;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class StaffReturnServlet extends HttpServlet {
    private final BookingDAO    bookingDAO    = new BookingDAO();
    private final MotorbikeDAO motorbikeDAO = new MotorbikeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String idStr = req.getParameter("bookingId");
        if (idStr != null) {
            Booking b = bookingDAO.findById(Integer.parseInt(idStr));
            // FIX LỖI 21: Chỉ cho phép xử lý trả xe nếu đơn đang ở trạng thái 'ongoing'
            if (b != null && "ongoing".equals(b.getStatus())) {
                req.setAttribute("booking", b);
            }
        }
        // Danh sách xe đang được thuê (ongoing) - sẽ tự cập nhật sau khi hoàn tất
        req.setAttribute("ongoingList", bookingDAO.findOngoing());
        req.getRequestDispatcher("/views/staff/return.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        req.setCharacterEncoding("UTF-8");
        User   staff      = (User) req.getSession().getAttribute("loggedUser");
        int    bookingId  = Integer.parseInt(req.getParameter("bookingId"));
        String staffNotes = req.getParameter("staffNotes");

        Booking b = bookingDAO.findById(bookingId);
        // FIX LỖI 21: Sau khi completeReturn thành công:
        // - Booking chuyển sang 'completed' → findOngoing() sẽ không trả về nữa
        // - Motorbike chuyển sang 'available'
        if (b != null && bookingDAO.completeReturn(bookingId, staff.getId(), staffNotes)) {
            motorbikeDAO.updateStatus(b.getMotorbikeId(), "available");
        }

        // Redirect về trang return để refresh list → booking đã xử lý sẽ biến mất
        res.sendRedirect(req.getContextPath() + "/staff/return");
    }
}