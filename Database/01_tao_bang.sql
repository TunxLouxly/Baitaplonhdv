/* =====================================================================
   POS + KHO (Quản lý bán lẻ & kho)  -  01_tao_bang.sql   (SQL Server 2019+)
   Tác giả: Luyện Minh Tuấn - Đề tài 1: Quản lý bán lẻ & kho
   Chạy: sqlcmd -S localhost -U sa -P <pass> -i 01_tao_bang.sql
   ===================================================================== */
IF DB_ID(N'QuanLyBanLeKho') IS NULL CREATE DATABASE QuanLyBanLeKho COLLATE Vietnamese_100_CI_AI;
GO
USE QuanLyBanLeKho;
GO

/* ---------- 1. NGƯỜI DÙNG & PHÂN QUYỀN ---------- */
CREATE TABLE vai_tro (
    id          INT IDENTITY(1,1) PRIMARY KEY,
    ma        VARCHAR(20)   NOT NULL UNIQUE,      -- QUAN_TRI, THU_NGAN, THU_KHO, KE_TOAN
    ten        NVARCHAR(50)  NOT NULL
);

CREATE TABLE nguoi_dung (
    id            INT IDENTITY(1,1) PRIMARY KEY,
    ten_dang_nhap      VARCHAR(50)    NOT NULL UNIQUE,
    mat_khau_ma_hoa VARCHAR(100)   NOT NULL,           -- BCrypt
    ho_ten     NVARCHAR(100)  NOT NULL,
    email         VARCHAR(100)   NULL,
    so_dien_thoai         VARCHAR(20)    NULL,
    vai_tro_id       INT            NOT NULL REFERENCES vai_tro(id),
    dang_hoat_dong     BIT            NOT NULL DEFAULT 1,
    da_xoa    BIT            NOT NULL DEFAULT 0,
    ngay_tao    DATETIME2      NOT NULL DEFAULT SYSDATETIME(),
    ngay_cap_nhat    DATETIME2      NULL
);

CREATE TABLE token_lam_moi (
    id          BIGINT IDENTITY(1,1) PRIMARY KEY,
    nguoi_dung_id     INT           NOT NULL REFERENCES nguoi_dung(id),
    token       VARCHAR(200)  NOT NULL UNIQUE,
    het_han_luc  DATETIME2     NOT NULL,
    thu_hoi_luc  DATETIME2     NULL,
    ngay_tao  DATETIME2     NOT NULL DEFAULT SYSDATETIME()
);

CREATE TABLE nhat_ky (
    id          BIGINT IDENTITY(1,1) PRIMARY KEY,
    nguoi_dung_id     INT            NULL REFERENCES nguoi_dung(id),
    hanh_dong      VARCHAR(20)    NOT NULL,             -- CREATE/UPDATE/DELETE/LOGIN...
    ten_bang  VARCHAR(50)    NOT NULL,
    ban_ghi_id   VARCHAR(50)    NULL,
    gia_tri_cu   NVARCHAR(MAX)  NULL,
    gia_tri_moi   NVARCHAR(MAX)  NULL,
    ngay_tao  DATETIME2      NOT NULL DEFAULT SYSDATETIME()
);

/* ---------- 2. DANH MỤC ---------- */
CREATE TABLE danh_muc (
    id          INT IDENTITY(1,1) PRIMARY KEY,
    ten        NVARCHAR(100) NOT NULL,
    cha_id   INT           NULL REFERENCES danh_muc(id),
    da_xoa  BIT           NOT NULL DEFAULT 0
);

CREATE TABLE thue (
    id          INT IDENTITY(1,1) PRIMARY KEY,
    ten        NVARCHAR(50)  NOT NULL,
    thue_suat        DECIMAL(5,2)  NOT NULL CHECK (thue_suat BETWEEN 0 AND 100)   -- % VAT
);

