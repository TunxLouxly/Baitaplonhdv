/* =====================================================================
   POS + KHO (Quản lý bán lẻ & kho)  -  03_views_procs.sql
   View báo cáo + Stored procedure nghiệp vụ (DAL của C# gọi qua Dapper)
   ===================================================================== */
USE QuanLyBanLeKho;
GO

/* ---------- SEQUENCE sinh mã chứng từ ---------- */
CREATE SEQUENCE seq_hoa_don_ban     AS INT START WITH 100000 INCREMENT BY 1;
CREATE SEQUENCE seq_phieu_nhap  AS INT START WITH 100000 INCREMENT BY 1;
CREATE SEQUENCE seq_phieu_tra   AS INT START WITH 100000 INCREMENT BY 1;
CREATE SEQUENCE seq_hoa_don_vat  AS INT START WITH 100000 INCREMENT BY 1;
CREATE SEQUENCE seq_thanh_toan  AS INT START WITH 100000 INCREMENT BY 1;
GO

/* ---------- KIỂU BẢNG (table-valued parameter) ---------- */
CREATE TYPE dbo.KieuChiTietBan AS TABLE (san_pham_id INT NOT NULL, so_luong DECIMAL(18,3) NOT NULL);
CREATE TYPE dbo.KieuChiTietNhap AS TABLE (
    san_pham_id INT NOT NULL, so_lo VARCHAR(30) NOT NULL, ngay_san_xuat DATE NULL, han_su_dung DATE NULL,
    so_luong DECIMAL(18,3) NOT NULL, don_gia_nhap DECIMAL(18,2) NOT NULL);
CREATE TYPE dbo.KieuChiTietTra AS TABLE (chi_tiet_ban_id INT NOT NULL, lo_id INT NOT NULL, so_luong DECIMAL(18,3) NOT NULL);
GO

/* =====================  VIEW  ===================== */
-- Tồn kho tổng theo sản phẩm
CREATE VIEW vw_ton_kho_san_pham AS
SELECT p.id AS san_pham_id, p.ma_sku, p.ma_vach, p.ten, p.don_vi_tinh, p.ton_toi_thieu,
       ISNULL(SUM(l.so_luong_ton),0) AS so_luong_ton,
       ISNULL(SUM(l.so_luong_ton * l.don_gia_nhap),0) AS gia_tri_ton
FROM san_pham p LEFT JOIN ton_kho_lo l ON l.san_pham_id = p.id
WHERE p.da_xoa = 0
GROUP BY p.id, p.ma_sku, p.ma_vach, p.ten, p.don_vi_tinh, p.ton_toi_thieu;
GO

-- Cảnh báo tồn dưới mức tối thiểu
CREATE VIEW vw_canh_bao_ton AS
SELECT * FROM vw_ton_kho_san_pham WHERE so_luong_ton <= ton_toi_thieu;
GO

-- Tuổi hàng tồn theo lô: số ngày từ ngày nhập + số ngày còn hạn
CREATE VIEW vw_tuoi_hang AS
SELECT l.id AS lo_id, p.id AS san_pham_id, p.ma_sku, p.ten, l.so_lo, l.ngay_nhap_lo, l.han_su_dung,
       l.so_luong_ton, l.so_luong_ton * l.don_gia_nhap AS gia_tri_ton,
       DATEDIFF(DAY, l.ngay_nhap_lo, CAST(GETDATE() AS DATE)) AS so_ngay_ton,
       CASE WHEN l.han_su_dung IS NULL THEN NULL ELSE DATEDIFF(DAY, CAST(GETDATE() AS DATE), l.han_su_dung) END AS so_ngay_con_han,
       CASE WHEN DATEDIFF(DAY, l.ngay_nhap_lo, CAST(GETDATE() AS DATE)) <= 30 THEN N'0-30 ngày'
            WHEN DATEDIFF(DAY, l.ngay_nhap_lo, CAST(GETDATE() AS DATE)) <= 60 THEN N'31-60 ngày'
            WHEN DATEDIFF(DAY, l.ngay_nhap_lo, CAST(GETDATE() AS DATE)) <= 90 THEN N'61-90 ngày'
            ELSE N'Trên 90 ngày' END AS nhom_tuoi
FROM ton_kho_lo l JOIN san_pham p ON p.id = l.san_pham_id
WHERE l.so_luong_ton > 0;
GO

-- Doanh thu theo ngày
CREATE VIEW vw_doanh_thu_ngay AS
SELECT CAST(ngay_ban AS DATE) AS ngay, COUNT(*) AS so_hoa_don_ban,
       SUM(tong_tien) AS doanh_thu, SUM(tien_giam_gia) AS giam_gia, SUM(tien_thue) AS vat
