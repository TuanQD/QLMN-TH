CREATE DATABASE QLMN_TH_V2;
GO
USE QLMN_TH_V2;
GO

CREATE TABLE TaiKhoan (
    IDTaiKhoan VARCHAR(20) PRIMARY KEY,
    TenTaiKhoan VARCHAR(50) NOT NULL,
    MatKhau VARCHAR(100) NOT NULL,
    PhanQuyen NVARCHAR(50)
);

CREATE TABLE GiaoVien (
    MaGiaoVien VARCHAR(20) PRIMARY KEY,
    HoTen NVARCHAR(100),
    NgaySinh DATE,
    SDT VARCHAR(15),
    ChuyenMon NVARCHAR(100),
    BangCap NVARCHAR(100),
    Email VARCHAR(100)
);

CREATE TABLE HocSinh (
    MaHocSinh VARCHAR(20) PRIMARY KEY,
    HoTen NVARCHAR(100),
    NgaySinh DATE,
    GioiTinh NVARCHAR(10),
    DiaChi NVARCHAR(200),
    MaLop VARCHAR(20),
    PhuHuynh NVARCHAR(100),
    SDTLienHe VARCHAR(15)
);

CREATE TABLE HosoSucKhoe (
    MaPhieuKham VARCHAR(20) PRIMARY KEY,
    NgayKham DATE,
    ChieuCao FLOAT,
    CanNang FLOAT,
    TinhTrangSucKhoe NVARCHAR(200),
    GhiChu NVARCHAR(MAX),
    MaHocSinh VARCHAR(20) NOT NULL,
    FOREIGN KEY (MaHocSinh) REFERENCES HocSinh(MaHocSinh)
);

CREATE TABLE PhanCong (
    MaPhanCong VARCHAR(20) PRIMARY KEY,
    MaLop VARCHAR(20),
    MaMonHoc NVARCHAR(50),
    NamHoc VARCHAR(20),
    HocKy INT,
    MaGiaoVien VARCHAR(20),
    MaHocSinh VARCHAR(20),
    FOREIGN KEY (MaGiaoVien) REFERENCES GiaoVien(MaGiaoVien),
    FOREIGN KEY (MaHocSinh) REFERENCES HocSinh(MaHocSinh)
);

CREATE TABLE ThoiKhoaBieu (
    MaTKB VARCHAR(20) PRIMARY KEY,
    MaLop VARCHAR(20),
    MaMonHoc NVARCHAR(50),
    TenGiaoVien NVARCHAR(100),
    Thu NVARCHAR(10),
    TietHoc INT,
    MaPhanCong VARCHAR(20),
    FOREIGN KEY (MaPhanCong) REFERENCES PhanCong(MaPhanCong)
);

CREATE TABLE BangDiem (
    MaBangDiem VARCHAR(20) PRIMARY KEY,
    MaMonHoc NVARCHAR(50),
    NamHoc VARCHAR(20),
    HocKy INT,
    DiemSo FLOAT,
    NhanXet NVARCHAR(MAX),
    MaHocSinh VARCHAR(20),
    FOREIGN KEY (MaHocSinh) REFERENCES HocSinh(MaHocSinh)
);

CREATE TABLE HocPhi (
    MaHocPhi VARCHAR(20) PRIMARY KEY,
    ThangThu INT,
    TongTien DECIMAL(18, 0),
    TrangThai NVARCHAR(50),
    NgayThanhToan DATETIME,
    HinhThuc NVARCHAR(50),
    MaHocSinh VARCHAR(20),
    FOREIGN KEY (MaHocSinh) REFERENCES HocSinh(MaHocSinh)
);

CREATE TABLE DiemDanh (
    MaDiemDanh VARCHAR(20) PRIMARY KEY,
    NgayDiemDanh DATE NOT NULL,
    TrangThai NVARCHAR(50) NOT NULL,
    GhiChu NVARCHAR(MAX),
    MaHocSinh VARCHAR(20) NOT NULL,
    MaGiaoVien VARCHAR(20) NOT NULL,
    GioDen DATETIME DEFAULT GETDATE(),
    GioVe DATETIME NULL,
    FOREIGN KEY (MaHocSinh) REFERENCES HocSinh(MaHocSinh),
    FOREIGN KEY (MaGiaoVien) REFERENCES GiaoVien(MaGiaoVien)
);

CREATE TABLE ThongBao (
    MaThongBao VARCHAR(20) PRIMARY KEY,
    TieuDe NVARCHAR(200),
    NoiDung NVARCHAR(MAX),
    NguoiGui NVARCHAR(100),
    NguoiNhan NVARCHAR(100),
    NgayGui DATETIME,
    LoaiThongBao NVARCHAR(50),
    MaGiaoVien VARCHAR(20),
    MaHocSinh VARCHAR(20),
    FOREIGN KEY (MaGiaoVien) REFERENCES GiaoVien(MaGiaoVien),
    FOREIGN KEY (MaHocSinh) REFERENCES HocSinh(MaHocSinh)
);
