package controller;

import dal.CategoryDAO;
import model.Category;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AdminCategoryServlet extends HttpServlet {
    private final CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setAttribute("categories", categoryDAO.findAll());
        req.getRequestDispatcher("/views/admin/categories.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        if ("delete".equals(action)) {
            categoryDAO.delete(Integer.parseInt(req.getParameter("id")));
        } else {
            Category cat = new Category();
            String idStr = req.getParameter("id");
            if (idStr != null && !idStr.isEmpty()) cat.setId(Integer.parseInt(idStr));
            cat.setName(req.getParameter("name"));
            cat.setDescription(req.getParameter("description"));
            cat.setIcon(req.getParameter("icon"));
            if (cat.getId() > 0) categoryDAO.update(cat);
            else categoryDAO.save(cat);
        }
        res.sendRedirect(req.getContextPath() + "/admin/categories");
    }
}