FROM hoa_don_ban WHERE trang_thai = 'HOAN_TAT'
GROUP BY CAST(ngay_ban AS DATE);
GO

/* =====================  SP: DANH MỤC  ===================== */
-- Tìm kiếm / lọc / sắp xếp / phân trang sản phẩm
CREATE PROCEDURE sp_SanPham_TimKiem
    @tu_khoa NVARCHAR(100) = NULL, @danh_muc_id INT = NULL,
    @sap_xep VARCHAR(20) = 'name', @giam_dan BIT = 0,
    @trang INT = 1, @so_dong INT = 20
AS
BEGIN
    SET NOCOUNT ON;
    SELECT COUNT(*) AS tong FROM san_pham p
    WHERE p.da_xoa = 0 AND (@danh_muc_id IS NULL OR p.danh_muc_id = @danh_muc_id)
      AND (@tu_khoa IS NULL OR p.ten LIKE N'%' + @tu_khoa + N'%' OR p.ma_sku = @tu_khoa OR p.ma_vach = @tu_khoa);

    SELECT p.id, p.ma_sku, p.ma_vach, p.ten, p.danh_muc_id, c.ten AS ten_danh_muc, p.don_vi_tinh,
           p.gia_von, p.gia_ban, p.ton_toi_thieu, ISNULL(s.so_luong,0) AS so_luong_ton
    FROM san_pham p
    JOIN danh_muc c ON c.id = p.danh_muc_id
    OUTER APPLY (SELECT SUM(so_luong_ton) AS so_luong FROM ton_kho_lo WHERE san_pham_id = p.id) s
    WHERE p.da_xoa = 0 AND (@danh_muc_id IS NULL OR p.danh_muc_id = @danh_muc_id)
      AND (@tu_khoa IS NULL OR p.ten LIKE N'%' + @tu_khoa + N'%' OR p.ma_sku = @tu_khoa OR p.ma_vach = @tu_khoa)
    ORDER BY
      CASE WHEN @sap_xep='name'  AND @giam_dan=0 THEN p.ten END ASC,
      CASE WHEN @sap_xep='name'  AND @giam_dan=1 THEN p.ten END DESC,
      CASE WHEN @sap_xep='price' AND @giam_dan=0 THEN p.gia_ban END ASC,
      CASE WHEN @sap_xep='price' AND @giam_dan=1 THEN p.gia_ban END DESC,
      p.id
    OFFSET (@trang - 1) * @so_dong ROWS FETCH NEXT @so_dong ROWS ONLY;
END
GO

-- Quét ma_vach ở POS: trả giá + tồn + khuyến mãi đang chạy
CREATE PROCEDURE sp_SanPham_TheoMaVach @ma_vach VARCHAR(30)
AS
BEGIN
    SET NOCOUNT ON;
    SELECT p.id, p.ma_sku, p.ma_vach, p.ten, p.don_vi_tinh, p.gia_ban, t.thue_suat AS thue_suat_dong,
           ISNULL((SELECT SUM(so_luong_ton) FROM ton_kho_lo WHERE san_pham_id = p.id AND (han_su_dung IS NULL OR han_su_dung > CAST(GETDATE() AS DATE))),0) AS so_luong_kha_dung
    FROM san_pham p JOIN thue t ON t.id = p.thue_id
    WHERE p.ma_vach = @ma_vach AND p.da_xoa = 0 AND p.dang_hoat_dong = 1;
END
GO