CREATE TABLE san_pham (
    id              INT IDENTITY(1,1) PRIMARY KEY,
    ma_sku             VARCHAR(30)    NOT NULL,
    ma_vach         VARCHAR(30)    NULL,
    ten            NVARCHAR(200)  NOT NULL,
    danh_muc_id     INT            NOT NULL REFERENCES danh_muc(id),
    thue_id          INT            NOT NULL REFERENCES thue(id),
    don_vi_tinh            NVARCHAR(20)   NOT NULL,                 -- cái, hộp, chai...
    gia_von      DECIMAL(18,2)  NOT NULL DEFAULT 0 CHECK (gia_von >= 0),   -- giá vốn bình quân/gần nhất
    gia_ban      DECIMAL(18,2)  NOT NULL CHECK (gia_ban >= 0),             -- giá bán (đã gồm VAT)
    ton_toi_thieu       DECIMAL(18,3)  NOT NULL DEFAULT 0,       -- tồn tối thiểu -> cảnh báo
    quan_ly_lo       BIT            NOT NULL DEFAULT 1,       -- quản lý theo lô/HSD
    thuoc_tinh      NVARCHAR(MAX)  NULL CHECK (thuoc_tinh IS NULL OR ISJSON(thuoc_tinh) = 1),  -- thuộc tính JSON: màu, size...
    dang_hoat_dong       BIT            NOT NULL DEFAULT 1,
    da_xoa      BIT            NOT NULL DEFAULT 0,
    ngay_tao      DATETIME2      NOT NULL DEFAULT SYSDATETIME(),
    ngay_cap_nhat      DATETIME2      NULL
);
-- SKU/ma_vach duy nhất trong số bản ghi chưa xoá mềm
CREATE UNIQUE INDEX UX_san_pham_ma_sku     ON san_pham(ma_sku)     WHERE da_xoa = 0;
CREATE UNIQUE INDEX UX_san_pham_ma_vach ON san_pham(ma_vach) WHERE ma_vach IS NOT NULL AND da_xoa = 0;
CREATE INDEX IX_san_pham_danh_muc ON san_pham(danh_muc_id);
CREATE INDEX IX_san_pham_ten     ON san_pham(ten);

CREATE TABLE nha_cung_cap (
    id          INT IDENTITY(1,1) PRIMARY KEY,
    ma        VARCHAR(20)    NOT NULL UNIQUE,
    ten        NVARCHAR(150)  NOT NULL,
    ma_so_thue    VARCHAR(20)    NULL,
    so_dien_thoai       VARCHAR(20)    NULL,
    email       VARCHAR(100)   NULL,
    dia_chi     NVARCHAR(250)  NULL,
    cong_no        DECIMAL(18,2)  NOT NULL DEFAULT 0,       -- công nợ phải trả NCC
    da_xoa  BIT            NOT NULL DEFAULT 0
);

CREATE TABLE khach_hang (
    id          INT IDENTITY(1,1) PRIMARY KEY,
    ma        VARCHAR(20)    NOT NULL UNIQUE,
    ten        NVARCHAR(100)  NOT NULL,
    so_dien_thoai       VARCHAR(20)    NULL,
    email       VARCHAR(100)   NULL,
    dia_chi     NVARCHAR(250)  NULL,
    ma_so_thue    VARCHAR(20)    NULL,                      -- khi xuất hoá đơn công ty
    cong_no        DECIMAL(18,2)  NOT NULL DEFAULT 0,        -- công nợ phải thu khách
    da_xoa  BIT            NOT NULL DEFAULT 0,
    ngay_tao  DATETIME2      NOT NULL DEFAULT SYSDATETIME()
);
CREATE UNIQUE INDEX UX_khach_hang_so_dien_thoai ON khach_hang(so_dien_thoai) WHERE so_dien_thoai IS NOT NULL AND da_xoa = 0;

/* ---------- 3. MUA HÀNG & NHẬP KHO ---------- */
CREATE TABLE don_dat_hang (
    id            INT IDENTITY(1,1) PRIMARY KEY,
    ma          VARCHAR(20)    NOT NULL UNIQUE,         -- PO000001
    nha_cung_cap_id   INT            NOT NULL REFERENCES nha_cung_cap(id),
    ngay_dat    DATE           NOT NULL,
    trang_thai        VARCHAR(20)    NOT NULL DEFAULT 'NHAP' 
                  CHECK (trang_thai IN ('NHAP','DA_DUYET','DA_NHAP','DA_HUY')),
    tong_tien  DECIMAL(18,2)  NOT NULL DEFAULT 0,
    ghi_chu          NVARCHAR(250)  NULL,
    nguoi_tao_id    INT            NOT NULL REFERENCES nguoi_dung(id),
    ngay_tao    DATETIME2      NOT NULL DEFAULT SYSDATETIME()
);

CREATE TABLE chi_tiet_don_dat_hang (
    id           INT IDENTITY(1,1) PRIMARY KEY,
    don_dat_hang_id        INT            NOT NULL REFERENCES don_dat_hang(id),
    san_pham_id   INT            NOT NULL REFERENCES san_pham(id),
    so_luong          DECIMAL(18,3)  NOT NULL CHECK (so_luong > 0),
    don_gia_nhap    DECIMAL(18,2)  NOT NULL CHECK (don_gia_nhap >= 0)
);
CREATE INDEX IX_ct_don_dat_hang ON chi_tiet_don_dat_hang(don_dat_hang_id);

