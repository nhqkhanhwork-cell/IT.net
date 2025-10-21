-- Cơ sở dữ liệu Quản Lý Tuyển Dụng
-- Tạo database
CREATE DATABASE IF NOT EXISTS QuanLyTuyenDung;
USE QuanLyTuyenDung;

-- Bảng UngVien (Ứng viên)
CREATE TABLE UngVien (
    MaUV VARCHAR(10) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    NgaySinh DATE NOT NULL,
    TrinhDo NVARCHAR(50) NOT NULL
);

-- Bảng ViTri (Vị trí)
CREATE TABLE ViTri (
    MaVT VARCHAR(10) PRIMARY KEY,
    TenVT NVARCHAR(100) NOT NULL,
    MoTa TEXT
);

-- Bảng PhongBan (Phòng ban)
CREATE TABLE PhongBan (
    MaPB VARCHAR(10) PRIMARY KEY,
    TenPB NVARCHAR(100) NOT NULL
);

-- Bảng DonUngTuyen (Đơn ứng tuyển)
CREATE TABLE DonUngTuyen (
    MaDon VARCHAR(10) PRIMARY KEY,
    MaUV VARCHAR(10) NOT NULL,
    MaVT VARCHAR(10) NOT NULL,
    NgayNop DATE NOT NULL,
    FOREIGN KEY (MaUV) REFERENCES UngVien(MaUV) ON DELETE CASCADE,
    FOREIGN KEY (MaVT) REFERENCES ViTri(MaVT) ON DELETE CASCADE
);

-- Bảng KetQuaPV (Kết quả phỏng vấn)
CREATE TABLE KetQuaPV (
    MaDon VARCHAR(10) PRIMARY KEY,
    NgayPV DATE NOT NULL,
    KetQua NVARCHAR(50) NOT NULL,
    FOREIGN KEY (MaDon) REFERENCES DonUngTuyen(MaDon) ON DELETE CASCADE
);

-- Tạo indexes để tối ưu hiệu suất
CREATE INDEX idx_ungvien_hoten ON UngVien(HoTen);
CREATE INDEX idx_donungtuyen_ngaynop ON DonUngTuyen(NgayNop);
CREATE INDEX idx_ketquapv_ngaypv ON KetQuaPV(NgayPV);
CREATE INDEX idx_ketquapv_ketqua ON KetQuaPV(KetQua);

-- Thêm constraint để đảm bảo tính toàn vẹn dữ liệu
ALTER TABLE UngVien ADD CONSTRAINT chk_ngaysinh CHECK (NgaySinh <= CURDATE());
ALTER TABLE DonUngTuyen ADD CONSTRAINT chk_ngaynop CHECK (NgayNop <= CURDATE());
ALTER TABLE KetQuaPV ADD CONSTRAINT chk_ngaypv CHECK (NgayPV <= CURDATE());
ALTER TABLE KetQuaPV ADD CONSTRAINT chk_ketqua CHECK (KetQua IN ('Đạt', 'Không đạt', 'Chờ kết quả', 'Hủy'));