/* =====================  SP: NHẬP KHO  ===================== */
-- Tạo phiếu nhập: tạo lô, cộng tồn, ghi thẻ kho, cập nhật công nợ NCC, trạng thái PO
CREATE PROCEDURE sp_PhieuNhap_Tao
    @don_dat_hang_id INT = NULL, @nha_cung_cap_id INT, @ngay_nhap DATE, @da_thanh_toan DECIMAL(18,2) = 0,
    @ghi_chu NVARCHAR(250) = NULL, @nguoi_tao_id INT, @chi_tiet dbo.KieuChiTietNhap READONLY,
    @phieu_nhap_id INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON; SET XACT_ABORT ON;
    IF NOT EXISTS (SELECT 1 FROM @chi_tiet) THROW 50001, N'Phiếu nhập không có dòng hàng', 1;
    BEGIN TRAN;
    DECLARE @tong DECIMAL(18,2) = (SELECT SUM(so_luong * don_gia_nhap) FROM @chi_tiet);
    IF @da_thanh_toan > @tong THROW 50002, N'Số tiền trả vượt tổng phiếu nhập', 1;

    INSERT phieu_nhap(ma, don_dat_hang_id, nha_cung_cap_id, ngay_nhap, tong_tien, da_thanh_toan, ghi_chu, nguoi_tao_id)
    VALUES ('PN' + RIGHT('000000' + CAST(NEXT VALUE FOR seq_phieu_nhap AS VARCHAR(10)), 6),
            @don_dat_hang_id, @nha_cung_cap_id, @ngay_nhap, @tong, @da_thanh_toan, @ghi_chu, @nguoi_tao_id);
    SET @phieu_nhap_id = SCOPE_IDENTITY();

    DECLARE @sp_id INT, @so_lo VARCHAR(30), @nsx DATE, @hsd DATE, @so_luong DECIMAL(18,3), @gia_von_dong DECIMAL(18,2),
            @ct_id INT, @lo_id INT, @ton_hien_tai DECIMAL(18,3);
    DECLARE cur CURSOR LOCAL FAST_FORWARD FOR SELECT san_pham_id, so_lo, ngay_san_xuat, han_su_dung, so_luong, don_gia_nhap FROM @chi_tiet;
    OPEN cur; FETCH NEXT FROM cur INTO @sp_id, @so_lo, @nsx, @hsd, @so_luong, @gia_von_dong;
    WHILE @@FETCH_STATUS = 0
    BEGIN
        INSERT chi_tiet_phieu_nhap(phieu_nhap_id, san_pham_id, so_lo, ngay_san_xuat, han_su_dung, so_luong, don_gia_nhap)
        VALUES (@phieu_nhap_id, @sp_id, @so_lo, @nsx, @hsd, @so_luong, @gia_von_dong);
        SET @ct_id = SCOPE_IDENTITY();

        SELECT @lo_id = id FROM ton_kho_lo WITH (UPDLOCK) WHERE san_pham_id = @sp_id AND so_lo = @so_lo;
        IF @lo_id IS NULL
        BEGIN
            INSERT ton_kho_lo(san_pham_id, so_lo, chi_tiet_phieu_nhap_id, ngay_nhap_lo, han_su_dung, don_gia_nhap, so_luong_ton)
            VALUES (@sp_id, @so_lo, @ct_id, @ngay_nhap, @hsd, @gia_von_dong, @so_luong);
            SET @lo_id = SCOPE_IDENTITY();
        END
        ELSE UPDATE ton_kho_lo SET so_luong_ton += @so_luong WHERE id = @lo_id;

        SELECT @ton_hien_tai = ISNULL(SUM(so_luong_ton),0) FROM ton_kho_lo WHERE san_pham_id = @sp_id;
        INSERT the_kho(san_pham_id, lo_id, loai_giao_dich, chung_tu_id, so_luong_nhap, ton_sau, don_gia_nhap)
        VALUES (@sp_id, @lo_id, 'NHAP_KHO', @phieu_nhap_id, @so_luong, @ton_hien_tai, @gia_von_dong);

        UPDATE san_pham SET gia_von = @gia_von_dong, ngay_cap_nhat = SYSDATETIME() WHERE id = @sp_id;   -- giá vốn gần nhất
        SET @lo_id = NULL;
        FETCH NEXT FROM cur INTO @sp_id, @so_lo, @nsx, @hsd, @so_luong, @gia_von_dong;
    END
    CLOSE cur; DEALLOCATE cur;

    UPDATE nha_cung_cap SET cong_no += (@tong - @da_thanh_toan) WHERE id = @nha_cung_cap_id;
    IF @da_thanh_toan > 0
        INSERT thanh_toan(ma, loai_doi_tuong, nha_cung_cap_id, loai_chung_tu, chung_tu_id, so_tien, hinh_thuc, thanh_toan_luc, nguoi_tao_id)
        VALUES ('PC' + RIGHT('000000' + CAST(NEXT VALUE FOR seq_thanh_toan AS VARCHAR(10)), 6),
                'NHA_CUNG_CAP', @nha_cung_cap_id, 'NHAP_KHO', @phieu_nhap_id, @da_thanh_toan, 'CHUYEN_KHOAN', SYSDATETIME(), @nguoi_tao_id);
    IF @don_dat_hang_id IS NOT NULL UPDATE don_dat_hang SET trang_thai = 'DA_NHAP' WHERE id = @don_dat_hang_id;
    COMMIT;
END
GO

