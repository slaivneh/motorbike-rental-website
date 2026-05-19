package controller;

import dal.CategoryDAO;
import dal.MotorbikeDAO;
import model.Motorbike;
import jakarta.servlet.*;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.*;
import java.io.*;
import java.math.BigDecimal;
import java.nio.file.*;

@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,      // 1 MB - bắt đầu ghi ra disk
    maxFileSize       = 5 * 1024 * 1024,  // 5 MB tối đa 1 file
    maxRequestSize    = 10 * 1024 * 1024  // 10 MB tối đa cả request
)
public class AdminMotorbikeServlet extends HttpServlet {
    private final MotorbikeDAO motorbikeDAO = new MotorbikeDAO();
    private final CategoryDAO  categoryDAO  = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("edit".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            req.setAttribute("bike",       motorbikeDAO.findById(id));
            req.setAttribute("categories", categoryDAO.findAll());
            req.getRequestDispatcher("/views/admin/motorbike-form.jsp").forward(req, res);
            return;
        }
        if ("add".equals(action)) {
            req.setAttribute("categories", categoryDAO.findAll());
            req.getRequestDispatcher("/views/admin/motorbike-form.jsp").forward(req, res);
            return;
        }
        String keyword = req.getParameter("keyword");
        String status  = req.getParameter("status");
        req.setAttribute("bikes",      motorbikeDAO.search(keyword, null, status, null, null));
        req.setAttribute("categories", categoryDAO.findAll());
        req.setAttribute("keyword",    keyword);
        req.setAttribute("status",     status);
req.getRequestDispatcher("/views/admin/list-motorbikes.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");

        if ("delete".equals(action)) {
            motorbikeDAO.delete(Integer.parseInt(req.getParameter("id")));
            res.sendRedirect(req.getContextPath() + "/admin/motorbikes"); return;
        }
        if ("toggleStatus".equals(action)) {
            motorbikeDAO.updateStatus(Integer.parseInt(req.getParameter("id")), req.getParameter("status"));
            res.sendRedirect(req.getContextPath() + "/admin/motorbikes"); return;
        }

        // --- Xu ly imageUrl: uu tien file upload, fallback sang URL ---
        String imageUrl = handleImageUpload(req);

        Motorbike m = new Motorbike();
        try {
            String idStr = req.getParameter("id");
            if (idStr != null && !idStr.isEmpty()) m.setId(Integer.parseInt(idStr));
            m.setCategoryId(Integer.parseInt(req.getParameter("categoryId")));
            m.setName(req.getParameter("name"));
            m.setBrand(req.getParameter("brand"));
            m.setModel(req.getParameter("model"));
            m.setYear(Integer.parseInt(req.getParameter("year")));
            m.setLicensePlate(req.getParameter("licensePlate"));
            m.setPricePerDay(new BigDecimal(req.getParameter("pricePerDay")));
            m.setStatus(req.getParameter("status"));
            m.setDescription(req.getParameter("description"));
            m.setFuelType(req.getParameter("fuelType"));
            String cc = req.getParameter("engineCc");
            m.setEngineCc(cc != null && !cc.isEmpty() ? Integer.parseInt(cc) : null);

            // Neu khong upload file moi va dang edit, giu nguyen imageUrl cu
            if (imageUrl != null && !imageUrl.isEmpty()) {
                m.setImageUrl(imageUrl);
            } else if (m.getId() > 0) {
                Motorbike existing = motorbikeDAO.findById(m.getId());
                if (existing != null) m.setImageUrl(existing.getImageUrl());
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        if (m.getId() > 0) motorbikeDAO.update(m);
        else motorbikeDAO.save(m);
        res.sendRedirect(req.getContextPath() + "/admin/motorbikes");
    }

    /**
     * Xu ly upload file hoac nhan URL.
     * Thu tu uu tien: 1) file upload  2) url nhap tay
     * Tra ve path de luu vao DB, hoac null neu khong co gi.
     */
    private String handleImageUpload(HttpServletRequest req) throws IOException, ServletException {
        // 1. Thu xu ly file upload
        try {
            Part filePart = req.getPart("imageFile");
            if (filePart != null && filePart.getSize() > 0) {
                String fileName = getFileName(filePart);
                if (fileName != null && !fileName.isEmpty()) {
                    // Tao thu muc luu anh neu chua co
                    String uploadDir = getServletContext().getRealPath("/images/motorbikes");
                    Files.createDirectories(Paths.get(uploadDir));

                    // Dat ten file doc dao de tranh trung lap
                    String ext       = fileName.contains(".") ? fileName.substring(fileName.lastIndexOf('.')) : ".jpg";
                    String savedName = "bike_" + System.currentTimeMillis() + ext;
                    Path   savedPath = Paths.get(uploadDir, savedName);

                    try (InputStream is = filePart.getInputStream()) {
                        Files.copy(is, savedPath, StandardCopyOption.REPLACE_EXISTING);
                    }
                    return req.getContextPath() + "/images/motorbikes/" + savedName;
                }
            }
        } catch (Exception e) {
            // Neu getPart loi (vd: form khong co enctype multipart) - bo qua
        }

        // 2. Fallback: dung URL nhap tay
        String urlInput = req.getParameter("imageUrl");
        return (urlInput != null && !urlInput.trim().isEmpty()) ? urlInput.trim() : null;
    }

    /** Lay ten file goc tu Content-Disposition header */
    private String getFileName(Part part) {
        String cd = part.getHeader("content-disposition");
        if (cd == null) return null;
        for (String token : cd.split(";")) {
            token = token.trim();
            if (token.startsWith("filename")) {
                String name = token.substring(token.indexOf('=') + 1).trim().replace("\"", "");
                // IE gui full path, lay phan cuoi
                return Paths.get(name).getFileName().toString();
            }
        }
        return null;
    }
}