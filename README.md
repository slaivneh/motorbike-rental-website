# 🏍️ BikeRental — Hệ thống cho thuê xe máy

> Java Servlet + JSP + MySQL · 3 Role · Không dùng annotation · Mapping toàn bộ qua `web.xml`

---

## 📁 Cấu trúc project

```
motorbike-rental/
├── pom.xml
├── database.sql
└── src/main/
    ├── java/
    │   ├── model/
    │   │   ├── User.java
    │   │   ├── Motorbike.java
    │   │   ├── Booking.java
    │   │   └── Category.java
    │   ├── dal/
    │   │   ├── DBConnection.java
    │   │   ├── UserDAO.java
    │   │   ├── MotorbikeDAO.java
    │   │   ├── BookingDAO.java
    │   │   └── CategoryDAO.java
    │   └── controller/
    │       ├── AuthFilter.java          ← Phân quyền 3 role
    │       ├── AuthServlets.java        ← Login, Register, Logout, Home
    │       ├── UserServlets.java        ← Booking, RentalHistory, Profile, MotorbikeList/Detail
    │       ├── StaffServlets.java       ← StaffDashboard, Bookings, Return, Motorbikes
    │       └── AdminServlets.java       ← AdminDashboard, Motorbikes, Bookings, Users, Categories, Staff
    └── webapp/
        ├── WEB-INF/web.xml
        ├── css/style.css
        ├── js/main.js
        └── views/
            ├── common/   header, footer, sidebar, home, login, register,
            │             motorbike-list, motorbike-detail, 403, 404, 500
            ├── user/     booking, rental-history, profile
            ├── admin/    dashboard, motorbikes, motorbike-form, bookings, users, categories, staff
            └── staff/    dashboard, bookings, return, motorbikes
```

---

## ⚙️ Cài đặt & Chạy

### 1. Database

```sql
-- Mở MySQL rồi chạy:
source database.sql;
```

### 2. Cấu hình kết nối DB

Mở file `src/main/java/dal/DBConnection.java`:
```java
private static final String URL      = "jdbc:mysql://localhost:3306/motorbike_rental?...";
private static final String USER     = "root";
private static final String PASSWORD = "your_password";   // ← Thay đổi
```

### 3. Build & Deploy

**Cách 1 — Maven Tomcat plugin:**
```bash
mvn tomcat7:run
# Truy cập: http://localhost:8080/bikerental/home
```

**Cách 2 — Deploy WAR thủ công:**
```bash
mvn clean package
# Copy target/motorbike-rental.war vào thư mục webapps của Tomcat
# Truy cập: http://localhost:8080/motorbike-rental/home
```

**Cách 3 — IntelliJ IDEA:**
1. File → Project Structure → Artifacts → Add → Web Application: Exploded
2. Run → Edit Configurations → Add Tomcat → Deployment → motorbike-rental
3. Run!

---

## 👥 Tài khoản mẫu

| Role    | Username | Password  |
|---------|----------|-----------|
| Admin   | admin    | admin123  |
| Staff   | staff1   | staff123  |
| Staff   | staff2   | staff123  |
| User    | user1    | user123   |
| User    | user2    | user123   |

---

## 🔑 Phân quyền (3 Role)

### 🙋 User (Khách hàng)
| Tính năng           | URL                          |
|---------------------|------------------------------|
| Xem trang chủ       | `/home`                      |
| Danh sách xe        | `/motorbikes`                |
| Chi tiết xe         | `/motorbikes/detail?id=X`    |
| Đặt xe              | `/user/booking`              |
| Lịch sử thuê        | `/user/rental-history`       |
| Hồ sơ cá nhân       | `/user/profile`              |
| Hủy đặt xe          | POST `/user/rental-history`  |

### 👨‍💼 Staff (Nhân viên)
| Tính năng           | URL                          |
|---------------------|------------------------------|
| Dashboard           | `/staff/dashboard`           |
| Xác nhận đặt xe     | POST `/staff/bookings`       |
| Bàn giao xe         | POST `/staff/bookings`       |
| Nhận xe trả         | `/staff/return`              |
| Danh sách xe (xem)  | `/staff/motorbikes`          |

### 👑 Admin
| Tính năng           | URL                          |
|---------------------|------------------------------|
| Dashboard           | `/admin/dashboard`           |
| CRUD Xe             | `/admin/motorbikes`          |
| CRUD Danh mục       | `/admin/categories`          |
| Quản lý đặt xe      | `/admin/bookings`            |
| Quản lý người dùng  | `/admin/users`               |
| Quản lý nhân viên   | `/admin/staff`               |

---

## 🗄️ Schema Database

```
users          — id, username, password, email, full_name, phone, role, status, ...
categories     — id, name, description, icon
motorbikes     — id, category_id, name, brand, license_plate, price_per_day, status, ...
bookings       — id, user_id, motorbike_id, staff_id, start_date, end_date, total_price, status, ...
```

### Booking Status Flow:
```
pending → confirmed → ongoing → completed
    ↓          ↓
 cancelled  cancelled
```

---

## 🎨 Tech Stack

| Layer       | Technology                         |
|-------------|------------------------------------|
| Backend     | Java 11, Servlet 4.0, JSP 2.3      |
| Database    | MySQL 8.x, JDBC                    |
| Frontend    | HTML5, CSS3 (custom), vanilla JS   |
| Fonts       | Lexend + DM Sans (Google Fonts)    |
| Icons       | Font Awesome 6.5                   |
| Build tool  | Maven 3.x                          |
| Server      | Apache Tomcat 9.x                  |

---

## 📝 Lưu ý

- **Password**: Hiện lưu plain text để dễ demo. Production cần hash bằng **BCrypt** (`jbcrypt` đã có trong pom.xml).
- **Upload ảnh xe**: Hiện dùng URL text. Production có thể mở rộng thêm file upload servlet.
- **JSTL**: Đảm bảo Tomcat có `jstl-1.2.jar` (đã declare trong pom.xml, sẽ được bundle vào WAR).
- **Encoding**: UTF-8 đã được config trong `web.xml` và mọi JSP.