/* =====================  SP: BÁN HÀNG (POS)  ===================== */
-- Thanh toán 1 giỏ hàng: giá + KM tự tính, xuất kho FEFO, thẻ kho, công nợ khách, hoá đơn VAT nếu cần
CREATE PROCEDURE sp_BanHang_ThanhToan
    @thu_ngan_id INT, @ca_id INT = NULL, @khach_hang_id INT = NULL,
    @hinh_thuc_thanh_toan VARCHAR(20), @da_thanh_toan DECIMAL(18,2) = NULL,
    @xuat_vat BIT = 0, @chi_tiet dbo.KieuChiTietBan READONLY,
    @hoa_don_ban_id INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON; SET XACT_ABORT ON;
    DECLARE @bay_gio DATETIME2 = SYSDATETIME();
    IF NOT EXISTS (SELECT 1 FROM @chi_tiet) THROW 50010, N'Giỏ hàng trống', 1;
    IF @hinh_thuc_thanh_toan = 'GHI_NO' AND @khach_hang_id IS NULL THROW 50011, N'Ghi nợ phải chọn khách hàng', 1;

    BEGIN TRAN;
    -- gộp dòng trùng sản phẩm, tính giá và khuyến mãi tốt nhất (giá đã gồm VAT)
    SELECT i.san_pham_id, SUM(i.so_luong) AS so_luong, p.gia_ban AS don_gia_ban, t.thue_suat AS thue_suat_dong,
           pr.khuyen_mai_id,
           CAST(ISNULL(pr.giam_moi_don_vi,0) * SUM(i.so_luong) AS DECIMAL(18,2)) AS giam_gia
    INTO #gio_hang
    FROM @chi_tiet i
    JOIN san_pham p ON p.id = i.san_pham_id AND p.da_xoa = 0 AND p.dang_hoat_dong = 1
    JOIN thue t ON t.id = p.thue_id
    OUTER APPLY (
        SELECT TOP 1 pm.id AS khuyen_mai_id,
               CASE pm.kieu_giam WHEN 'PHAN_TRAM' THEN p.gia_ban * pm.gia_tri_giam / 100
                                     ELSE CASE WHEN pm.gia_tri_giam > p.gia_ban THEN p.gia_ban ELSE pm.gia_tri_giam END END AS giam_moi_don_vi
        FROM khuyen_mai pm JOIN khuyen_mai_ap_dung pt ON pt.khuyen_mai_id = pm.id
        WHERE pm.dang_hoat_dong = 1 AND pm.pham_vi IN ('SAN_PHAM','NHOM') AND @bay_gio BETWEEN pm.bat_dau AND pm.ket_thuc
          AND (pt.san_pham_id = p.id OR pt.danh_muc_id = p.danh_muc_id
               OR pt.danh_muc_id = (SELECT cha_id FROM danh_muc WHERE id = p.danh_muc_id))
        ORDER BY CASE pm.kieu_giam WHEN 'PHAN_TRAM' THEN p.gia_ban * pm.gia_tri_giam / 100
                                       ELSE CASE WHEN pm.gia_tri_giam > p.gia_ban THEN p.gia_ban ELSE pm.gia_tri_giam END END DESC
    ) pr
    GROUP BY i.san_pham_id, p.gia_ban, t.thue_suat, pr.khuyen_mai_id, pr.giam_moi_don_vi;

    IF (SELECT COUNT(*) FROM #gio_hang) <> (SELECT COUNT(DISTINCT san_pham_id) FROM @chi_tiet)
        THROW 50012, N'Có sản phẩm không tồn tại hoặc ngừng bán', 1;

    -- kiểm tra tồn khả dụng (không tính lô đã hết hạn)
    IF EXISTS (SELECT 1 FROM #gio_hang c
               WHERE c.so_luong > ISNULL((SELECT SUM(so_luong_ton) FROM ton_kho_lo WITH (UPDLOCK, HOLDLOCK)
                                     WHERE san_pham_id = c.san_pham_id AND (han_su_dung IS NULL OR han_su_dung > CAST(@bay_gio AS DATE))),0))
        THROW 50013, N'Không đủ tồn kho', 1;

    DECLARE @tien_hang DECIMAL(18,2) = (SELECT SUM(so_luong * don_gia_ban) FROM #gio_hang),
            @tien_giam     DECIMAL(18,2) = (SELECT SUM(giam_gia) FROM #gio_hang);
    -- khuyến mãi theo hoá đơn
    DECLARE @km_hoa_don DECIMAL(18,2) = ISNULL((SELECT TOP 1
              CASE kieu_giam WHEN 'PHAN_TRAM' THEN (@tien_hang - @tien_giam) * gia_tri_giam / 100 ELSE gia_tri_giam END
              FROM khuyen_mai WHERE dang_hoat_dong = 1 AND pham_vi = 'HOA_DON' AND @bay_gio BETWEEN bat_dau AND ket_thuc
                AND (@tien_hang - @tien_giam) >= don_toi_thieu ORDER BY gia_tri_giam DESC),0);
    SET @tien_giam += @km_hoa_don;
    DECLARE @tong DECIMAL(18,2) = @tien_hang - @tien_giam;
    DECLARE @thue DECIMAL(18,2) = (SELECT SUM((so_luong*don_gia_ban - giam_gia) * thue_suat_dong / (100 + thue_suat_dong)) FROM #gio_hang);
    IF @hinh_thuc_thanh_toan <> 'GHI_NO' SET @da_thanh_toan = @tong;
    ELSE SET @da_thanh_toan = ISNULL(@da_thanh_toan, 0);
    IF @da_thanh_toan > @tong THROW 50014, N'Số tiền thanh toán vượt tổng hoá đơn', 1;

    INSERT hoa_don_ban(ma, ca_id, thu_ngan_id, khach_hang_id, ngay_ban, tien_hang, tien_giam_gia, tien_thue,
                 tong_tien, da_thanh_toan, hinh_thuc_thanh_toan)
    VALUES ('HD' + RIGHT('000000' + CAST(NEXT VALUE FOR seq_hoa_don_ban AS VARCHAR(10)), 6),
            @ca_id, @thu_ngan_id, @khach_hang_id, @bay_gio, @tien_hang, @tien_giam, @thue, @tong, @da_thanh_toan, @hinh_thuc_thanh_toan);
    SET @hoa_don_ban_id = SCOPE_IDENTITY();

    -- từng dòng: xuất kho FEFO (lô hết hạn sớm nhất trước, hết hạn bằng nhau thì nhập trước)
    DECLARE @sp_id INT, @so_luong DECIMAL(18,3), @gia DECIMAL(18,2), @thue_suat DECIMAL(5,2), @km_id INT, @giam_dong DECIMAL(18,2),
            @ct_id INT, @can_xuat DECIMAL(18,3), @lo_id INT, @sl_lo DECIMAL(18,3), @gia_von_lo DECIMAL(18,2),
            @lay DECIMAL(18,3), @gia_von_dong DECIMAL(18,2), @ton_hien_tai DECIMAL(18,3);
    DECLARE c1 CURSOR LOCAL FAST_FORWARD FOR SELECT san_pham_id, so_luong, don_gia_ban, thue_suat_dong, khuyen_mai_id, giam_gia FROM #gio_hang;
    OPEN c1; FETCH NEXT FROM c1 INTO @sp_id, @so_luong, @gia, @thue_suat, @km_id, @giam_dong;
    WHILE @@FETCH_STATUS = 0
    BEGIN
        INSERT chi_tiet_hoa_don_ban(hoa_don_ban_id, san_pham_id, so_luong, don_gia_ban, giam_gia, thue_suat_dong, thanh_tien, tien_von, khuyen_mai_id)
        VALUES (@hoa_don_ban_id, @sp_id, @so_luong, @gia, @giam_dong, @thue_suat, @so_luong*@gia - @giam_dong, 0, @km_id);
        SET @ct_id = SCOPE_IDENTITY(); SET @can_xuat = @so_luong; SET @gia_von_dong = 0;

        DECLARE c2 CURSOR LOCAL FAST_FORWARD FOR
            SELECT id, so_luong_ton, don_gia_nhap FROM ton_kho_lo
            WHERE san_pham_id = @sp_id AND so_luong_ton > 0 AND (han_su_dung IS NULL OR han_su_dung > CAST(@bay_gio AS DATE))
            ORDER BY ISNULL(han_su_dung, '9999-12-31'), ngay_nhap_lo, id;
        OPEN c2; FETCH NEXT FROM c2 INTO @lo_id, @sl_lo, @gia_von_lo;
        WHILE @@FETCH_STATUS = 0 AND @can_xuat > 0
        BEGIN
            SET @lay = CASE WHEN @sl_lo < @can_xuat THEN @sl_lo ELSE @can_xuat END;
            UPDATE ton_kho_lo SET so_luong_ton -= @lay WHERE id = @lo_id;
            INSERT chi_tiet_ban_theo_lo(chi_tiet_ban_id, lo_id, so_luong, don_gia_nhap) VALUES (@ct_id, @lo_id, @lay, @gia_von_lo);
            SELECT @ton_hien_tai = SUM(so_luong_ton) FROM ton_kho_lo WHERE san_pham_id = @sp_id;
            INSERT the_kho(san_pham_id, lo_id, loai_giao_dich, chung_tu_id, so_luong_xuat, ton_sau, don_gia_nhap)
            VALUES (@sp_id, @lo_id, 'BAN_HANG', @hoa_don_ban_id, @lay, @ton_hien_tai, @gia_von_lo);
            SET @gia_von_dong += @lay * @gia_von_lo; SET @can_xuat -= @lay;
            FETCH NEXT FROM c2 INTO @lo_id, @sl_lo, @gia_von_lo;
        END
        CLOSE c2; DEALLOCATE c2;
        UPDATE chi_tiet_hoa_don_ban SET tien_von = @gia_von_dong WHERE id = @ct_id;
        FETCH NEXT FROM c1 INTO @sp_id, @so_luong, @gia, @thue_suat, @km_id, @giam_dong;
    END
    CLOSE c1; DEALLOCATE c1;

    IF @tong > @da_thanh_toan UPDATE khach_hang SET cong_no += (@tong - @da_thanh_toan) WHERE id = @khach_hang_id;

    IF @xuat_vat = 1
        INSERT hoa_don_vat(so_hoa_don, hoa_don_ban_id, ngay_xuat, ten_nguoi_mua, mst_nguoi_mua, dia_chi_nguoi_mua, tien_hang, tien_vat, tong_tien)
        SELECT 'VAT' + RIGHT('000000' + CAST(NEXT VALUE FOR seq_hoa_don_vat AS VARCHAR(10)), 6), @hoa_don_ban_id, @bay_gio,
               ISNULL(c.ten, N'Khách lẻ'), c.ma_so_thue, c.dia_chi, @tong - @thue, @thue, @tong
        FROM (SELECT 1 AS x) d LEFT JOIN khach_hang c ON c.id = @khach_hang_id;
    COMMIT;
    DROP TABLE #gio_hang;
END
GO

/* =====================  SP: TRẢ HÀNG  ===================== */
CREATE PROCEDURE sp_TraHang_Tao
    @hoa_don_ban_id INT, @ly_do NVARCHAR(200) = NULL, @nguoi_tao_id INT,
    @chi_tiet dbo.KieuChiTietTra READONLY, @phieu_tra_id INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON; SET XACT_ABORT ON;
    BEGIN TRAN;
    -- không cho trả quá số đã mua (trừ số đã trả trước đó)
    IF EXISTS (
        SELECT 1 FROM @chi_tiet r JOIN chi_tiet_hoa_don_ban si ON si.id = r.chi_tiet_ban_id
        WHERE si.hoa_don_ban_id <> @hoa_don_ban_id
           OR r.so_luong + ISNULL((SELECT SUM(so_luong) FROM chi_tiet_tra_hang WHERE chi_tiet_ban_id = si.id),0) > si.so_luong)
        THROW 50020, N'Số lượng trả không hợp lệ hoặc vượt số đã mua', 1;
    IF EXISTS (SELECT 1 FROM @chi_tiet r WHERE NOT EXISTS (SELECT 1 FROM chi_tiet_ban_theo_lo sl WHERE sl.chi_tiet_ban_id = r.chi_tiet_ban_id AND sl.lo_id = r.lo_id))
        THROW 50021, N'Lô trả không thuộc dòng hàng đã bán', 1;

    DECLARE @hoan_tien DECIMAL(18,2) = (SELECT SUM(ROUND(r.so_luong * si.thanh_tien / si.so_luong, 2)) FROM @chi_tiet r JOIN chi_tiet_hoa_don_ban si ON si.id = r.chi_tiet_ban_id);
    INSERT phieu_tra_hang(ma, hoa_don_ban_id, ngay_tra, tien_hoan, ly_do, nguoi_tao_id)
    VALUES ('TH' + RIGHT('000000' + CAST(NEXT VALUE FOR seq_phieu_tra AS VARCHAR(10)), 6), @hoa_don_ban_id, SYSDATETIME(), @hoan_tien, @ly_do, @nguoi_tao_id);
    SET @phieu_tra_id = SCOPE_IDENTITY();

    INSERT chi_tiet_tra_hang(phieu_tra_id, chi_tiet_ban_id, lo_id, so_luong, so_tien)
    SELECT @phieu_tra_id, r.chi_tiet_ban_id, r.lo_id, r.so_luong, ROUND(r.so_luong * si.thanh_tien / si.so_luong, 2)
    FROM @chi_tiet r JOIN chi_tiet_hoa_don_ban si ON si.id = r.chi_tiet_ban_id;

    UPDATE l SET so_luong_ton += x.so_luong FROM ton_kho_lo l JOIN (SELECT lo_id, SUM(so_luong) so_luong FROM @chi_tiet GROUP BY lo_id) x ON x.lo_id = l.id;

    INSERT the_kho(san_pham_id, lo_id, loai_giao_dich, chung_tu_id, so_luong_nhap, ton_sau, don_gia_nhap)
    SELECT si.san_pham_id, r.lo_id, 'TRA_HANG', @phieu_tra_id, r.so_luong,
           (SELECT SUM(so_luong_ton) FROM ton_kho_lo WHERE san_pham_id = si.san_pham_id), l.don_gia_nhap
    FROM @chi_tiet r JOIN chi_tiet_hoa_don_ban si ON si.id = r.chi_tiet_ban_id JOIN ton_kho_lo l ON l.id = r.lo_id;
    COMMIT;
END
GO

/* =====================  SP: THANH TOÁN CÔNG NỢ  ===================== */
CREATE PROCEDURE sp_ThanhToan_Tao
    @loai_doi_tuong VARCHAR(20), @doi_tuong_id INT, @so_tien DECIMAL(18,2), @hinh_thuc VARCHAR(20),
    @ghi_chu NVARCHAR(200) = NULL, @nguoi_tao_id INT, @thanh_toan_id INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON; SET XACT_ABORT ON;
    BEGIN TRAN;
    DECLARE @cong_no DECIMAL(18,2) =
        CASE WHEN @loai_doi_tuong = 'KHACH_HANG' THEN (SELECT cong_no FROM khach_hang WITH (UPDLOCK) WHERE id = @doi_tuong_id)
             ELSE (SELECT cong_no FROM nha_cung_cap WITH (UPDLOCK) WHERE id = @doi_tuong_id) END;
    IF @cong_no IS NULL THROW 50030, N'Không tìm thấy đối tượng công nợ', 1;
    IF @so_tien <= 0 OR @so_tien > @cong_no THROW 50031, N'Số tiền không hợp lệ hoặc vượt công nợ hiện tại', 1;

    DECLARE @tien_to CHAR(2) = CASE WHEN @loai_doi_tuong = 'KHACH_HANG' THEN 'PT' ELSE 'PC' END;
    INSERT thanh_toan(ma, loai_doi_tuong, khach_hang_id, nha_cung_cap_id, so_tien, hinh_thuc, thanh_toan_luc, ghi_chu, nguoi_tao_id)
    VALUES (@tien_to + RIGHT('000000' + CAST(NEXT VALUE FOR seq_thanh_toan AS VARCHAR(10)), 6), @loai_doi_tuong,
            CASE WHEN @loai_doi_tuong='KHACH_HANG' THEN @doi_tuong_id END, CASE WHEN @loai_doi_tuong='NHA_CUNG_CAP' THEN @doi_tuong_id END,
            @so_tien, @hinh_thuc, SYSDATETIME(), @ghi_chu, @nguoi_tao_id);
    SET @thanh_toan_id = SCOPE_IDENTITY();
    IF @loai_doi_tuong = 'KHACH_HANG' UPDATE khach_hang SET cong_no -= @so_tien WHERE id = @doi_tuong_id;
    ELSE UPDATE nha_cung_cap SET cong_no -= @so_tien WHERE id = @doi_tuong_id;
    COMMIT;
END
GO

/* =====================  SP: BÁO CÁO & DASHBOARD  ===================== */
-- Bán hàng theo ngày
CREATE PROCEDURE sp_BaoCao_BanTheoNgay @tu_ngay DATE, @den_ngay DATE
AS BEGIN
    SET NOCOUNT ON;
    SELECT ngay, so_hoa_don_ban, doanh_thu, giam_gia, vat FROM vw_doanh_thu_ngay
    WHERE ngay BETWEEN @tu_ngay AND @den_ngay ORDER BY ngay;
END
GO

-- Bán hàng theo ca
CREATE PROCEDURE sp_BaoCao_BanTheoCa @tu_ngay DATE, @den_ngay DATE
AS BEGIN
    SET NOCOUNT ON;
    SELECT sh.id AS ca_id, u.ho_ten AS thu_ngan, sh.mo_ca_luc, sh.dong_ca_luc,
           COUNT(s.id) AS so_hoa_don_ban, ISNULL(SUM(s.tong_tien),0) AS doanh_thu,
           ISNULL(SUM(CASE WHEN s.hinh_thuc_thanh_toan='TIEN_MAT' THEN s.da_thanh_toan END),0) AS tien_mat_thu
    FROM ca_lam_viec sh JOIN nguoi_dung u ON u.id = sh.thu_ngan_id
    LEFT JOIN hoa_don_ban s ON s.ca_id = sh.id AND s.trang_thai = 'HOAN_TAT'
    WHERE CAST(sh.mo_ca_luc AS DATE) BETWEEN @tu_ngay AND @den_ngay
    GROUP BY sh.id, u.ho_ten, sh.mo_ca_luc, sh.dong_ca_luc ORDER BY sh.mo_ca_luc;
END
GO

-- Lợi nhuận gộp (doanh thu chưa VAT - giá vốn), đã trừ hàng trả
CREATE PROCEDURE sp_BaoCao_LoiNhuanGop @tu_ngay DATE, @den_ngay DATE
AS BEGIN
    SET NOCOUNT ON;
    SELECT p.id AS san_pham_id, p.ma_sku, p.ten,
           SUM(si.so_luong) AS so_luong_ban,
           SUM(si.thanh_tien - si.thanh_tien * si.thue_suat_dong / (100 + si.thue_suat_dong)) AS doanh_thu_chua_vat,
           SUM(si.tien_von) AS gia_von_hang_ban,
           SUM(si.thanh_tien - si.thanh_tien * si.thue_suat_dong / (100 + si.thue_suat_dong) - si.tien_von) AS loi_nhuan_gop
    FROM chi_tiet_hoa_don_ban si JOIN hoa_don_ban s ON s.id = si.hoa_don_ban_id AND s.trang_thai = 'HOAN_TAT'
    JOIN san_pham p ON p.id = si.san_pham_id
    WHERE CAST(s.ngay_ban AS DATE) BETWEEN @tu_ngay AND @den_ngay
    GROUP BY p.id, p.ma_sku, p.ten ORDER BY loi_nhuan_gop DESC;
END
GO

-- Tồn kho theo lô tại thời điểm hiện tại
CREATE PROCEDURE sp_BaoCao_TonTheoLo @san_pham_id INT = NULL
AS BEGIN
    SET NOCOUNT ON;
    SELECT * FROM vw_tuoi_hang WHERE @san_pham_id IS NULL OR san_pham_id = @san_pham_id ORDER BY ten, han_su_dung;
END
GO

-- Tuổi hàng: gom theo nhóm tuổi
CREATE PROCEDURE sp_BaoCao_TuoiHang
AS BEGIN
    SET NOCOUNT ON;
    SELECT nhom_tuoi, COUNT(DISTINCT san_pham_id) AS so_san_pham, SUM(so_luong_ton) AS so_luong, SUM(gia_tri_ton) AS gia_tri_ton
    FROM vw_tuoi_hang GROUP BY nhom_tuoi ORDER BY MIN(so_ngay_ton);
END
GO

-- Thẻ kho của 1 sản phẩm
CREATE PROCEDURE sp_BaoCao_TheKho @san_pham_id INT, @tu_ngay DATE = NULL, @den_ngay DATE = NULL
AS BEGIN
    SET NOCOUNT ON;
    SELECT sc.id, sc.ngay_tao, sc.loai_giao_dich, sc.chung_tu_id, l.so_lo, sc.so_luong_nhap, sc.so_luong_xuat, sc.ton_sau, sc.don_gia_nhap
    FROM the_kho sc LEFT JOIN ton_kho_lo l ON l.id = sc.lo_id
    WHERE sc.san_pham_id = @san_pham_id
      AND (@tu_ngay IS NULL OR CAST(sc.ngay_tao AS DATE) >= @tu_ngay) AND (@den_ngay IS NULL OR CAST(sc.ngay_tao AS DATE) <= @den_ngay)
    ORDER BY sc.id;
END
GO

-- Dashboard KPI: doanh thu hôm nay, số hoá đơn, top sản phẩm, cảnh báo tồn
CREATE PROCEDURE sp_Dashboard_Kpi @ngay DATE = NULL, @top_n INT = 5
AS BEGIN
    SET NOCOUNT ON;
    SET @ngay = ISNULL(@ngay, CAST(GETDATE() AS DATE));
    SELECT ISNULL(SUM(tong_tien),0) AS doanh_thu_hom_nay, COUNT(*) AS so_hoa_don_hom_nay,
           ISNULL(SUM(tong_tien),0) / NULLIF(COUNT(*),0) AS trung_binh_hoa_don,
           (SELECT COUNT(*) FROM vw_canh_bao_ton) AS so_sp_sap_het,
           (SELECT ISNULL(SUM(gia_tri_ton),0) FROM vw_ton_kho_san_pham) AS gia_tri_ton,
           (SELECT ISNULL(SUM(cong_no),0) FROM khach_hang) AS cong_no_khach,
           (SELECT ISNULL(SUM(cong_no),0) FROM nha_cung_cap) AS cong_no_ncc
    FROM hoa_don_ban WHERE trang_thai = 'HOAN_TAT' AND CAST(ngay_ban AS DATE) = @ngay;

    SELECT TOP (@top_n) p.id, p.ma_sku, p.ten, SUM(si.so_luong) AS so_luong_ban, SUM(si.thanh_tien) AS doanh_thu
    FROM chi_tiet_hoa_don_ban si JOIN hoa_don_ban s ON s.id = si.hoa_don_ban_id AND s.trang_thai='HOAN_TAT'
    JOIN san_pham p ON p.id = si.san_pham_id
    WHERE CAST(s.ngay_ban AS DATE) = @ngay GROUP BY p.id, p.ma_sku, p.ten ORDER BY doanh_thu DESC;
END
GO
