package controller;

import dal.TourDAO;
import model.Tour;
import model.TourBooking;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Date;

public class TourServlet extends HttpServlet {
    private final TourDAO tourDAO = new TourDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String idParam = req.getParameter("id");
        if (idParam == null) {
            req.setAttribute("tours", tourDAO.getActive());
            req.getRequestDispatcher("/views/common/tours.jsp").forward(req, res);
            return;
        }
        Tour tour = tourDAO.getById(Integer.parseInt(idParam));
        if (tour == null) { res.sendError(404); return; }
        req.setAttribute("tour", tour);
        req.getRequestDispatcher("/views/common/tour-detail.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        User user = (User) req.getSession().getAttribute("loggedUser");
        if (user == null) {
            res.sendRedirect(req.getContextPath() + "/login"); return;
        }

        try {
            int    tourId  = Integer.parseInt(req.getParameter("tourId"));
            Date   date    = Date.valueOf(req.getParameter("tourDate"));
            int    people  = Integer.parseInt(req.getParameter("numberOfPeople"));
            String name    = req.getParameter("contactName");
            String phone   = req.getParameter("contactPhone");
            String notes   = req.getParameter("notes");

            Tour tour = tourDAO.getById(tourId);
            BigDecimal total = tour.getPricePerPerson().multiply(BigDecimal.valueOf(people));

            TourBooking b = new TourBooking();
            b.setTourId(tourId);
            b.setUserId(user.getId());
            b.setTourDate(date);
            b.setNumberOfPeople(people);
            b.setTotalPrice(total);
            b.setContactName(name != null ? name : user.getFullName());
            b.setContactPhone(phone != null ? phone : user.getPhone());
            b.setNotes(notes);

            if (tourDAO.createBooking(b)) {
                res.sendRedirect(req.getContextPath() + "/user/tour-history?booked=1");
            } else {
                req.setAttribute("error", "Dat tour that bai, vui long thu lai.");
                req.setAttribute("tour", tour);
                req.getRequestDispatcher("/views/common/tour-detail.jsp").forward(req, res);
            }
        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect(req.getContextPath() + "/tours");
        }
    }
}
