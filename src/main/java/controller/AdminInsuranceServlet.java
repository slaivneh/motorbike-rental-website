package controller;

import dal.InsuranceDAO;
import model.Insurance;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;

public class AdminInsuranceServlet extends HttpServlet {
    private final InsuranceDAO insuranceDAO = new InsuranceDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setAttribute("packages", insuranceDAO.getAll());
        req.getRequestDispatcher("/views/admin/insurance.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");

        switch (action) {
            case "add" -> {
                Insurance ins = new Insurance();
                ins.setName(req.getParameter("name"));
                ins.setDescription(req.getParameter("description"));
                ins.setPricePerDay(new BigDecimal(req.getParameter("pricePerDay")));
                ins.setCoverageDetails(req.getParameter("coverageDetails"));
                insuranceDAO.insert(ins);
            }
            case "update" -> {
                Insurance ins = new Insurance();
                ins.setId(Integer.parseInt(req.getParameter("id")));
                ins.setName(req.getParameter("name"));
                ins.setDescription(req.getParameter("description"));
                ins.setPricePerDay(new BigDecimal(req.getParameter("pricePerDay")));
                ins.setCoverageDetails(req.getParameter("coverageDetails"));
                ins.setActive("1".equals(req.getParameter("isActive")));
                insuranceDAO.update(ins);
            }
            case "toggle" -> {
                int id = Integer.parseInt(req.getParameter("id"));
                boolean on = "true".equals(req.getParameter("active"));
                insuranceDAO.toggleActive(id, on);
            }
        }
        res.sendRedirect(req.getContextPath() + "/admin/insurance");
    }
}