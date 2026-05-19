package controller;
import dal.SettingsDAO;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AdminSettingsServlet extends HttpServlet {
    private final SettingsDAO dao = new SettingsDAO();

    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("heroImageUrl", dao.get("hero_image_url"));
        req.getRequestDispatcher("/views/admin/settings.jsp").forward(req, resp);
    }

    @Override protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        String url = req.getParameter("heroImageUrl");
        if (url != null && !url.isBlank()) dao.set("hero_image_url", url.trim());
        resp.sendRedirect(req.getContextPath() + "/admin/settings?saved=1");
    }
}