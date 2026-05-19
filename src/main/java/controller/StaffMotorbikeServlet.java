package controller;

import dal.MotorbikeDAO;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class StaffMotorbikeServlet extends HttpServlet {
    private final MotorbikeDAO motorbikeDAO = new MotorbikeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setAttribute("bikes", motorbikeDAO.findAll());
        req.getRequestDispatcher("/views/staff/motorbikes.jsp").forward(req, res);
    }
}
