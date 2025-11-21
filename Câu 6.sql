CREATE TABLE KhachHang (
    ma_khach_hang INT PRIMARY KEY,
    ho_ten VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    so_dien_thoai VARCHAR(20),
    ngay_tao DATE DEFAULT current_date 
);
CREATE TABLE DangKyGoi (
    ma_dang_ky INT PRIMARY KEY,
    ma_khach_hang INT NOT NULL,
    ten_goi VARCHAR(50) NOT NULL,         -- Ví dụ: 'Cơ Bản', 'Tiêu Chuẩn', 'Cao Cấp'
    phi_hang_thang DECIMAL(10, 2) NOT NULL,
    ngay_bat_dau DATE NOT NULL,
    ngay_ket_thuc DATE,
    
    CONSTRAINT fk_khachhang 
        FOREIGN KEY (ma_khach_hang) REFERENCES KhachHang(ma_khach_hang)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

INSERT INTO KhachHang (ma_khach_hang, ho_ten, email, so_dien_thoai, ngay_tao) VALUES
(101, 'Nguyen Van A', 'a.nguyen@example.com', '0912345678', '2022-01-10'),
(102, 'Tran Thi B', 'b.tran@example.com', '0987654321', '2021-06-15'),
(103, 'Le Van C', 'c.le@example.com', '0933445566', '2023-03-05'),
(104, 'Pham Thi D', 'd.pham@example.com', '0909123456', '2021-11-01'),
(105, 'Hoang Van E', 'e.hoang@example.com', '0911223344', '2023-08-10');
INSERT INTO DangKyGoi (ma_dang_ky, ma_khach_hang, ten_goi, phi_hang_thang, ngay_bat_dau) VALUES
(1, 101, 'Cơ Bản', 99000, '2022-01-15'),
(2, 102, 'Cao Cấp', 259000, '2021-06-20'),
(3, 103, 'Tiêu Chuẩn', 179000, '2023-03-10'),
(4, 101, 'Tiêu Chuẩn', 179000, '2023-05-20'),
(5, 104, 'Cao Cấp', 259000, '2021-11-01'),
(6, 102, 'Tiêu Chuẩn', 179000, '2023-01-30'),
(7, 105, 'Cơ Bản', 99000, '2023-08-12'),
(8, 104, 'Cao Cấp', 259000, '2022-11-01'),
(9, 102, 'Cơ Bản', 99000, '2023-09-05'),
(10, 104, 'Tiêu Chuẩn', 179000, '2023-02-15'),
(11, 101, 'Cao Cấp', 259000, '2023-10-01');
SELECT 
    ten_goi,
    COUNT(*) AS so_luot_dang_ky,
    SUM(phi_hang_thang) AS tong_doanh_thu
FROM DangKyGoi
GROUP BY ten_goi;
SELECT 
    ma_khach_hang,
    SUM(phi_hang_thang) AS tong_chi_tieu,
    COUNT(*) AS so_goi_da_mua,
    MIN(ngay_bat_dau) AS ngay_tham_gia_dau_tien
FROM DangKyGoi
GROUP BY ma_khach_hang;
SELECT 
    ma_khach_hang,
    SUM(phi_hang_thang) AS tong_chi_tieu,
    COUNT(*) AS so_goi_da_mua
FROM DangKyGoi
GROUP BY ma_khach_hang
ORDER BY tong_chi_tieu DESC;


