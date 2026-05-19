package controller;

import dal.TourDAO;
import model.Tour;

import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.*;
import java.math.BigDecimal;
import java.nio.file.*;

@MultipartConfig(maxFileSize = 5*1024*1024, maxRequestSize = 10*1024*1024)
public class AdminTourServlet extends HttpServlet {
    private final TourDAO tourDAO = new TourDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String view = req.getParameter("view");
        if ("bookings".equals(view)) {
            req.setAttribute("tourBookings", tourDAO.getAllBookings());
            req.getRequestDispatcher("/views/admin/tour-bookings.jsp").forward(req, res);
            return;
        }
        String editId = req.getParameter("edit");
        if (editId != null) {
            req.setAttribute("editTour", tourDAO.getById(Integer.parseInt(editId)));
        }
        req.setAttribute("tours", tourDAO.getAll());
        req.getRequestDispatcher("/views/admin/tours.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");

        if ("delete".equals(action)) {
            tourDAO.delete(Integer.parseInt(req.getParameter("id")));
            res.sendRedirect(req.getContextPath() + "/admin/tours"); return;
        }
        if ("toggle".equals(action)) {
            tourDAO.toggleActive(Integer.parseInt(req.getParameter("id")),
                    "true".equals(req.getParameter("active")));
            res.sendRedirect(req.getContextPath() + "/admin/tours"); return;
        }
        if ("updateBooking".equals(action)) {
            tourDAO.updateBookingStatus(Integer.parseInt(req.getParameter("id")),
                    req.getParameter("status"));
            res.sendRedirect(req.getContextPath() + "/admin/tours?view=bookings"); return;
        }

        Tour t = buildTour(req);
        String imgUrl;
        try { imgUrl = handleImage(req); } catch (Exception e) { imgUrl = null; }

        if (imgUrl != null) t.setImageUrl(imgUrl);
        else if ("update".equals(action)) {
            Tour ex = tourDAO.getById(Integer.parseInt(req.getParameter("id")));
            if (ex != null) t.setImageUrl(ex.getImageUrl());
        }

        if ("update".equals(action)) {
            t.setId(Integer.parseInt(req.getParameter("id")));
            tourDAO.update(t);
        } else {
            t.setActive(true);
            tourDAO.insert(t);
        }
        res.sendRedirect(req.getContextPath() + "/admin/tours");
    }

    private Tour buildTour(HttpServletRequest req) {
        Tour t = new Tour();
        t.setName(req.getParameter("name"));
        t.setDescription(req.getParameter("description"));
        t.setDuration(req.getParameter("duration"));
        String p = req.getParameter("pricePerPerson");
        t.setPricePerPerson(p != null && !p.isEmpty() ? new BigDecimal(p) : BigDecimal.ZERO);
        String mp = req.getParameter("maxPeople");
        t.setMaxPeople(mp != null && !mp.isEmpty() ? Integer.parseInt(mp) : 10);
        t.setDifficulty(req.getParameter("difficulty"));
        // FIX LỖI 18: Đổi "startLọcation" → "startLocation" (khớp với form JSP đã sửa)
        t.setStartLocation(req.getParameter("startLocation"));
        t.setItinerary(req.getParameter("itinerary"));
        t.setEmoji(req.getParameter("emoji"));
        t.setBgColor(req.getParameter("bgColor"));
        String rating = req.getParameter("rating");
        t.setRating(rating != null && !rating.isEmpty() ? Double.parseDouble(rating) : 4.8);
        String rc = req.getParameter("reviewCount");
        t.setReviewCount(rc != null && !rc.isEmpty() ? Integer.parseInt(rc) : 0);
        String active = req.getParameter("isActive");
        t.setActive("1".equals(active) || "true".equals(active));
        return t;
    }

    private String handleImage(HttpServletRequest req) throws IOException, ServletException {
        try {
            Part p = req.getPart("imageFile");
            if (p != null && p.getSize() > 0) {
                String fn = getFileName(p);
                if (fn != null && !fn.isEmpty()) {
                    String dir = getServletContext().getRealPath("/images/tours");
                    Files.createDirectories(Paths.get(dir));
                    String ext = fn.contains(".") ? fn.substring(fn.lastIndexOf('.')) : ".jpg";
                    String name = "tour_" + System.currentTimeMillis() + ext;
                    try (InputStream is = p.getInputStream()) {
                        Files.copy(is, Paths.get(dir, name), StandardCopyOption.REPLACE_EXISTING);
                    }
                    return req.getContextPath() + "/images/tours/" + name;
                }
            }
        } catch (Exception ignored) {}
        String url = req.getParameter("imageUrl");
        return (url != null && !url.trim().isEmpty() && url.trim().startsWith("http"))
                ? url.trim() : null;
    }

    private static String getFileName(Part p) {
        String cd = p.getHeader("content-disposition");
        if (cd == null) return null;
        for (String s : cd.split(";")) {
            if (s.trim().startsWith("filename")) {
                return Paths.get(s.substring(s.indexOf('=')+1).trim().replace("\"","")).getFileName().toString();
            }
        }
        return null;
    }
}