CREATE TABLE phieu_nhap (
    id            INT IDENTITY(1,1) PRIMARY KEY,
    ma          VARCHAR(20)    NOT NULL UNIQUE,         -- PN000001 (phiếu nhập)
    don_dat_hang_id         INT            NULL REFERENCES don_dat_hang(id),
    nha_cung_cap_id   INT            NOT NULL REFERENCES nha_cung_cap(id),
    ngay_nhap  DATE           NOT NULL,
    tong_tien  DECIMAL(18,2)  NOT NULL DEFAULT 0,
    da_thanh_toan   DECIMAL(18,2)  NOT NULL DEFAULT 0,      -- đã trả NCC -> phần còn lại là công nợ
    ghi_chu          NVARCHAR(250)  NULL,
    nguoi_tao_id    INT            NOT NULL REFERENCES nguoi_dung(id),
    ngay_tao    DATETIME2      NOT NULL DEFAULT SYSDATETIME()
);

CREATE TABLE chi_tiet_phieu_nhap (
    id            INT IDENTITY(1,1) PRIMARY KEY,
    phieu_nhap_id    INT            NOT NULL REFERENCES phieu_nhap(id),
    san_pham_id    INT            NOT NULL REFERENCES san_pham(id),
    so_lo        VARCHAR(30)    NOT NULL,
    ngay_san_xuat      DATE           NULL,
    han_su_dung   DATE           NULL,
    so_luong           DECIMAL(18,3)  NOT NULL CHECK (so_luong > 0),
    don_gia_nhap     DECIMAL(18,2)  NOT NULL CHECK (don_gia_nhap >= 0)
);
CREATE INDEX IX_ct_phieu_nhap ON chi_tiet_phieu_nhap(phieu_nhap_id);

/* ---------- 4. TỒN KHO THEO LÔ ---------- */
CREATE TABLE ton_kho_lo (
    id               INT IDENTITY(1,1) PRIMARY KEY,
    san_pham_id       INT            NOT NULL REFERENCES san_pham(id),
    so_lo           VARCHAR(30)    NOT NULL,
    chi_tiet_phieu_nhap_id  INT            NULL REFERENCES chi_tiet_phieu_nhap(id),
    ngay_nhap_lo    DATE           NOT NULL,             -- để tính tuổi hàng
    han_su_dung      DATE           NULL,
    don_gia_nhap        DECIMAL(18,2)  NOT NULL,
    so_luong_ton      DECIMAL(18,3)  NOT NULL CHECK (so_luong_ton >= 0),   -- không cho tồn âm
    CONSTRAINT UQ_ton_kho_lo UNIQUE (san_pham_id, so_lo)
);
-- phục vụ FEFO: lô hết hạn sớm nhất còn hàng
CREATE INDEX IX_lo_fefo ON ton_kho_lo(san_pham_id, han_su_dung, ngay_nhap_lo) INCLUDE (so_luong_ton);

CREATE TABLE the_kho (          -- thẻ kho: mọi biến động đều ghi 1 dòng
    id          BIGINT IDENTITY(1,1) PRIMARY KEY,
    san_pham_id  INT            NOT NULL REFERENCES san_pham(id),
    lo_id      INT            NULL REFERENCES ton_kho_lo(id),
    loai_giao_dich    VARCHAR(20)    NOT NULL
                CHECK (loai_giao_dich IN ('NHAP_KHO','BAN_HANG','TRA_HANG','DIEU_CHINH')),
    chung_tu_id      INT            NULL,                     -- id phiếu nguồn (phieu_nhap/hoa_don_ban/phieu_tra_hang)
    so_luong_nhap      DECIMAL(18,3)  NOT NULL DEFAULT 0,
    so_luong_xuat     DECIMAL(18,3)  NOT NULL DEFAULT 0,
    ton_sau     DECIMAL(18,3)  NOT NULL,                 -- tồn của SP sau giao dịch
    don_gia_nhap   DECIMAL(18,2)  NOT NULL DEFAULT 0,
    ghi_chu        NVARCHAR(200)  NULL,
    ngay_tao  DATETIME2      NOT NULL DEFAULT SYSDATETIME()
);
CREATE INDEX IX_the_kho_san_pham ON the_kho(san_pham_id, ngay_tao);

