package controller;

import dal.CategoryDAO;
import dal.MotorbikeDAO;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class MotorbikeListServlet extends HttpServlet {
    private final MotorbikeDAO motorbikeDAO = new MotorbikeDAO();
    private final CategoryDAO  categoryDAO  = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String keyword   = req.getParameter("keyword");
        String catStr    = req.getParameter("categoryId");
        String status    = req.getParameter("status");
        String minPriceS = req.getParameter("minPrice");
        String maxPriceS = req.getParameter("maxPrice");

        Integer categoryId = null;
        Double minPrice = null, maxPrice = null;
        try { if (catStr    != null && !catStr.isEmpty())    categoryId = Integer.parseInt(catStr); }    catch (NumberFormatException ignored) {}
        try { if (minPriceS != null && !minPriceS.isEmpty()) minPrice   = Double.parseDouble(minPriceS); } catch (NumberFormatException ignored) {}
        try { if (maxPriceS != null && !maxPriceS.isEmpty()) maxPrice   = Double.parseDouble(maxPriceS); } catch (NumberFormatException ignored) {}

        HttpSession session = req.getSession(false);
        User loggedUser = (session != null) ? (User) session.getAttribute("loggedUser") : null;
        String filterStatus = (loggedUser == null || loggedUser.isUser()) ? "available" : (status != null ? status : "");

        String sortBy = req.getParameter("sortBy");

        req.setAttribute("bikes",      motorbikeDAO.search(keyword, categoryId, filterStatus, minPrice, maxPrice, sortBy));
        req.setAttribute("categories", categoryDAO.findAll());
        req.setAttribute("keyword",    keyword);
        req.setAttribute("categoryId", categoryId);
        req.setAttribute("sortBy",     sortBy);
        req.setAttribute("minPrice",   minPriceS);
        req.setAttribute("maxPrice",   maxPriceS);
        req.getRequestDispatcher("/views/common/motorbike-list.jsp").forward(req, res);
    }
}