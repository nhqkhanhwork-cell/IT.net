# Cơ sở dữ liệu Quản Lý Tuyển Dụng

## Mô tả
Cơ sở dữ liệu QuanLyTuyenDung được thiết kế để quản lý quy trình tuyển dụng nhân sự, bao gồm thông tin ứng viên, vị trí tuyển dụng, phòng ban, đơn ứng tuyển và kết quả phỏng vấn.

## Cấu trúc cơ sở dữ liệu

### 1. Bảng UngVien (Ứng viên)
- **MaUV** (VARCHAR(10), PRIMARY KEY): Mã ứng viên
- **HoTen** (NVARCHAR(100), NOT NULL): Họ và tên
- **NgaySinh** (DATE, NOT NULL): Ngày sinh
- **TrinhDo** (NVARCHAR(50), NOT NULL): Trình độ học vấn

### 2. Bảng ViTri (Vị trí)
- **MaVT** (VARCHAR(10), PRIMARY KEY): Mã vị trí
- **TenVT** (NVARCHAR(100), NOT NULL): Tên vị trí
- **MoTa** (TEXT): Mô tả công việc

### 3. Bảng PhongBan (Phòng ban)
- **MaPB** (VARCHAR(10), PRIMARY KEY): Mã phòng ban
- **TenPB** (NVARCHAR(100), NOT NULL): Tên phòng ban

### 4. Bảng DonUngTuyen (Đơn ứng tuyển)
- **MaDon** (VARCHAR(10), PRIMARY KEY): Mã đơn ứng tuyển
- **MaUV** (VARCHAR(10), FOREIGN KEY): Mã ứng viên (liên kết với UngVien)
- **MaVT** (VARCHAR(10), FOREIGN KEY): Mã vị trí (liên kết với ViTri)
- **NgayNop** (DATE, NOT NULL): Ngày nộp đơn

### 5. Bảng KetQuaPV (Kết quả phỏng vấn)
- **MaDon** (VARCHAR(10), PRIMARY KEY, FOREIGN KEY): Mã đơn ứng tuyển (liên kết với DonUngTuyen)
- **NgayPV** (DATE, NOT NULL): Ngày phỏng vấn
- **KetQua** (NVARCHAR(50), NOT NULL): Kết quả phỏng vấn (Đạt/Không đạt/Chờ kết quả/Hủy)

## Mối quan hệ giữa các bảng
- UngVien (1) → (n) DonUngTuyen
- ViTri (1) → (n) DonUngTuyen
- DonUngTuyen (1) → (1) KetQuaPV

## Cách sử dụng

### 1. Tạo cơ sở dữ liệu
```sql
-- Chạy file quan_ly_tuyen_dung_schema.sql để tạo cấu trúc cơ sở dữ liệu
mysql -u username -p < quan_ly_tuyen_dung_schema.sql
```

### 2. Thêm dữ liệu mẫu
```sql
-- Chạy file sample_data.sql để thêm dữ liệu mẫu
mysql -u username -p < sample_data.sql
```

## Các truy vấn mẫu

### 1. Xem danh sách ứng viên đã đạt phỏng vấn
```sql
SELECT u.HoTen, v.TenVT, k.NgayPV, k.KetQua
FROM UngVien u
JOIN DonUngTuyen d ON u.MaUV = d.MaUV
JOIN ViTri v ON d.MaVT = v.MaVT
JOIN KetQuaPV k ON d.MaDon = k.MaDon
WHERE k.KetQua = 'Đạt';
```

### 2. Thống kê số lượng đơn ứng tuyển theo vị trí
```sql
SELECT v.TenVT, COUNT(d.MaDon) as SoDonUngTuyen
FROM ViTri v
LEFT JOIN DonUngTuyen d ON v.MaVT = d.MaVT
GROUP BY v.MaVT, v.TenVT;
```

### 3. Xem ứng viên chưa có kết quả phỏng vấn
```sql
SELECT u.HoTen, v.TenVT, d.NgayNop
FROM UngVien u
JOIN DonUngTuyen d ON u.MaUV = d.MaUV
JOIN ViTri v ON d.MaVT = v.MaVT
LEFT JOIN KetQuaPV k ON d.MaDon = k.MaDon
WHERE k.MaDon IS NULL;
```

## Ràng buộc dữ liệu
- Ngày sinh, ngày nộp đơn, ngày phỏng vấn không được vượt quá ngày hiện tại
- Kết quả phỏng vấn chỉ được phép các giá trị: 'Đạt', 'Không đạt', 'Chờ kết quả', 'Hủy'
- Các khóa ngoại đảm bảo tính toàn vẹn dữ liệu

## Indexes
- Index trên HoTen (UngVien) để tìm kiếm nhanh theo tên
- Index trên NgayNop (DonUngTuyen) để sắp xếp theo ngày nộp đơn
- Index trên NgayPV và KetQua (KetQuaPV) để truy vấn hiệu quả