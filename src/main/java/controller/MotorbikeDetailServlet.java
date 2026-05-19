package controller;

import dal.MotorbikeDAO;
import model.Motorbike;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class MotorbikeDetailServlet extends HttpServlet {
    private final MotorbikeDAO motorbikeDAO = new MotorbikeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String idStr = req.getParameter("id");
        try {
            int id = Integer.parseInt(idStr);
            Motorbike bike = motorbikeDAO.findById(id);
            if (bike == null) { res.sendError(404); return; }
            req.setAttribute("bike", bike);
            req.getRequestDispatcher("/views/common/motorbike-detail.jsp").forward(req, res);
        } catch (NumberFormatException e) {
            res.sendError(400);
        }
    }
}