/* ---------- 5. KHUYẾN MÃI ---------- */
CREATE TABLE khuyen_mai (
    id            INT IDENTITY(1,1) PRIMARY KEY,
    ten          NVARCHAR(150)  NOT NULL,
    kieu_giam VARCHAR(20)    NOT NULL CHECK (kieu_giam IN ('PHAN_TRAM','SO_TIEN')),
    gia_tri_giam DECIMAL(18,2) NOT NULL CHECK (gia_tri_giam > 0),
    pham_vi         VARCHAR(20)    NOT NULL CHECK (pham_vi IN ('SAN_PHAM','NHOM','HOA_DON')),
    don_toi_thieu     DECIMAL(18,2)  NOT NULL DEFAULT 0,     -- áp dụng khi hoá đơn >= ...
    bat_dau    DATETIME2      NOT NULL,
    ket_thuc      DATETIME2      NOT NULL,
    dang_hoat_dong     BIT            NOT NULL DEFAULT 1,
    CONSTRAINT CK_khuyen_mai_ngay CHECK (ket_thuc > bat_dau)
);
CREATE TABLE khuyen_mai_ap_dung (       -- SP hoặc nhóm SP được áp dụng
    id            INT IDENTITY(1,1) PRIMARY KEY,
    khuyen_mai_id  INT NOT NULL REFERENCES khuyen_mai(id),
    san_pham_id    INT NULL REFERENCES san_pham(id),
    danh_muc_id   INT NULL REFERENCES danh_muc(id),
    CONSTRAINT CK_khuyen_mai_doi_tuong CHECK ((san_pham_id IS NULL AND danh_muc_id IS NOT NULL) OR (san_pham_id IS NOT NULL AND danh_muc_id IS NULL))
);

/* ---------- 6. BÁN HÀNG (POS) ---------- */
CREATE TABLE ca_lam_viec (
    id            INT IDENTITY(1,1) PRIMARY KEY,
    thu_ngan_id    INT            NOT NULL REFERENCES nguoi_dung(id),
    mo_ca_luc     DATETIME2      NOT NULL,
    dong_ca_luc     DATETIME2      NULL,
    tien_dau_ca  DECIMAL(18,2)  NOT NULL DEFAULT 0,
    tien_cuoi_ca  DECIMAL(18,2)  NULL
);

CREATE TABLE hoa_don_ban (
    id              INT IDENTITY(1,1) PRIMARY KEY,
    ma            VARCHAR(20)    NOT NULL UNIQUE,      -- HD000001
    ca_id        INT            NULL REFERENCES ca_lam_viec(id),
    thu_ngan_id      INT            NOT NULL REFERENCES nguoi_dung(id),
    khach_hang_id     INT            NULL REFERENCES khach_hang(id),   -- NULL = khách lẻ
    ngay_ban       DATETIME2      NOT NULL,
    tien_hang        DECIMAL(18,2)  NOT NULL,             -- trước giảm giá
    tien_giam_gia DECIMAL(18,2)  NOT NULL DEFAULT 0,
    tien_thue      DECIMAL(18,2)  NOT NULL DEFAULT 0,   -- VAT đã nằm trong giá
    tong_tien    DECIMAL(18,2)  NOT NULL,             -- khách phải trả
    da_thanh_toan     DECIMAL(18,2)  NOT NULL DEFAULT 0,   -- đã thanh toán; còn lại = ghi nợ
    hinh_thuc_thanh_toan  VARCHAR(20)    NOT NULL CHECK (hinh_thuc_thanh_toan IN ('TIEN_MAT','THE','CHUYEN_KHOAN','GHI_NO')),
    trang_thai          VARCHAR(20)    NOT NULL DEFAULT 'HOAN_TAT' CHECK (trang_thai IN ('HOAN_TAT','DA_HUY'))
);
CREATE INDEX IX_hoa_don_ban_ngay ON hoa_don_ban(ngay_ban);
CREATE INDEX IX_hoa_don_ban_khach ON hoa_don_ban(khach_hang_id);

CREATE TABLE chi_tiet_hoa_don_ban (
    id             INT IDENTITY(1,1) PRIMARY KEY,
    hoa_don_ban_id        INT            NOT NULL REFERENCES hoa_don_ban(id),
    san_pham_id     INT            NOT NULL REFERENCES san_pham(id),
    so_luong            DECIMAL(18,3)  NOT NULL CHECK (so_luong > 0),
    don_gia_ban     DECIMAL(18,2)  NOT NULL,
    giam_gia       DECIMAL(18,2)  NOT NULL DEFAULT 0,
    thue_suat_dong       DECIMAL(5,2)   NOT NULL DEFAULT 0,
    thanh_tien     DECIMAL(18,2)  NOT NULL,
    tien_von    DECIMAL(18,2)  NOT NULL DEFAULT 0,    -- giá vốn dòng này (tính lợi nhuận gộp)
    khuyen_mai_id   INT            NULL REFERENCES khuyen_mai(id)
);
CREATE INDEX IX_ct_ban_hoa_don ON chi_tiet_hoa_don_ban(hoa_don_ban_id);
CREATE INDEX IX_ct_ban_san_pham ON chi_tiet_hoa_don_ban(san_pham_id);

