/* =====================================================================
   05_bo_sung_yeu_cau_moi.sql
   Bổ sung theo yêu cầu chung mới của giảng viên: đặt lại mật khẩu, 2FA (tuỳ chọn),
   thông báo, hàng đợi tác vụ (job), lịch sử phiên bản (versioning).
   Chạy SAU 01..04, chạy được trên CSDL đã có dữ liệu.
   ===================================================================== */
USE QuanLyBanLeKho;
GO

/* ---- 1. Xác thực 2 bước (tuỳ chọn) ---- */
ALTER TABLE nguoi_dung ADD bat_2fa BIT NOT NULL CONSTRAINT DF_nguoi_dung_bat_2fa DEFAULT 0,
                           khoa_bi_mat_2fa VARCHAR(64) NULL;     -- khoá TOTP (mã hoá khi lưu thật)
GO

/* ---- 2. Đặt lại mật khẩu qua email ---- */
CREATE TABLE dat_lai_mat_khau (
    id             INT IDENTITY(1,1) PRIMARY KEY,
    nguoi_dung_id  INT          NOT NULL REFERENCES nguoi_dung(id),
    token          VARCHAR(100) NOT NULL UNIQUE,                 -- chuỗi ngẫu nhiên gửi trong link email
    het_han_luc    DATETIME2    NOT NULL,
    da_dung_luc    DATETIME2    NULL,                            -- NULL = chưa dùng
    ngay_tao       DATETIME2    NOT NULL DEFAULT SYSDATETIME()
);
CREATE INDEX IX_dat_lai_mk_nguoi_dung ON dat_lai_mat_khau(nguoi_dung_id);

/* ---- 3. Thông báo trong ứng dụng ---- */
CREATE TABLE thong_bao (
    id             INT IDENTITY(1,1) PRIMARY KEY,
    nguoi_dung_id  INT           NULL REFERENCES nguoi_dung(id),  -- NULL = gửi cho mọi người
    loai           VARCHAR(20)   NOT NULL CHECK (loai IN ('TON_THAP','SAP_HET_HAN','HE_THONG')),
    tieu_de        NVARCHAR(200) NOT NULL,
    noi_dung       NVARCHAR(500) NULL,
    da_doc         BIT           NOT NULL DEFAULT 0,
    ngay_tao       DATETIME2     NOT NULL DEFAULT SYSDATETIME()
);
CREATE INDEX IX_thong_bao_nguoi_dung ON thong_bao(nguoi_dung_id, da_doc);

/* ---- 4. Hàng đợi tác vụ nền (gửi mail, xuất báo cáo lớn) ---- */
CREATE TABLE hang_doi_tac_vu (
    id           BIGINT IDENTITY(1,1) PRIMARY KEY,
    loai         VARCHAR(30)    NOT NULL CHECK (loai IN ('GUI_EMAIL','XUAT_BAO_CAO')),
    du_lieu      NVARCHAR(MAX)  NOT NULL CHECK (ISJSON(du_lieu) = 1),      -- tham số của job
    trang_thai   VARCHAR(10)    NOT NULL DEFAULT 'CHO' CHECK (trang_thai IN ('CHO','DANG_CHAY','XONG','LOI')),
    so_lan_thu   INT            NOT NULL DEFAULT 0,
    loi          NVARCHAR(500)  NULL,
    ngay_tao     DATETIME2      NOT NULL DEFAULT SYSDATETIME(),
    bat_dau_luc  DATETIME2      NULL,
    xong_luc     DATETIME2      NULL
);
CREATE INDEX IX_hang_doi_trang_thai ON hang_doi_tac_vu(trang_thai, ngay_tao);

/* ---- 5. Lịch sử phiên bản bản ghi nhạy cảm ---- */
CREATE TABLE lich_su_phien_ban (
    id                  BIGINT IDENTITY(1,1) PRIMARY KEY,
    ten_bang            VARCHAR(50)   NOT NULL,
    ban_ghi_id          INT           NOT NULL,
    phien_ban           INT           NOT NULL,
    du_lieu_cu          NVARCHAR(MAX) NULL CHECK (du_lieu_cu IS NULL OR ISJSON(du_lieu_cu) = 1),
    du_lieu_moi         NVARCHAR(MAX) NULL CHECK (du_lieu_moi IS NULL OR ISJSON(du_lieu_moi) = 1),
    nguoi_thuc_hien_id  INT           NULL REFERENCES nguoi_dung(id),
    ngay_tao            DATETIME2     NOT NULL DEFAULT SYSDATETIME(),
    CONSTRAINT UQ_lich_su_phien_ban UNIQUE (ten_bang, ban_ghi_id, phien_ban)
);
GO

/* Tự động lưu phiên bản khi đổi giá bán / giá vốn của sản phẩm */
CREATE TRIGGER trg_san_pham_phien_ban ON san_pham AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    IF NOT (UPDATE(gia_ban) OR UPDATE(gia_von)) RETURN;
    INSERT lich_su_phien_ban(ten_bang, ban_ghi_id, phien_ban, du_lieu_cu, du_lieu_moi)
    SELECT 'san_pham', d.id,
           ISNULL((SELECT MAX(phien_ban) FROM lich_su_phien_ban WHERE ten_bang = 'san_pham' AND ban_ghi_id = d.id), 0) + 1,
           (SELECT d.gia_ban AS gia_ban, d.gia_von AS gia_von FOR JSON PATH, WITHOUT_ARRAY_WRAPPER),
           (SELECT i.gia_ban AS gia_ban, i.gia_von AS gia_von FOR JSON PATH, WITHOUT_ARRAY_WRAPPER)
    FROM deleted d JOIN inserted i ON i.id = d.id
    WHERE d.gia_ban <> i.gia_ban OR d.gia_von <> i.gia_von;
