package controller;

import dal.LocationDAO;
import model.Location;
import jakarta.servlet.*;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.*;
import java.io.*;
import java.nio.file.*;

@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,
    maxFileSize       = 5 * 1024 * 1024,
    maxRequestSize    = 10 * 1024 * 1024
)
public class AdminLocationServlet extends HttpServlet {
    private final LocationDAO locationDAO = new LocationDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String idParam = req.getParameter("edit");
        if (idParam != null) {
            req.setAttribute("editLocation", locationDAO.getById(Integer.parseInt(idParam)));
        }
        req.setAttribute("locations", locationDAO.getAll());
        req.getRequestDispatcher("/views/admin/locations.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");

        if ("delete".equals(action)) {
            locationDAO.delete(Integer.parseInt(req.getParameter("id")));
            res.sendRedirect(req.getContextPath() + "/admin/locations"); return;
        }
        if ("toggleStatus".equals(action)) {
            Location loc = locationDAO.getById(Integer.parseInt(req.getParameter("id")));
            if (loc != null) {
                loc.setStatus("active".equals(loc.getStatus()) ? "coming_soon" : "active");
                locationDAO.update(loc);
            }
            res.sendRedirect(req.getContextPath() + "/admin/locations"); return;
        }

        Location loc = buildFromRequest(req);

        // Xu ly image: uu tien file upload, fallback URL, fallback giu cu
        String imageUrl = handleImageUpload(req);
        if (imageUrl != null && !imageUrl.isEmpty()) {
            loc.setImageUrl(imageUrl);
        } else if ("update".equals(action)) {
            // Giu nguyen anh cu neu khong upload anh moi
            String idStr = req.getParameter("id");
            if (idStr != null && !idStr.isEmpty()) {
                Location existing = locationDAO.getById(Integer.parseInt(idStr));
                if (existing != null) loc.setImageUrl(existing.getImageUrl());
            }
        }

        if ("update".equals(action)) {
            loc.setId(Integer.parseInt(req.getParameter("id")));
            locationDAO.update(loc);
        } else {
            locationDAO.insert(loc);
        }
        res.sendRedirect(req.getContextPath() + "/admin/locations");
    }

    private String handleImageUpload(HttpServletRequest req) throws IOException, ServletException {
        try {
            Part filePart = req.getPart("imageFile");
            if (filePart != null && filePart.getSize() > 0) {
                String fileName = getFileName(filePart);
                if (fileName != null && !fileName.isEmpty()) {
                    String uploadDir = getServletContext().getRealPath("/images/locations");
                    Files.createDirectories(Paths.get(uploadDir));
                    String ext       = fileName.contains(".") ? fileName.substring(fileName.lastIndexOf('.')) : ".jpg";
                    String savedName = "loc_" + System.currentTimeMillis() + ext;
                    try (InputStream is = filePart.getInputStream()) {
                        Files.copy(is, Paths.get(uploadDir, savedName), StandardCopyOption.REPLACE_EXISTING);
                    }
                    return req.getContextPath() + "/images/locations/" + savedName;
                }
            }
        } catch (Exception ignored) {}
        String urlInput = req.getParameter("imageUrl");
        if (urlInput != null && !urlInput.trim().isEmpty() && urlInput.trim().startsWith("http")) {
            return urlInput.trim();
        }
        return null;
    }

    private String getFileName(Part part) {
        String cd = part.getHeader("content-disposition");
        if (cd == null) return null;
        for (String token : cd.split(";")) {
            if (token.trim().startsWith("filename")) {
                return Paths.get(token.substring(token.indexOf('=') + 1).trim().replace("\"", "")).getFileName().toString();
            }
        }
        return null;
    }

    private Location buildFromRequest(HttpServletRequest req) {
        Location loc = new Location();
        loc.setName(req.getParameter("name"));
        loc.setCity(req.getParameter("city"));
        loc.setAddress(req.getParameter("address"));
        loc.setPhone(req.getParameter("phone"));
        loc.setEmail(req.getParameter("email"));
        loc.setOpeningHours(req.getParameter("openingHours"));
        loc.setMapUrl(req.getParameter("mapUrl"));
        loc.setDescription(req.getParameter("description"));
        loc.setStatus(req.getParameter("status"));
        loc.setEmoji(req.getParameter("emoji"));
        return loc;
    }
}