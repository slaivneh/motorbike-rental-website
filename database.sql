-- ============================================================
-- MOTORBIKE RENTAL SYSTEM - DATABASE SCRIPT
-- ============================================================

DROP DATABASE IF EXISTS motorbike_rental;
CREATE DATABASE motorbike_rental CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE motorbike_rental;

-- ------------------------------------------------------------
-- TABLE: users
-- ------------------------------------------------------------
CREATE TABLE users (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    username    VARCHAR(50)  NOT NULL UNIQUE,
    password    VARCHAR(255) NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,
    full_name   VARCHAR(100) NOT NULL,
    phone       VARCHAR(15),
    address     VARCHAR(255),
    id_card     VARCHAR(20),
    role        ENUM('user','staff','admin') NOT NULL DEFAULT 'user',
    status      ENUM('active','inactive') NOT NULL DEFAULT 'active',
    avatar      VARCHAR(255),
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- TABLE: categories
-- ------------------------------------------------------------
CREATE TABLE categories (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    description TEXT,
    icon        VARCHAR(50) DEFAULT 'fa-motorcycle',
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- TABLE: motorbikes
-- ------------------------------------------------------------
CREATE TABLE motorbikes (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    category_id   INT NOT NULL,
    name          VARCHAR(150) NOT NULL,
    brand         VARCHAR(50)  NOT NULL,
    model         VARCHAR(100) NOT NULL,
    year          INT,
    license_plate VARCHAR(20)  NOT NULL UNIQUE,
    price_per_day DECIMAL(10,2) NOT NULL,
    status        ENUM('available','rented','maintenance') NOT NULL DEFAULT 'available',
    image_url     VARCHAR(255),
    description   TEXT,
    fuel_type     ENUM('gasoline','electric') DEFAULT 'gasoline',
    engine_cc     INT,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

-- ------------------------------------------------------------
-- TABLE: bookings
-- ------------------------------------------------------------
CREATE TABLE bookings (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    user_id       INT NOT NULL,
    motorbike_id  INT NOT NULL,
    staff_id      INT,
    start_date    DATE NOT NULL,
    end_date      DATE NOT NULL,
    total_price   DECIMAL(10,2) NOT NULL,
    status        ENUM('pending','confirmed','ongoing','completed','cancelled') NOT NULL DEFAULT 'pending',
    pickup_address VARCHAR(255),
    notes         TEXT,
    staff_notes   TEXT,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    confirmed_at  TIMESTAMP NULL,
    returned_at   TIMESTAMP NULL,
    FOREIGN KEY (user_id)      REFERENCES users(id),
    FOREIGN KEY (motorbike_id) REFERENCES motorbikes(id),
    FOREIGN KEY (staff_id)     REFERENCES users(id)
);

-- ============================================================
-- SAMPLE DATA
-- ============================================================

-- Users (password = "123456" → bcrypt hash hoặc plain SHA-256)
-- Để đơn giản demo: password lưu plain text "123456" → hash MD5 cho demo
-- Thực tế nên dùng BCrypt

INSERT INTO users (username, password, email, full_name, phone, role) VALUES
('admin',   'admin123',   'admin@bikerental.vn',  'Nguyễn Văn Admin', '0901000001', 'admin'),
('staff1',  'staff123',   'staff1@bikerental.vn', 'Trần Thị Nhân',    '0901000002', 'staff'),
('staff2',  'staff123',   'staff2@bikerental.vn', 'Lê Văn Nhân',      '0901000003', 'staff'),
('user1',   'user123',    'user1@gmail.com',       'Phạm Minh Tuấn',   '0912345678', 'user'),
('user2',   'user123',    'user2@gmail.com',       'Nguyễn Thị Lan',   '0912345679', 'user'),
('user3',   'user123',    'user3@gmail.com',       'Đỗ Quang Huy',     '0912345680', 'user');

-- Categories
INSERT INTO categories (name, description, icon) VALUES
('Xe số',      'Xe máy số truyền thống, tiết kiệm nhiên liệu',   'fa-motorcycle'),
('Xe ga',      'Xe tay ga tiện lợi cho đô thị',                  'fa-motorcycle'),
('Xe côn tay', 'Xe côn tay mạnh mẽ cho người yêu tốc độ',        'fa-motorcycle'),
('Xe điện',    'Xe điện thân thiện môi trường',                   'fa-bolt'),
('Xe phân khối lớn', 'Xe PKL trên 250cc cho dân phượt',          'fa-road');

-- Motorbikes
INSERT INTO motorbikes (category_id, name, brand, model, year, license_plate, price_per_day, status, description, engine_cc) VALUES
(1, 'Honda Wave Alpha 110',   'Honda',  'Wave Alpha', 2022, '29B1-12345', 150000, 'available', 'Xe số tiết kiệm, phù hợp đi lại hằng ngày.', 110),
(1, 'Honda Future 125',       'Honda',  'Future',     2023, '29B1-22345', 180000, 'available', 'Xe số cao cấp, mạnh mẽ và tiết kiệm.', 125),
(1, 'Yamaha Sirius 110',      'Yamaha', 'Sirius',     2022, '29B1-33345', 150000, 'available', 'Xe số bền bỉ, dễ điều khiển.', 110),
(2, 'Honda Air Blade 125',    'Honda',  'Air Blade',  2023, '29C1-11111', 220000, 'available', 'Xe ga thể thao, mạnh mẽ trong đô thị.', 125),
(2, 'Yamaha NVX 155',         'Yamaha', 'NVX',        2023, '29C1-22222', 280000, 'available', 'Xe ga cao cấp, động cơ Blue Core tiên tiến.', 155),
(2, 'Honda Vision 110',       'Honda',  'Vision',     2022, '29C1-33333', 200000, 'rented',   'Xe ga nhỏ gọn, lý tưởng cho đô thị.', 110),
(2, 'Yamaha Grande 125',      'Yamaha', 'Grande',     2023, '29C1-44444', 250000, 'available', 'Xe ga nữ tính, sang trọng.', 125),
(3, 'Honda CB150R',           'Honda',  'CB150R',     2022, '29D1-11111', 350000, 'available', 'Xe côn naked bike phong cách.', 150),
(3, 'Yamaha Exciter 155',     'Yamaha', 'Exciter',    2023, '29D1-22222', 320000, 'available', 'Xe côn underbone thể thao.', 155),
(4, 'VinFast Klara S',        'VinFast','Klara S',    2023, '29E1-11111', 180000, 'available', 'Xe điện thông minh, sạc nhanh.', NULL),
(4, 'Yadea G5',               'Yadea',  'G5',         2023, '29E1-22222', 160000, 'available', 'Xe điện bền bỉ, pin lớn.', NULL),
(5, 'Honda CB500X',           'Honda',  'CB500X',     2022, '29F1-11111', 650000, 'available', 'Adventure 500cc lý tưởng cho phượt thủ.', 500),
(5, 'Yamaha MT-07',           'Yamaha', 'MT-07',      2022, '29F1-22222', 800000, 'maintenance','Naked bike 700cc mạnh mẽ.', 700),
(5, 'Honda CB650R',           'Honda',  'CB650R',     2023, '29F1-33333', 750000, 'available', 'Neo sports cafe 650cc.', 650);

-- Bookings
INSERT INTO bookings (user_id, motorbike_id, staff_id, start_date, end_date, total_price, status, notes) VALUES
(4, 6,  2, CURDATE() - INTERVAL 10 DAY, CURDATE() - INTERVAL 8 DAY,  600000,  'completed', 'Khách quen'),
(5, 1,  2, CURDATE() - INTERVAL 5 DAY,  CURDATE() - INTERVAL 3 DAY,  300000,  'completed', NULL),
(4, 4,  NULL, CURDATE() + INTERVAL 2 DAY, CURDATE() + INTERVAL 4 DAY, 660000, 'pending',   'Cần xe sáng sớm'),
(6, 5,  NULL, CURDATE() + INTERVAL 1 DAY, CURDATE() + INTERVAL 3 DAY, 840000, 'pending',   NULL),
(5, 8,  2, CURDATE() - INTERVAL 2 DAY,  CURDATE() + INTERVAL 1 DAY,  1050000, 'ongoing',   NULL),
(4, 12, 2, CURDATE() - INTERVAL 7 DAY,  CURDATE() - INTERVAL 4 DAY,  1950000, 'completed', 'Phượt Hà Giang');
