-- ============================================================
-- MOTORBIKE RENTAL SYSTEM - SQL SERVER (T-SQL)
-- Chạy từng block GO một, hoặc chạy toàn bộ trong SSMS
-- ============================================================

-- ---- Tạo database ----
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'motorbike_rental')
    CREATE DATABASE motorbike_rental;
GO

USE motorbike_rental;
GO

-- ---- Xóa bảng cũ nếu tồn tại (theo đúng thứ tự FK) ----
IF OBJECT_ID('bookings',   'U') IS NOT NULL DROP TABLE bookings;
IF OBJECT_ID('motorbikes', 'U') IS NOT NULL DROP TABLE motorbikes;
IF OBJECT_ID('categories', 'U') IS NOT NULL DROP TABLE categories;
IF OBJECT_ID('users',      'U') IS NOT NULL DROP TABLE users;
GO

-- ------------------------------------------------------------
-- TABLE: users
-- ------------------------------------------------------------
CREATE TABLE users (
    id          INT IDENTITY(1,1) PRIMARY KEY,
    username    NVARCHAR(50)  NOT NULL UNIQUE,
    password    NVARCHAR(255) NOT NULL,
    email       NVARCHAR(100) NOT NULL UNIQUE,
    full_name   NVARCHAR(100) NOT NULL,
    phone       NVARCHAR(15),
    address     NVARCHAR(255),
    id_card     NVARCHAR(20),
    role        NVARCHAR(10)  NOT NULL DEFAULT 'user'    CHECK (role   IN ('user','staff','admin')),
    status      NVARCHAR(10)  NOT NULL DEFAULT 'active'  CHECK (status IN ('active','inactive')),
    avatar      NVARCHAR(255),
    created_at  DATETIME DEFAULT GETDATE(),
    updated_at  DATETIME DEFAULT GETDATE()
);
GO

-- ------------------------------------------------------------
-- TABLE: categories
-- ------------------------------------------------------------
CREATE TABLE categories (
    id          INT IDENTITY(1,1) PRIMARY KEY,
    name        NVARCHAR(100) NOT NULL,
    description NVARCHAR(MAX),
    icon        NVARCHAR(50)  DEFAULT 'fa-motorcycle',
    created_at  DATETIME DEFAULT GETDATE()
);
GO

-- ------------------------------------------------------------
-- TABLE: motorbikes
-- ------------------------------------------------------------
CREATE TABLE motorbikes (
    id            INT IDENTITY(1,1) PRIMARY KEY,
    category_id   INT           NOT NULL,
    name          NVARCHAR(150) NOT NULL,
    brand         NVARCHAR(50)  NOT NULL,
    model         NVARCHAR(100) NOT NULL,
    year          INT,
    license_plate NVARCHAR(20)  NOT NULL UNIQUE,
    price_per_day DECIMAL(10,2) NOT NULL,
    status        NVARCHAR(15)  NOT NULL DEFAULT 'available'
                  CHECK (status IN ('available','rented','maintenance')),
    image_url     NVARCHAR(255),
    description   NVARCHAR(MAX),
    fuel_type     NVARCHAR(10)  DEFAULT 'gasoline' CHECK (fuel_type IN ('gasoline','electric')),
    engine_cc     INT,
    created_at    DATETIME DEFAULT GETDATE(),
    updated_at    DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (category_id) REFERENCES categories(id)
);
GO

-- ------------------------------------------------------------
-- TABLE: bookings
-- ------------------------------------------------------------
CREATE TABLE bookings (
    id             INT IDENTITY(1,1) PRIMARY KEY,
    user_id        INT           NOT NULL,
    motorbike_id   INT           NOT NULL,
    staff_id       INT,
    start_date     DATE          NOT NULL,
    end_date       DATE          NOT NULL,
    total_price    DECIMAL(10,2) NOT NULL,
    status         NVARCHAR(15)  NOT NULL DEFAULT 'pending'
                   CHECK (status IN ('pending','confirmed','ongoing','completed','cancelled')),
    pickup_address NVARCHAR(255),
    notes          NVARCHAR(MAX),
    staff_notes    NVARCHAR(MAX),
    created_at     DATETIME DEFAULT GETDATE(),
    confirmed_at   DATETIME,
    returned_at    DATETIME,
    FOREIGN KEY (user_id)      REFERENCES users(id),
    FOREIGN KEY (motorbike_id) REFERENCES motorbikes(id),
    FOREIGN KEY (staff_id)     REFERENCES users(id)
);
GO

-- ============================================================
-- SAMPLE DATA
-- ============================================================

-- Users
INSERT INTO users (username, password, email, full_name, phone, role) VALUES
('admin',  'admin123', 'admin@bikerental.vn',  N'Nguyễn Văn Admin', '0901000001', 'admin'),
('staff1', 'staff123', 'staff1@bikerental.vn', N'Trần Thị Nhân',    '0901000002', 'staff'),
('staff2', 'staff123', 'staff2@bikerental.vn', N'Lê Văn Nhân',      '0901000003', 'staff'),
('user1',  'user123',  'user1@gmail.com',       N'Phạm Minh Tuấn',   '0912345678', 'user'),
('user2',  'user123',  'user2@gmail.com',       N'Nguyễn Thị Lan',   '0912345679', 'user'),
('user3',  'user123',  'user3@gmail.com',       N'Đỗ Quang Huy',     '0912345680', 'user');
GO

