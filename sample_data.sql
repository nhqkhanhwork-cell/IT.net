-- Dữ liệu mẫu cho cơ sở dữ liệu Quản Lý Tuyển Dụng
USE QuanLyTuyenDung;

-- Thêm dữ liệu mẫu cho bảng PhongBan
INSERT INTO PhongBan (MaPB, TenPB) VALUES
('PB001', 'Phòng Nhân sự'),
('PB002', 'Phòng Công nghệ thông tin'),
('PB003', 'Phòng Kế toán'),
('PB004', 'Phòng Marketing'),
('PB005', 'Phòng Kinh doanh');

-- Thêm dữ liệu mẫu cho bảng ViTri
INSERT INTO ViTri (MaVT, TenVT, MoTa) VALUES
('VT001', 'Lập trình viên Java', 'Phát triển ứng dụng web và mobile sử dụng Java'),
('VT002', 'Lập trình viên Python', 'Phát triển ứng dụng AI và data science'),
('VT003', 'Kế toán viên', 'Quản lý sổ sách kế toán và báo cáo tài chính'),
('VT004', 'Chuyên viên Marketing', 'Xây dựng chiến lược marketing và quảng cáo'),
('VT005', 'Nhân viên kinh doanh', 'Tìm kiếm khách hàng và bán sản phẩm'),
('VT006', 'Quản lý dự án', 'Quản lý và điều phối các dự án công ty');

-- Thêm dữ liệu mẫu cho bảng UngVien
INSERT INTO UngVien (MaUV, HoTen, NgaySinh, TrinhDo) VALUES
('UV001', 'Nguyễn Văn An', '1995-03-15', 'Đại học'),
('UV002', 'Trần Thị Bình', '1992-07-22', 'Thạc sĩ'),
('UV003', 'Lê Văn Cường', '1998-11-08', 'Cao đẳng'),
('UV004', 'Phạm Thị Dung', '1990-05-30', 'Đại học'),
('UV005', 'Hoàng Văn Em', '1993-09-12', 'Thạc sĩ'),
('UV006', 'Vũ Thị Phương', '1996-01-25', 'Đại học'),
('UV007', 'Đặng Văn Giang', '1991-12-03', 'Tiến sĩ'),
('UV008', 'Bùi Thị Hoa', '1994-08-18', 'Đại học');

-- Thêm dữ liệu mẫu cho bảng DonUngTuyen
INSERT INTO DonUngTuyen (MaDon, MaUV, MaVT, NgayNop) VALUES
('DT001', 'UV001', 'VT001', '2024-01-15'),
('DT002', 'UV002', 'VT002', '2024-01-16'),
('DT003', 'UV003', 'VT001', '2024-01-17'),
('DT004', 'UV004', 'VT003', '2024-01-18'),
('DT005', 'UV005', 'VT004', '2024-01-19'),
('DT006', 'UV006', 'VT005', '2024-01-20'),
('DT007', 'UV007', 'VT006', '2024-01-21'),
('DT008', 'UV008', 'VT001', '2024-01-22'),
('DT009', 'UV001', 'VT002', '2024-01-23'),
('DT010', 'UV002', 'VT006', '2024-01-24');

-- Thêm dữ liệu mẫu cho bảng KetQuaPV
INSERT INTO KetQuaPV (MaDon, NgayPV, KetQua) VALUES
('DT001', '2024-01-25', 'Đạt'),
('DT002', '2024-01-26', 'Đạt'),
('DT003', '2024-01-27', 'Không đạt'),
('DT004', '2024-01-28', 'Đạt'),
('DT005', '2024-01-29', 'Chờ kết quả'),
('DT006', '2024-01-30', 'Đạt'),
('DT007', '2024-01-31', 'Đạt'),
('DT008', '2024-02-01', 'Không đạt'),
('DT009', '2024-02-02', 'Chờ kết quả'),
('DT010', '2024-02-03', 'Đạt');