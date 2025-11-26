-- ! Dữ liệu thô từ các bảng trong cơ sở dữ liệu
-- PRODUCTS
CREATE TABLE IF NOT EXISTS Products (
    ProductID TEXT PRIMARY KEY,
    Name TEXT,
    CategoryID TEXT,
    SupplierID TEXT,
    StockQuantity INTEGER,
    Price REAL
); 

INSERT INTO Products VALUES
('P001', 'Áo thun', 'C01', 'S01', 100, 150000),
('P002', 'Điện thoại', 'C02', 'S02', 50, 250000),
('P003', 'Tai nghe', 'C03', 'S03', 0, 90000),
('P004', 'Laptop', 'C02', 'S02', -10, 15000000),
('P005', 'Cốc sứ', 'C04', 'S04', 20, 0),
('P006', 'Bàn phím', 'C03', 'S03', 70, 300000),
('P007', 'Chuột không dây', 'C03', 'S03', 30, NULL),
('P008', 'Áo khoác', 'C01', 'S01', 120, 350000),
('P009', 'Điện thoại', 'C02', 'S99', 40, 250000),
('P010', 'Balo', NULL, 'S05', 25, 200000);

-- CATEGORIES
CREATE TABLE IF NOT EXISTS Categories (
    CategoryID TEXT PRIMARY KEY,
    CategoryName TEXT
);

INSERT INTO Categories VALUES
('C01', 'Thời trang'),
('C02', 'Điện tử'),
('C03', 'Phụ kiện'),
('C04', 'Gia dụng'),
('C05', 'Không xác định'),
('C06', ''),
('C07', 'Thiếu ID'),
('C08', 'Điện tử'),
('C09', NULL),
('C10', 'Thiết bị');

-- SUPPLIERS
CREATE TABLE IF NOT EXISTS Suppliers (
    SupplierID TEXT PRIMARY KEY,
    Name TEXT,
    Contact TEXT,
    Address TEXT
);

INSERT INTO Suppliers VALUES
('S01', 'Công ty May ABC', '0988123123', 'Hà Nội'),
('S02', 'Công ty Điện tử XYZ', '', 'HCM'),
('S03', 'Nhà phân phối A', '12345', ''),
('S04', 'Doanh nghiệp B', '0909090909', 'Đà Nẵng'),
('S05', 'Công ty Không tồn tại', NULL, 'Cần Thơ'),
('S06', 'Nhà cung cấp lỗi', '000', 'Hà Nội'),
('S07', 'Supplier G', '0123456789', ''),
('S08', '', '', 'HCM'),
('S09', 'Supplier I', '09abc123', 'Hà Nội'),
('S10', 'Supplier J', '0979797979', 'Bắc Giang');

-- WAREHOUSES
CREATE TABLE IF NOT EXISTS Warehouses (
    WarehouseID TEXT PRIMARY KEY,
    Location TEXT,
    Capacity INTEGER
);

INSERT INTO Warehouses VALUES
('W01', 'Hà Nội', 500),
('W02', 'HCM', 1000),
('W03', 'Đà Nẵng', 0),
('W04', 'Cần Thơ', -200),
('W05', 'Hải Phòng', 700),
('W06', 'Hà Nội', NULL),
('W07', 'Huế', 300),
('W08', '', 200),
('W09', 'Nha Trang', 900),
('W10', 'Bắc Giang', 500);