END
GO

/* ---- Quét cảnh báo: tạo thông báo tồn thấp / sắp hết hạn (30 ngày) và xếp job gửi email ---- */
CREATE PROCEDURE sp_ThongBao_QuetCanhBao
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @moi INT = 0;

    INSERT thong_bao(nguoi_dung_id, loai, tieu_de, noi_dung)
    SELECT NULL, 'TON_THAP', N'Tồn thấp: ' + v.ten,
           N'Còn ' + CAST(v.so_luong_ton AS NVARCHAR(20)) + N' (tối thiểu ' + CAST(v.ton_toi_thieu AS NVARCHAR(20)) + N')'
    FROM vw_canh_bao_ton v
    WHERE NOT EXISTS (SELECT 1 FROM thong_bao t WHERE t.loai = 'TON_THAP' AND t.da_doc = 0 AND t.tieu_de = N'Tồn thấp: ' + v.ten);
    SET @moi += @@ROWCOUNT;

    INSERT thong_bao(nguoi_dung_id, loai, tieu_de, noi_dung)
    SELECT NULL, 'SAP_HET_HAN', N'Sắp hết hạn: ' + p.ten + N' (lô ' + l.so_lo + N')',
           N'Hạn dùng ' + CONVERT(NVARCHAR(10), l.han_su_dung, 103) + N', còn ' + CAST(l.so_luong_ton AS NVARCHAR(20))
    FROM ton_kho_lo l JOIN san_pham p ON p.id = l.san_pham_id
    WHERE l.so_luong_ton > 0 AND l.han_su_dung BETWEEN CAST(GETDATE() AS DATE) AND DATEADD(DAY, 30, CAST(GETDATE() AS DATE))
      AND NOT EXISTS (SELECT 1 FROM thong_bao t WHERE t.loai = 'SAP_HET_HAN' AND t.da_doc = 0
                      AND t.tieu_de = N'Sắp hết hạn: ' + p.ten + N' (lô ' + l.so_lo + N')');
    SET @moi += @@ROWCOUNT;

    IF @moi > 0
        INSERT hang_doi_tac_vu(loai, du_lieu)
        VALUES ('GUI_EMAIL', N'{"den":"admin@posshop.vn","tieu_de":"Cảnh báo kho","noi_dung":"Có ' + CAST(@moi AS NVARCHAR(10)) + N' cảnh báo mới về tồn kho / hạn dùng"}');
    SELECT @moi AS so_thong_bao_moi;
END
GO

/* ---- Worker lấy 1 job đang chờ (an toàn khi nhiều worker chạy song song) ---- */
CREATE PROCEDURE sp_HangDoi_LayViec
AS
BEGIN
    SET NOCOUNT ON;
    ;WITH j AS (SELECT TOP (1) * FROM hang_doi_tac_vu WITH (UPDLOCK, READPAST, ROWLOCK)
                WHERE trang_thai = 'CHO' ORDER BY ngay_tao, id)
    UPDATE j SET trang_thai = 'DANG_CHAY', bat_dau_luc = SYSDATETIME(), so_lan_thu = so_lan_thu + 1
    OUTPUT inserted.id, inserted.loai, inserted.du_lieu, inserted.so_lan_thu;
END
GO

/* Worker báo kết quả: @loi = NULL nghĩa là thành công; lỗi < 3 lần thì xếp lại hàng đợi */
CREATE PROCEDURE sp_HangDoi_HoanTat @id BIGINT, @loi NVARCHAR(500) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE hang_doi_tac_vu
    SET trang_thai = CASE WHEN @loi IS NULL THEN 'XONG' WHEN so_lan_thu < 3 THEN 'CHO' ELSE 'LOI' END,
        loi = @loi, xong_luc = CASE WHEN @loi IS NULL THEN SYSDATETIME() END
    WHERE id = @id;
END
GO

/* ---- Mô tả tiếng Việt ---- */
EXEC sp_addextendedproperty N'MS_Description', N'Token đặt lại mật khẩu gửi qua email', N'SCHEMA', N'dbo', N'TABLE', N'dat_lai_mat_khau';
EXEC sp_addextendedproperty N'MS_Description', N'Thông báo trong ứng dụng (tồn thấp, sắp hết hạn)', N'SCHEMA', N'dbo', N'TABLE', N'thong_bao';
EXEC sp_addextendedproperty N'MS_Description', N'Hàng đợi tác vụ nền (gửi email, xuất báo cáo lớn)', N'SCHEMA', N'dbo', N'TABLE', N'hang_doi_tac_vu';
EXEC sp_addextendedproperty N'MS_Description', N'Lịch sử phiên bản bản ghi nhạy cảm (đổi giá)', N'SCHEMA', N'dbo', N'TABLE', N'lich_su_phien_ban';
EXEC sp_addextendedproperty N'MS_Description', N'Bật xác thực 2 bước (1=bật)', N'SCHEMA', N'dbo', N'TABLE', N'nguoi_dung', N'COLUMN', N'bat_2fa';
EXEC sp_addextendedproperty N'MS_Description', N'Khoá bí mật TOTP cho xác thực 2 bước', N'SCHEMA', N'dbo', N'TABLE', N'nguoi_dung', N'COLUMN', N'khoa_bi_mat_2fa';
GO