CREATE TABLE chi_tiet_ban_theo_lo (          -- 1 dòng bán có thể lấy từ nhiều lô (FEFO)
    id             INT IDENTITY(1,1) PRIMARY KEY,
    chi_tiet_ban_id   INT            NOT NULL REFERENCES chi_tiet_hoa_don_ban(id),
    lo_id         INT            NOT NULL REFERENCES ton_kho_lo(id),
    so_luong            DECIMAL(18,3)  NOT NULL CHECK (so_luong > 0),
    don_gia_nhap      DECIMAL(18,2)  NOT NULL
);

CREATE TABLE phieu_tra_hang (
    id             INT IDENTITY(1,1) PRIMARY KEY,
    ma           VARCHAR(20)    NOT NULL UNIQUE,       -- TH000001
    hoa_don_ban_id        INT            NOT NULL REFERENCES hoa_don_ban(id),
    ngay_tra    DATETIME2      NOT NULL,
    tien_hoan  DECIMAL(18,2)  NOT NULL,
    ly_do         NVARCHAR(200)  NULL,
    nguoi_tao_id     INT            NOT NULL REFERENCES nguoi_dung(id)
);
CREATE TABLE chi_tiet_tra_hang (
    id             INT IDENTITY(1,1) PRIMARY KEY,
    phieu_tra_id      INT            NOT NULL REFERENCES phieu_tra_hang(id),
    chi_tiet_ban_id   INT            NOT NULL REFERENCES chi_tiet_hoa_don_ban(id),
    lo_id         INT            NOT NULL REFERENCES ton_kho_lo(id),   -- hoàn về lô nào
    so_luong            DECIMAL(18,3)  NOT NULL CHECK (so_luong > 0),
    so_tien         DECIMAL(18,2)  NOT NULL
);

/* ---------- 7. HOÁ ĐƠN VAT & THANH TOÁN / CÔNG NỢ ---------- */
CREATE TABLE hoa_don_vat (
    id            INT IDENTITY(1,1) PRIMARY KEY,
    so_hoa_don    VARCHAR(20)    NOT NULL UNIQUE,        -- số hoá đơn VAT
    hoa_don_ban_id       INT            NOT NULL UNIQUE REFERENCES hoa_don_ban(id),
    ngay_xuat    DATETIME2      NOT NULL,
    ten_nguoi_mua    NVARCHAR(150)  NULL,
    mst_nguoi_mua VARCHAR(20)   NULL,
    dia_chi_nguoi_mua NVARCHAR(250)  NULL,
    tien_hang      DECIMAL(18,2)  NOT NULL,               -- chưa VAT
    tien_vat    DECIMAL(18,2)  NOT NULL,
    tong_tien  DECIMAL(18,2)  NOT NULL
);

CREATE TABLE thanh_toan (                 -- phiếu thu (khách) / phiếu chi (NCC)
    id            INT IDENTITY(1,1) PRIMARY KEY,
    ma          VARCHAR(20)    NOT NULL UNIQUE,        -- PT000001 / PC000001
    loai_doi_tuong    VARCHAR(20)    NOT NULL CHECK (loai_doi_tuong IN ('KHACH_HANG','NHA_CUNG_CAP')),
    khach_hang_id   INT            NULL REFERENCES khach_hang(id),
    nha_cung_cap_id   INT            NULL REFERENCES nha_cung_cap(id),
    loai_chung_tu      VARCHAR(20)    NULL,                   -- SALE / RECEIPT
    chung_tu_id        INT            NULL,
    so_tien        DECIMAL(18,2)  NOT NULL CHECK (so_tien > 0),
    hinh_thuc        VARCHAR(20)    NOT NULL CHECK (hinh_thuc IN ('TIEN_MAT','THE','CHUYEN_KHOAN')),
    thanh_toan_luc       DATETIME2      NOT NULL,
    ghi_chu          NVARCHAR(200)  NULL,
    nguoi_tao_id    INT            NOT NULL REFERENCES nguoi_dung(id),
    CONSTRAINT CK_thanh_toan_doi_tuong CHECK (
        (loai_doi_tuong='KHACH_HANG' AND khach_hang_id IS NOT NULL AND nha_cung_cap_id IS NULL) OR
        (loai_doi_tuong='NHA_CUNG_CAP' AND nha_cung_cap_id IS NOT NULL AND khach_hang_id IS NULL))
);
GO
