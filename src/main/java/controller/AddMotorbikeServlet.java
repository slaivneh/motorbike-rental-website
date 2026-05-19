package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.util.UUID;

@WebServlet(name = "AddMotorbikeServlet", urlPatterns = {"/admin/add-motorbike"})
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10, // 10MB
        maxRequestSize = 1024 * 1024 * 50 // 50MB
)
public class AddMotorbikeServlet extends HttpServlet {

    // Thư mục lưu ảnh (sẽ tự tạo trong thư mục build của project)
    private static final String UPLOAD_DIR = "uploads";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Set encoding để nhận tiếng Việt không bị lỗi font
        request.setCharacterEncoding("UTF-8");

        // 1. Lấy dữ liệu text từ form
        String name = request.getParameter("name");
        String price = request.getParameter("price");

        // 2. Xử lý file ảnh được upload
        Part part = request.getPart("imageFile"); // Khớp với name="imageFile" ở form HTML
        String fileName = Paths.get(part.getSubmittedFileName()).getFileName().toString();

        // Tạo tên file ngẫu nhiên để không bị trùng lặp (ví dụ: a1b2c3d4_wave.jpg)
        String uniqueFileName = UUID.randomUUID().toString() + "_" + fileName;

        // 3. Lấy đường dẫn thực tế trên server để lưu trữ
        String applicationPath = request.getServletContext().getRealPath("");
        String uploadFilePath = applicationPath + File.separator + UPLOAD_DIR;

        // Nếu thư mục uploads chưa có thì tạo mới
        File uploadDir = new File(uploadFilePath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        // 4. Lưu file vật lý vào thư mục uploads
        part.write(uploadFilePath + File.separator + uniqueFileName);

        // =========================================================
        // 5. LƯU VÀO DATABASE TẠI ĐÂY
        // Bạn chỉ lưu chuỗi `uniqueFileName` vào cột `image` trong CSDL
        // Ví dụ: motorbikeDAO.insertMotorbike(name, Double.parseDouble(price), uniqueFileName);
        // =========================================================
        // 6. Chuyển hướng về trang danh sách xe sau khi thêm xong
        // Tạm thời tôi in ra màn hình để bạn test xem tên file đã lấy đúng chưa
        response.setContentType("text/html;charset=UTF-8");
        response.getWriter().println("<h3>Thêm xe thành công!</h3>");
        response.getWriter().println("<p>Tên xe: " + name + "</p>");
        response.getWriter().println("<p>Tên file đã lưu vào DB: " + uniqueFileName + "</p>");
        response.getWriter().println("<img src='" + request.getContextPath() + "/" + UPLOAD_DIR + "/" + uniqueFileName + "' width='300'/>");
    }
}
