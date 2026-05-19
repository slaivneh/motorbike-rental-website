package controller;

import dal.LocationDAO;
import dal.MotorbikeDAO;
import dal.SettingsDAO;
import dal.TourDAO;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class HomeServlet extends HttpServlet {

    private final MotorbikeDAO motorbikeDAO = new MotorbikeDAO();
    private final LocationDAO locationDAO = new LocationDAO();
    private final TourDAO tourDAO = new TourDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        // Trong doGet(), thêm vào trước forward
        SettingsDAO settingsDAO = new SettingsDAO();
        req.setAttribute("heroImageUrl", settingsDAO.get("hero_image_url"));
        req.setAttribute("featuredBikes", motorbikeDAO.findAvailable());
        req.setAttribute("locations", locationDAO.getAll());
        req.setAttribute("featuredTours", tourDAO.getActive());
        req.getRequestDispatcher("/views/common/home.jsp").forward(req, res);
    }
}
