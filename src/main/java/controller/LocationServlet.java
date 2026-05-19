package controller;

import dal.LocationDAO;
import dal.MotorbikeDAO;
import model.Location;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class LocationServlet extends HttpServlet {
    private final LocationDAO  locationDAO  = new LocationDAO();
    private final MotorbikeDAO motorbikeDAO = new MotorbikeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String idParam = req.getParameter("id");

        if (idParam != null) {
            // Trang chi tiet 1 dia diem
            Location loc = locationDAO.getById(Integer.parseInt(idParam));
            if (loc == null) { res.sendError(404); return; }
            req.setAttribute("location", loc);
            // Xe co san tai dia diem nay
            req.setAttribute("motorbikes", motorbikeDAO.findAvailable());
            req.getRequestDispatcher("/views/common/location-detail.jsp").forward(req, res);
        } else {
            // Trang danh sach tat ca dia diem
            req.setAttribute("locations", locationDAO.getAll());
            req.getRequestDispatcher("/views/common/locations.jsp").forward(req, res);
        }
    }
}