-- Categories
INSERT INTO categories (name, description, icon) VALUES
(N'Xe số',           N'Xe máy số truyền thống, tiết kiệm nhiên liệu',  'fa-motorcycle'),
(N'Xe ga',           N'Xe tay ga tiện lợi cho đô thị',                 'fa-motorcycle'),
(N'Xe côn tay',      N'Xe côn tay mạnh mẽ cho người yêu tốc độ',       'fa-motorcycle'),
(N'Xe điện',         N'Xe điện thân thiện môi trường',                  'fa-bolt'),
(N'Xe phân khối lớn',N'Xe PKL trên 250cc cho dân phượt',               'fa-road');
GO

-- Motorbikes
INSERT INTO motorbikes (category_id, name, brand, model, year, license_plate, price_per_day, status, description, engine_cc) VALUES
(1, N'Honda Wave Alpha 110', 'Honda',  'Wave Alpha', 2022, '29B1-12345', 150000, 'available', N'Xe số tiết kiệm, phù hợp đi lại hằng ngày.', 110),
(1, N'Honda Future 125',     'Honda',  'Future',     2023, '29B1-22345', 180000, 'available', N'Xe số cao cấp, mạnh mẽ và tiết kiệm.',        125),
(1, N'Yamaha Sirius 110',    'Yamaha', 'Sirius',     2022, '29B1-33345', 150000, 'available', N'Xe số bền bỉ, dễ điều khiển.',               110),
(2, N'Honda Air Blade 125',  'Honda',  'Air Blade',  2023, '29C1-11111', 220000, 'available', N'Xe ga thể thao, mạnh mẽ trong đô thị.',       125),
(2, N'Yamaha NVX 155',       'Yamaha', 'NVX',        2023, '29C1-22222', 280000, 'available', N'Xe ga cao cấp, động cơ Blue Core.',           155),
(2, N'Honda Vision 110',     'Honda',  'Vision',     2022, '29C1-33333', 200000, 'rented',    N'Xe ga nhỏ gọn, lý tưởng cho đô thị.',        110),
(2, N'Yamaha Grande 125',    'Yamaha', 'Grande',     2023, '29C1-44444', 250000, 'available', N'Xe ga nữ tính, sang trọng.',                  125),
(3, N'Honda CB150R',         'Honda',  'CB150R',     2022, '29D1-11111', 350000, 'available', N'Xe côn naked bike phong cách.',               150),
(3, N'Yamaha Exciter 155',   'Yamaha', 'Exciter',    2023, '29D1-22222', 320000, 'available', N'Xe côn underbone thể thao.',                  155),
(4, N'VinFast Klara S',      'VinFast','Klara S',    2023, '29E1-11111', 180000, 'available', N'Xe điện thông minh, sạc nhanh.',              NULL),
(4, N'Yadea G5',             'Yadea',  'G5',         2023, '29E1-22222', 160000, 'available', N'Xe điện bền bỉ, pin lớn.',                   NULL),
(5, N'Honda CB500X',         'Honda',  'CB500X',     2022, '29F1-11111', 650000, 'available', N'Adventure 500cc lý tưởng cho phượt thủ.',    500),
(5, N'Yamaha MT-07',         'Yamaha', 'MT-07',      2022, '29F1-22222', 800000, 'maintenance',N'Naked bike 700cc mạnh mẽ.',                  700),
(5, N'Honda CB650R',         'Honda',  'CB650R',     2023, '29F1-33333', 750000, 'available', N'Neo sports cafe 650cc.',                      650);
GO

-- Bookings
INSERT INTO bookings (user_id, motorbike_id, staff_id, start_date, end_date, total_price, status, notes) VALUES
(4, 6,  2, DATEADD(day,-10,CAST(GETDATE() AS DATE)), DATEADD(day,-8,CAST(GETDATE() AS DATE)),  600000,  'completed', N'Khách quen'),
(5, 1,  2, DATEADD(day,-5, CAST(GETDATE() AS DATE)), DATEADD(day,-3,CAST(GETDATE() AS DATE)),  300000,  'completed', NULL),
(4, 4,  NULL, DATEADD(day,2, CAST(GETDATE() AS DATE)), DATEADD(day,4,CAST(GETDATE() AS DATE)), 660000,  'pending',   N'Cần xe sáng sớm'),
(6, 5,  NULL, DATEADD(day,1, CAST(GETDATE() AS DATE)), DATEADD(day,3,CAST(GETDATE() AS DATE)), 840000,  'pending',   NULL),
(5, 8,  2,    DATEADD(day,-2,CAST(GETDATE() AS DATE)), DATEADD(day,1,CAST(GETDATE() AS DATE)), 1050000, 'ongoing',   NULL),
(4, 12, 2,    DATEADD(day,-7,CAST(GETDATE() AS DATE)), DATEADD(day,-4,CAST(GETDATE() AS DATE)),1950000, 'completed', N'Phượt Hà Giang');
GO

-- ============================================================
-- Kiểm tra dữ liệu
-- ============================================================
SELECT 'users'      AS [Table], COUNT(*) AS [Rows] FROM users      UNION ALL
SELECT 'categories',            COUNT(*)            FROM categories UNION ALL
SELECT 'motorbikes',            COUNT(*)            FROM motorbikes UNION ALL
SELECT 'bookings',              COUNT(*)            FROM bookings;
GO
