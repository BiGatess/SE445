-- ! BẢNG STAGING NGUỒN CSV
-- ===============================
CREATE TABLE IF NOT EXISTS Orders_Staging (
    OrderID TEXT,
    ProductID TEXT,
    CustomerID TEXT,
    Quantity INTEGER,
    Price REAL,
    OrderDate TEXT,
    ImportedAt TEXT DEFAULT CURRENT_TIMESTAMP, -- Thời gian nhập vào staging
    Status TEXT DEFAULT 'pending', -- Trạng thái nhập vào staging, mặc định là pending
    ErrorMessage TEXT -- Lỗi khi nhập vào staging
);

CREATE TABLE IF NOT EXISTS Customers_Staging (
    CustomerID TEXT,
    Name TEXT,
    Email TEXT,
    Phone TEXT,
    Address TEXT,
    ImportedAt TEXT DEFAULT CURRENT_TIMESTAMP,
    Status TEXT DEFAULT 'pending',
    ErrorMessage TEXT
);

CREATE TABLE IF NOT EXISTS Payments_Staging (
    PaymentID TEXT,
    OrderID TEXT,
    PaymentMethod TEXT,
    Amount REAL,
    PaymentDate TEXT,
    ImportedAt TEXT DEFAULT CURRENT_TIMESTAMP,
    Status TEXT DEFAULT 'pending',
    ErrorMessage TEXT
);

CREATE TABLE IF NOT EXISTS Shipments_Staging (
    ShipmentID TEXT,
    OrderID TEXT,
    ShipperName TEXT,
    ShipDate TEXT,
    DeliveryStatus TEXT,
    ImportedAt TEXT DEFAULT CURRENT_TIMESTAMP,
    Status TEXT DEFAULT 'pending',
    ErrorMessage TEXT
);


-- ! BẢNG STAGING NGUỒN SQL
-- ===============================
CREATE TABLE IF NOT EXISTS Products_Staging (
    ProductID TEXT,
    Name TEXT,
    CategoryID TEXT,
    SupplierID TEXT,
    StockQuantity INTEGER,
    Price REAL,
    ImportedAt TEXT DEFAULT CURRENT_TIMESTAMP,
    Status TEXT DEFAULT 'pending',
    ErrorMessage TEXT
);

CREATE TABLE IF NOT EXISTS Categories_Staging (
    CategoryID TEXT,
    CategoryName TEXT,
    ImportedAt TEXT DEFAULT CURRENT_TIMESTAMP,
    Status TEXT DEFAULT 'pending',
    ErrorMessage TEXT
);

CREATE TABLE IF NOT EXISTS Suppliers_Staging (
    SupplierID TEXT,
    Name TEXT,
    Contact TEXT,
    Address TEXT,
    ImportedAt TEXT DEFAULT CURRENT_TIMESTAMP,
    Status TEXT DEFAULT 'pending',
    ErrorMessage TEXT
);

CREATE TABLE IF NOT EXISTS Warehouses_Staging (
    WarehouseID TEXT,
    Location TEXT,
    Capacity INTEGER,
    ImportedAt TEXT DEFAULT CURRENT_TIMESTAMP,
    Status TEXT DEFAULT 'pending',
    ErrorMessage TEXT
);
