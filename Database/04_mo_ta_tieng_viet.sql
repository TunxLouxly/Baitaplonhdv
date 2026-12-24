/* 04_mo_ta_tieng_viet.sql - gắn mô tả (MS_Description) cho bảng và cột, xem trong SSMS: Properties > Extended Properties */
USE QuanLyBanLeKho;
GO
EXEC sp_addextendedproperty N'MS_Description', N'Vai trò (quyền)', N'SCHEMA', N'dbo', N'TABLE', N'vai_tro';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'vai_tro', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Mã quyền (ADMIN, CASHIER, WAREHOUSE, ACCOUNTANT)', N'SCHEMA', N'dbo', N'TABLE', N'vai_tro', N'COLUMN', N'ma';
EXEC sp_addextendedproperty N'MS_Description', N'Tên vai trò (Quản trị, Thu ngân, Thủ kho, Kế toán)', N'SCHEMA', N'dbo', N'TABLE', N'vai_tro', N'COLUMN', N'ten';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Tài khoản người dùng', N'SCHEMA', N'dbo', N'TABLE', N'nguoi_dung';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'nguoi_dung', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Tên đăng nhập', N'SCHEMA', N'dbo', N'TABLE', N'nguoi_dung', N'COLUMN', N'ten_dang_nhap';
EXEC sp_addextendedproperty N'MS_Description', N'Mật khẩu đã mã hoá (BCrypt)', N'SCHEMA', N'dbo', N'TABLE', N'nguoi_dung', N'COLUMN', N'mat_khau_ma_hoa';
EXEC sp_addextendedproperty N'MS_Description', N'Họ và tên', N'SCHEMA', N'dbo', N'TABLE', N'nguoi_dung', N'COLUMN', N'ho_ten';
EXEC sp_addextendedproperty N'MS_Description', N'Email', N'SCHEMA', N'dbo', N'TABLE', N'nguoi_dung', N'COLUMN', N'email';
EXEC sp_addextendedproperty N'MS_Description', N'Số điện thoại', N'SCHEMA', N'dbo', N'TABLE', N'nguoi_dung', N'COLUMN', N'so_dien_thoai';
EXEC sp_addextendedproperty N'MS_Description', N'Mã vai trò', N'SCHEMA', N'dbo', N'TABLE', N'nguoi_dung', N'COLUMN', N'vai_tro_id';
EXEC sp_addextendedproperty N'MS_Description', N'Đang hoạt động (1=có, 0=không)', N'SCHEMA', N'dbo', N'TABLE', N'nguoi_dung', N'COLUMN', N'dang_hoat_dong';
EXEC sp_addextendedproperty N'MS_Description', N'Đã xoá mềm (1=đã xoá, 0=còn dùng)', N'SCHEMA', N'dbo', N'TABLE', N'nguoi_dung', N'COLUMN', N'da_xoa';
EXEC sp_addextendedproperty N'MS_Description', N'Ngày giờ tạo', N'SCHEMA', N'dbo', N'TABLE', N'nguoi_dung', N'COLUMN', N'ngay_tao';
EXEC sp_addextendedproperty N'MS_Description', N'Ngày giờ cập nhật gần nhất', N'SCHEMA', N'dbo', N'TABLE', N'nguoi_dung', N'COLUMN', N'ngay_cap_nhat';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Token làm mới đăng nhập (JWT)', N'SCHEMA', N'dbo', N'TABLE', N'token_lam_moi';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'token_lam_moi', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Mã người dùng', N'SCHEMA', N'dbo', N'TABLE', N'token_lam_moi', N'COLUMN', N'nguoi_dung_id';
EXEC sp_addextendedproperty N'MS_Description', N'Chuỗi token', N'SCHEMA', N'dbo', N'TABLE', N'token_lam_moi', N'COLUMN', N'token';
EXEC sp_addextendedproperty N'MS_Description', N'Thời điểm hết hạn', N'SCHEMA', N'dbo', N'TABLE', N'token_lam_moi', N'COLUMN', N'het_han_luc';
EXEC sp_addextendedproperty N'MS_Description', N'Thời điểm bị thu hồi', N'SCHEMA', N'dbo', N'TABLE', N'token_lam_moi', N'COLUMN', N'thu_hoi_luc';
EXEC sp_addextendedproperty N'MS_Description', N'Ngày giờ tạo', N'SCHEMA', N'dbo', N'TABLE', N'token_lam_moi', N'COLUMN', N'ngay_tao';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Nhật ký thao tác', N'SCHEMA', N'dbo', N'TABLE', N'nhat_ky';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'nhat_ky', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Mã người dùng', N'SCHEMA', N'dbo', N'TABLE', N'nhat_ky', N'COLUMN', N'nguoi_dung_id';
EXEC sp_addextendedproperty N'MS_Description', N'Hành động (CREATE/UPDATE/DELETE/LOGIN)', N'SCHEMA', N'dbo', N'TABLE', N'nhat_ky', N'COLUMN', N'hanh_dong';
EXEC sp_addextendedproperty N'MS_Description', N'Tên bảng bị tác động', N'SCHEMA', N'dbo', N'TABLE', N'nhat_ky', N'COLUMN', N'ten_bang';
EXEC sp_addextendedproperty N'MS_Description', N'Mã bản ghi bị tác động', N'SCHEMA', N'dbo', N'TABLE', N'nhat_ky', N'COLUMN', N'ban_ghi_id';
EXEC sp_addextendedproperty N'MS_Description', N'Giá trị cũ', N'SCHEMA', N'dbo', N'TABLE', N'nhat_ky', N'COLUMN', N'gia_tri_cu';
EXEC sp_addextendedproperty N'MS_Description', N'Giá trị mới', N'SCHEMA', N'dbo', N'TABLE', N'nhat_ky', N'COLUMN', N'gia_tri_moi';
EXEC sp_addextendedproperty N'MS_Description', N'Ngày giờ tạo', N'SCHEMA', N'dbo', N'TABLE', N'nhat_ky', N'COLUMN', N'ngay_tao';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Danh mục / nhóm sản phẩm', N'SCHEMA', N'dbo', N'TABLE', N'danh_muc';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'danh_muc', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Tên nhóm', N'SCHEMA', N'dbo', N'TABLE', N'danh_muc', N'COLUMN', N'ten';
EXEC sp_addextendedproperty N'MS_Description', N'Mã nhóm cha', N'SCHEMA', N'dbo', N'TABLE', N'danh_muc', N'COLUMN', N'cha_id';
EXEC sp_addextendedproperty N'MS_Description', N'Đã xoá mềm (1=đã xoá, 0=còn dùng)', N'SCHEMA', N'dbo', N'TABLE', N'danh_muc', N'COLUMN', N'da_xoa';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Mức thuế VAT', N'SCHEMA', N'dbo', N'TABLE', N'thue';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'thue', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Tên mức thuế', N'SCHEMA', N'dbo', N'TABLE', N'thue', N'COLUMN', N'ten';
EXEC sp_addextendedproperty N'MS_Description', N'Thuế suất (%)', N'SCHEMA', N'dbo', N'TABLE', N'thue', N'COLUMN', N'thue_suat';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Sản phẩm', N'SCHEMA', N'dbo', N'TABLE', N'san_pham';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'san_pham', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Mã sản phẩm nội bộ (SKU)', N'SCHEMA', N'dbo', N'TABLE', N'san_pham', N'COLUMN', N'ma_sku';
EXEC sp_addextendedproperty N'MS_Description', N'Mã vạch', N'SCHEMA', N'dbo', N'TABLE', N'san_pham', N'COLUMN', N'ma_vach';
EXEC sp_addextendedproperty N'MS_Description', N'Tên sản phẩm', N'SCHEMA', N'dbo', N'TABLE', N'san_pham', N'COLUMN', N'ten';
EXEC sp_addextendedproperty N'MS_Description', N'Mã nhóm sản phẩm', N'SCHEMA', N'dbo', N'TABLE', N'san_pham', N'COLUMN', N'danh_muc_id';
EXEC sp_addextendedproperty N'MS_Description', N'Mã mức thuế', N'SCHEMA', N'dbo', N'TABLE', N'san_pham', N'COLUMN', N'thue_id';
EXEC sp_addextendedproperty N'MS_Description', N'Đơn vị tính (gói, chai, hộp...)', N'SCHEMA', N'dbo', N'TABLE', N'san_pham', N'COLUMN', N'don_vi_tinh';
EXEC sp_addextendedproperty N'MS_Description', N'Giá vốn', N'SCHEMA', N'dbo', N'TABLE', N'san_pham', N'COLUMN', N'gia_von';
EXEC sp_addextendedproperty N'MS_Description', N'Giá bán (đã gồm VAT)', N'SCHEMA', N'dbo', N'TABLE', N'san_pham', N'COLUMN', N'gia_ban';
EXEC sp_addextendedproperty N'MS_Description', N'Tồn kho tối thiểu (dưới mức này sẽ cảnh báo)', N'SCHEMA', N'dbo', N'TABLE', N'san_pham', N'COLUMN', N'ton_toi_thieu';
EXEC sp_addextendedproperty N'MS_Description', N'Quản lý theo lô / hạn dùng', N'SCHEMA', N'dbo', N'TABLE', N'san_pham', N'COLUMN', N'quan_ly_lo';
EXEC sp_addextendedproperty N'MS_Description', N'Thuộc tính mở rộng (JSON: thương hiệu, kích cỡ...)', N'SCHEMA', N'dbo', N'TABLE', N'san_pham', N'COLUMN', N'thuoc_tinh';
EXEC sp_addextendedproperty N'MS_Description', N'Đang hoạt động (1=có, 0=không)', N'SCHEMA', N'dbo', N'TABLE', N'san_pham', N'COLUMN', N'dang_hoat_dong';
EXEC sp_addextendedproperty N'MS_Description', N'Đã xoá mềm (1=đã xoá, 0=còn dùng)', N'SCHEMA', N'dbo', N'TABLE', N'san_pham', N'COLUMN', N'da_xoa';
EXEC sp_addextendedproperty N'MS_Description', N'Ngày giờ tạo', N'SCHEMA', N'dbo', N'TABLE', N'san_pham', N'COLUMN', N'ngay_tao';
EXEC sp_addextendedproperty N'MS_Description', N'Ngày giờ cập nhật gần nhất', N'SCHEMA', N'dbo', N'TABLE', N'san_pham', N'COLUMN', N'ngay_cap_nhat';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Nhà cung cấp', N'SCHEMA', N'dbo', N'TABLE', N'nha_cung_cap';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'nha_cung_cap', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Mã nhà cung cấp', N'SCHEMA', N'dbo', N'TABLE', N'nha_cung_cap', N'COLUMN', N'ma';
EXEC sp_addextendedproperty N'MS_Description', N'Tên', N'SCHEMA', N'dbo', N'TABLE', N'nha_cung_cap', N'COLUMN', N'ten';
EXEC sp_addextendedproperty N'MS_Description', N'Mã số thuế', N'SCHEMA', N'dbo', N'TABLE', N'nha_cung_cap', N'COLUMN', N'ma_so_thue';
EXEC sp_addextendedproperty N'MS_Description', N'Số điện thoại', N'SCHEMA', N'dbo', N'TABLE', N'nha_cung_cap', N'COLUMN', N'so_dien_thoai';
EXEC sp_addextendedproperty N'MS_Description', N'Email', N'SCHEMA', N'dbo', N'TABLE', N'nha_cung_cap', N'COLUMN', N'email';
EXEC sp_addextendedproperty N'MS_Description', N'Địa chỉ', N'SCHEMA', N'dbo', N'TABLE', N'nha_cung_cap', N'COLUMN', N'dia_chi';
EXEC sp_addextendedproperty N'MS_Description', N'Công nợ hiện tại', N'SCHEMA', N'dbo', N'TABLE', N'nha_cung_cap', N'COLUMN', N'cong_no';
EXEC sp_addextendedproperty N'MS_Description', N'Đã xoá mềm (1=đã xoá, 0=còn dùng)', N'SCHEMA', N'dbo', N'TABLE', N'nha_cung_cap', N'COLUMN', N'da_xoa';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Khách hàng', N'SCHEMA', N'dbo', N'TABLE', N'khach_hang';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'khach_hang', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Mã khách hàng', N'SCHEMA', N'dbo', N'TABLE', N'khach_hang', N'COLUMN', N'ma';
EXEC sp_addextendedproperty N'MS_Description', N'Tên', N'SCHEMA', N'dbo', N'TABLE', N'khach_hang', N'COLUMN', N'ten';
EXEC sp_addextendedproperty N'MS_Description', N'Số điện thoại', N'SCHEMA', N'dbo', N'TABLE', N'khach_hang', N'COLUMN', N'so_dien_thoai';
EXEC sp_addextendedproperty N'MS_Description', N'Email', N'SCHEMA', N'dbo', N'TABLE', N'khach_hang', N'COLUMN', N'email';
EXEC sp_addextendedproperty N'MS_Description', N'Địa chỉ', N'SCHEMA', N'dbo', N'TABLE', N'khach_hang', N'COLUMN', N'dia_chi';
EXEC sp_addextendedproperty N'MS_Description', N'Mã số thuế (khi xuất hoá đơn công ty)', N'SCHEMA', N'dbo', N'TABLE', N'khach_hang', N'COLUMN', N'ma_so_thue';
EXEC sp_addextendedproperty N'MS_Description', N'Công nợ hiện tại', N'SCHEMA', N'dbo', N'TABLE', N'khach_hang', N'COLUMN', N'cong_no';
EXEC sp_addextendedproperty N'MS_Description', N'Đã xoá mềm (1=đã xoá, 0=còn dùng)', N'SCHEMA', N'dbo', N'TABLE', N'khach_hang', N'COLUMN', N'da_xoa';
EXEC sp_addextendedproperty N'MS_Description', N'Ngày giờ tạo', N'SCHEMA', N'dbo', N'TABLE', N'khach_hang', N'COLUMN', N'ngay_tao';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Đơn đặt hàng nhà cung cấp (PO)', N'SCHEMA', N'dbo', N'TABLE', N'don_dat_hang';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'don_dat_hang', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Số đơn đặt hàng (PO...)', N'SCHEMA', N'dbo', N'TABLE', N'don_dat_hang', N'COLUMN', N'ma';
EXEC sp_addextendedproperty N'MS_Description', N'Nhà cung cấp được đặt hàng', N'SCHEMA', N'dbo', N'TABLE', N'don_dat_hang', N'COLUMN', N'nha_cung_cap_id';
EXEC sp_addextendedproperty N'MS_Description', N'Ngày đặt hàng', N'SCHEMA', N'dbo', N'TABLE', N'don_dat_hang', N'COLUMN', N'ngay_dat';
EXEC sp_addextendedproperty N'MS_Description', N'Trạng thái (DRAFT nháp, APPROVED đã duyệt, RECEIVED đã nhập, CANCELLED huỷ)', N'SCHEMA', N'dbo', N'TABLE', N'don_dat_hang', N'COLUMN', N'trang_thai';
EXEC sp_addextendedproperty N'MS_Description', N'Tổng giá trị đơn đặt', N'SCHEMA', N'dbo', N'TABLE', N'don_dat_hang', N'COLUMN', N'tong_tien';
EXEC sp_addextendedproperty N'MS_Description', N'Ghi chú', N'SCHEMA', N'dbo', N'TABLE', N'don_dat_hang', N'COLUMN', N'ghi_chu';
EXEC sp_addextendedproperty N'MS_Description', N'Người tạo (mã người dùng)', N'SCHEMA', N'dbo', N'TABLE', N'don_dat_hang', N'COLUMN', N'nguoi_tao_id';
EXEC sp_addextendedproperty N'MS_Description', N'Ngày giờ tạo', N'SCHEMA', N'dbo', N'TABLE', N'don_dat_hang', N'COLUMN', N'ngay_tao';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Chi tiết đơn đặt hàng', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_don_dat_hang';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_don_dat_hang', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Mã đơn đặt hàng', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_don_dat_hang', N'COLUMN', N'don_dat_hang_id';
EXEC sp_addextendedproperty N'MS_Description', N'Mã sản phẩm', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_don_dat_hang', N'COLUMN', N'san_pham_id';
EXEC sp_addextendedproperty N'MS_Description', N'Số lượng đặt', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_don_dat_hang', N'COLUMN', N'so_luong';
EXEC sp_addextendedproperty N'MS_Description', N'Đơn giá nhập / giá vốn', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_don_dat_hang', N'COLUMN', N'don_gia_nhap';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Phiếu nhập kho', N'SCHEMA', N'dbo', N'TABLE', N'phieu_nhap';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'phieu_nhap', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Số phiếu nhập (PN...)', N'SCHEMA', N'dbo', N'TABLE', N'phieu_nhap', N'COLUMN', N'ma';
EXEC sp_addextendedproperty N'MS_Description', N'Mã đơn đặt hàng', N'SCHEMA', N'dbo', N'TABLE', N'phieu_nhap', N'COLUMN', N'don_dat_hang_id';
EXEC sp_addextendedproperty N'MS_Description', N'Nhà cung cấp giao hàng', N'SCHEMA', N'dbo', N'TABLE', N'phieu_nhap', N'COLUMN', N'nha_cung_cap_id';
EXEC sp_addextendedproperty N'MS_Description', N'Ngày nhập kho', N'SCHEMA', N'dbo', N'TABLE', N'phieu_nhap', N'COLUMN', N'ngay_nhap';
EXEC sp_addextendedproperty N'MS_Description', N'Tổng giá trị phiếu nhập', N'SCHEMA', N'dbo', N'TABLE', N'phieu_nhap', N'COLUMN', N'tong_tien';
EXEC sp_addextendedproperty N'MS_Description', N'Đã trả nhà cung cấp (phần còn lại là công nợ)', N'SCHEMA', N'dbo', N'TABLE', N'phieu_nhap', N'COLUMN', N'da_thanh_toan';
EXEC sp_addextendedproperty N'MS_Description', N'Ghi chú', N'SCHEMA', N'dbo', N'TABLE', N'phieu_nhap', N'COLUMN', N'ghi_chu';
EXEC sp_addextendedproperty N'MS_Description', N'Người tạo (mã người dùng)', N'SCHEMA', N'dbo', N'TABLE', N'phieu_nhap', N'COLUMN', N'nguoi_tao_id';
EXEC sp_addextendedproperty N'MS_Description', N'Ngày giờ tạo', N'SCHEMA', N'dbo', N'TABLE', N'phieu_nhap', N'COLUMN', N'ngay_tao';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Chi tiết phiếu nhập (theo lô)', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_phieu_nhap';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_phieu_nhap', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Mã phiếu nhập', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_phieu_nhap', N'COLUMN', N'phieu_nhap_id';
EXEC sp_addextendedproperty N'MS_Description', N'Mã sản phẩm', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_phieu_nhap', N'COLUMN', N'san_pham_id';
EXEC sp_addextendedproperty N'MS_Description', N'Số lô', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_phieu_nhap', N'COLUMN', N'so_lo';
EXEC sp_addextendedproperty N'MS_Description', N'Ngày sản xuất', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_phieu_nhap', N'COLUMN', N'ngay_san_xuat';
EXEC sp_addextendedproperty N'MS_Description', N'Hạn sử dụng', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_phieu_nhap', N'COLUMN', N'han_su_dung';
EXEC sp_addextendedproperty N'MS_Description', N'Số lượng nhập', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_phieu_nhap', N'COLUMN', N'so_luong';
EXEC sp_addextendedproperty N'MS_Description', N'Đơn giá nhập / giá vốn', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_phieu_nhap', N'COLUMN', N'don_gia_nhap';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Tồn kho theo lô', N'SCHEMA', N'dbo', N'TABLE', N'ton_kho_lo';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'ton_kho_lo', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Mã sản phẩm', N'SCHEMA', N'dbo', N'TABLE', N'ton_kho_lo', N'COLUMN', N'san_pham_id';
EXEC sp_addextendedproperty N'MS_Description', N'Số lô', N'SCHEMA', N'dbo', N'TABLE', N'ton_kho_lo', N'COLUMN', N'so_lo';
EXEC sp_addextendedproperty N'MS_Description', N'Mã dòng phiếu nhập tạo ra lô', N'SCHEMA', N'dbo', N'TABLE', N'ton_kho_lo', N'COLUMN', N'chi_tiet_phieu_nhap_id';
EXEC sp_addextendedproperty N'MS_Description', N'Ngày nhập lô (để tính tuổi hàng)', N'SCHEMA', N'dbo', N'TABLE', N'ton_kho_lo', N'COLUMN', N'ngay_nhap_lo';
EXEC sp_addextendedproperty N'MS_Description', N'Hạn sử dụng', N'SCHEMA', N'dbo', N'TABLE', N'ton_kho_lo', N'COLUMN', N'han_su_dung';
EXEC sp_addextendedproperty N'MS_Description', N'Giá vốn của lô', N'SCHEMA', N'dbo', N'TABLE', N'ton_kho_lo', N'COLUMN', N'don_gia_nhap';
EXEC sp_addextendedproperty N'MS_Description', N'Số lượng tồn hiện tại của lô', N'SCHEMA', N'dbo', N'TABLE', N'ton_kho_lo', N'COLUMN', N'so_luong_ton';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Thẻ kho (lịch sử nhập/xuất)', N'SCHEMA', N'dbo', N'TABLE', N'the_kho';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'the_kho', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Mã sản phẩm', N'SCHEMA', N'dbo', N'TABLE', N'the_kho', N'COLUMN', N'san_pham_id';
EXEC sp_addextendedproperty N'MS_Description', N'Mã lô', N'SCHEMA', N'dbo', N'TABLE', N'the_kho', N'COLUMN', N'lo_id';
EXEC sp_addextendedproperty N'MS_Description', N'Loại giao dịch (RECEIPT nhập, SALE bán, SALE_RETURN trả, ADJUST điều chỉnh)', N'SCHEMA', N'dbo', N'TABLE', N'the_kho', N'COLUMN', N'loai_giao_dich';
EXEC sp_addextendedproperty N'MS_Description', N'Mã chứng từ gốc', N'SCHEMA', N'dbo', N'TABLE', N'the_kho', N'COLUMN', N'chung_tu_id';
EXEC sp_addextendedproperty N'MS_Description', N'Số lượng nhập', N'SCHEMA', N'dbo', N'TABLE', N'the_kho', N'COLUMN', N'so_luong_nhap';
EXEC sp_addextendedproperty N'MS_Description', N'Số lượng xuất', N'SCHEMA', N'dbo', N'TABLE', N'the_kho', N'COLUMN', N'so_luong_xuat';
EXEC sp_addextendedproperty N'MS_Description', N'Tồn của sản phẩm sau giao dịch', N'SCHEMA', N'dbo', N'TABLE', N'the_kho', N'COLUMN', N'ton_sau';
EXEC sp_addextendedproperty N'MS_Description', N'Giá vốn', N'SCHEMA', N'dbo', N'TABLE', N'the_kho', N'COLUMN', N'don_gia_nhap';
EXEC sp_addextendedproperty N'MS_Description', N'Ghi chú', N'SCHEMA', N'dbo', N'TABLE', N'the_kho', N'COLUMN', N'ghi_chu';
EXEC sp_addextendedproperty N'MS_Description', N'Ngày giờ tạo', N'SCHEMA', N'dbo', N'TABLE', N'the_kho', N'COLUMN', N'ngay_tao';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Chương trình khuyến mãi', N'SCHEMA', N'dbo', N'TABLE', N'khuyen_mai';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'khuyen_mai', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Tên chương trình', N'SCHEMA', N'dbo', N'TABLE', N'khuyen_mai', N'COLUMN', N'ten';
EXEC sp_addextendedproperty N'MS_Description', N'Kiểu giảm (PERCENT %, AMOUNT số tiền)', N'SCHEMA', N'dbo', N'TABLE', N'khuyen_mai', N'COLUMN', N'kieu_giam';
EXEC sp_addextendedproperty N'MS_Description', N'Giá trị giảm', N'SCHEMA', N'dbo', N'TABLE', N'khuyen_mai', N'COLUMN', N'gia_tri_giam';
EXEC sp_addextendedproperty N'MS_Description', N'Phạm vi áp dụng (PRODUCT sản phẩm, CATEGORY nhóm, ORDER hoá đơn)', N'SCHEMA', N'dbo', N'TABLE', N'khuyen_mai', N'COLUMN', N'pham_vi';
EXEC sp_addextendedproperty N'MS_Description', N'Giá trị hoá đơn tối thiểu để áp dụng', N'SCHEMA', N'dbo', N'TABLE', N'khuyen_mai', N'COLUMN', N'don_toi_thieu';
EXEC sp_addextendedproperty N'MS_Description', N'Bắt đầu', N'SCHEMA', N'dbo', N'TABLE', N'khuyen_mai', N'COLUMN', N'bat_dau';
EXEC sp_addextendedproperty N'MS_Description', N'Kết thúc', N'SCHEMA', N'dbo', N'TABLE', N'khuyen_mai', N'COLUMN', N'ket_thuc';
EXEC sp_addextendedproperty N'MS_Description', N'Đang hoạt động (1=có, 0=không)', N'SCHEMA', N'dbo', N'TABLE', N'khuyen_mai', N'COLUMN', N'dang_hoat_dong';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Sản phẩm / nhóm được khuyến mãi', N'SCHEMA', N'dbo', N'TABLE', N'khuyen_mai_ap_dung';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'khuyen_mai_ap_dung', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Mã khuyến mãi', N'SCHEMA', N'dbo', N'TABLE', N'khuyen_mai_ap_dung', N'COLUMN', N'khuyen_mai_id';
EXEC sp_addextendedproperty N'MS_Description', N'Sản phẩm được áp dụng', N'SCHEMA', N'dbo', N'TABLE', N'khuyen_mai_ap_dung', N'COLUMN', N'san_pham_id';
EXEC sp_addextendedproperty N'MS_Description', N'Nhóm được áp dụng', N'SCHEMA', N'dbo', N'TABLE', N'khuyen_mai_ap_dung', N'COLUMN', N'danh_muc_id';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Ca làm việc của thu ngân', N'SCHEMA', N'dbo', N'TABLE', N'ca_lam_viec';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'ca_lam_viec', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Thu ngân phụ trách ca', N'SCHEMA', N'dbo', N'TABLE', N'ca_lam_viec', N'COLUMN', N'thu_ngan_id';
EXEC sp_addextendedproperty N'MS_Description', N'Giờ mở ca', N'SCHEMA', N'dbo', N'TABLE', N'ca_lam_viec', N'COLUMN', N'mo_ca_luc';
EXEC sp_addextendedproperty N'MS_Description', N'Giờ đóng ca', N'SCHEMA', N'dbo', N'TABLE', N'ca_lam_viec', N'COLUMN', N'dong_ca_luc';
EXEC sp_addextendedproperty N'MS_Description', N'Tiền đầu ca', N'SCHEMA', N'dbo', N'TABLE', N'ca_lam_viec', N'COLUMN', N'tien_dau_ca';
EXEC sp_addextendedproperty N'MS_Description', N'Tiền cuối ca', N'SCHEMA', N'dbo', N'TABLE', N'ca_lam_viec', N'COLUMN', N'tien_cuoi_ca';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Hoá đơn bán hàng (POS)', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_ban';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_ban', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Số hoá đơn bán (HD...)', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_ban', N'COLUMN', N'ma';
EXEC sp_addextendedproperty N'MS_Description', N'Mã ca làm việc', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_ban', N'COLUMN', N'ca_id';
EXEC sp_addextendedproperty N'MS_Description', N'Thu ngân bán hàng', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_ban', N'COLUMN', N'thu_ngan_id';
EXEC sp_addextendedproperty N'MS_Description', N'Khách hàng (trống = khách lẻ)', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_ban', N'COLUMN', N'khach_hang_id';
EXEC sp_addextendedproperty N'MS_Description', N'Ngày giờ bán', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_ban', N'COLUMN', N'ngay_ban';
EXEC sp_addextendedproperty N'MS_Description', N'Tổng tiền hàng trước giảm giá', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_ban', N'COLUMN', N'tien_hang';
EXEC sp_addextendedproperty N'MS_Description', N'Tổng tiền giảm giá', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_ban', N'COLUMN', N'tien_giam_gia';
EXEC sp_addextendedproperty N'MS_Description', N'Tiền thuế VAT', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_ban', N'COLUMN', N'tien_thue';
EXEC sp_addextendedproperty N'MS_Description', N'Tổng khách phải trả', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_ban', N'COLUMN', N'tong_tien';
EXEC sp_addextendedproperty N'MS_Description', N'Khách đã trả (phần còn lại là ghi nợ)', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_ban', N'COLUMN', N'da_thanh_toan';
EXEC sp_addextendedproperty N'MS_Description', N'Hình thức thanh toán (CASH tiền mặt, CARD thẻ, TRANSFER chuyển khoản, DEBT ghi nợ)', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_ban', N'COLUMN', N'hinh_thuc_thanh_toan';
EXEC sp_addextendedproperty N'MS_Description', N'Trạng thái (COMPLETED hoàn tất, CANCELLED huỷ)', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_ban', N'COLUMN', N'trang_thai';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Chi tiết hoá đơn bán', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_hoa_don_ban';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_hoa_don_ban', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Mã hoá đơn bán', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_hoa_don_ban', N'COLUMN', N'hoa_don_ban_id';
EXEC sp_addextendedproperty N'MS_Description', N'Mã sản phẩm', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_hoa_don_ban', N'COLUMN', N'san_pham_id';
EXEC sp_addextendedproperty N'MS_Description', N'Số lượng bán', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_hoa_don_ban', N'COLUMN', N'so_luong';
EXEC sp_addextendedproperty N'MS_Description', N'Đơn giá bán', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_hoa_don_ban', N'COLUMN', N'don_gia_ban';
EXEC sp_addextendedproperty N'MS_Description', N'Giảm giá của dòng', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_hoa_don_ban', N'COLUMN', N'giam_gia';
EXEC sp_addextendedproperty N'MS_Description', N'Thuế suất của dòng (%)', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_hoa_don_ban', N'COLUMN', N'thue_suat_dong';
EXEC sp_addextendedproperty N'MS_Description', N'Thành tiền của dòng', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_hoa_don_ban', N'COLUMN', N'thanh_tien';
EXEC sp_addextendedproperty N'MS_Description', N'Giá vốn của dòng (tính lợi nhuận gộp)', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_hoa_don_ban', N'COLUMN', N'tien_von';
EXEC sp_addextendedproperty N'MS_Description', N'Khuyến mãi đã áp dụng cho dòng này', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_hoa_don_ban', N'COLUMN', N'khuyen_mai_id';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Dòng bán xuất từ lô nào (FEFO)', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_ban_theo_lo';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_ban_theo_lo', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Mã dòng hoá đơn bán', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_ban_theo_lo', N'COLUMN', N'chi_tiet_ban_id';
EXEC sp_addextendedproperty N'MS_Description', N'Mã lô', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_ban_theo_lo', N'COLUMN', N'lo_id';
EXEC sp_addextendedproperty N'MS_Description', N'Số lượng lấy từ lô này', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_ban_theo_lo', N'COLUMN', N'so_luong';
EXEC sp_addextendedproperty N'MS_Description', N'Giá vốn của lô', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_ban_theo_lo', N'COLUMN', N'don_gia_nhap';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Phiếu trả hàng', N'SCHEMA', N'dbo', N'TABLE', N'phieu_tra_hang';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'phieu_tra_hang', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Số phiếu trả (TH...)', N'SCHEMA', N'dbo', N'TABLE', N'phieu_tra_hang', N'COLUMN', N'ma';
EXEC sp_addextendedproperty N'MS_Description', N'Hoá đơn gốc được trả', N'SCHEMA', N'dbo', N'TABLE', N'phieu_tra_hang', N'COLUMN', N'hoa_don_ban_id';
EXEC sp_addextendedproperty N'MS_Description', N'Ngày giờ trả hàng', N'SCHEMA', N'dbo', N'TABLE', N'phieu_tra_hang', N'COLUMN', N'ngay_tra';
EXEC sp_addextendedproperty N'MS_Description', N'Số tiền hoàn lại cho khách', N'SCHEMA', N'dbo', N'TABLE', N'phieu_tra_hang', N'COLUMN', N'tien_hoan';
EXEC sp_addextendedproperty N'MS_Description', N'Lý do trả hàng', N'SCHEMA', N'dbo', N'TABLE', N'phieu_tra_hang', N'COLUMN', N'ly_do';
EXEC sp_addextendedproperty N'MS_Description', N'Người tạo (mã người dùng)', N'SCHEMA', N'dbo', N'TABLE', N'phieu_tra_hang', N'COLUMN', N'nguoi_tao_id';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Chi tiết phiếu trả hàng', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_tra_hang';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_tra_hang', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Mã phiếu trả', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_tra_hang', N'COLUMN', N'phieu_tra_id';
EXEC sp_addextendedproperty N'MS_Description', N'Mã dòng hoá đơn bán', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_tra_hang', N'COLUMN', N'chi_tiet_ban_id';
EXEC sp_addextendedproperty N'MS_Description', N'Hoàn hàng về lô nào', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_tra_hang', N'COLUMN', N'lo_id';
EXEC sp_addextendedproperty N'MS_Description', N'Số lượng', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_tra_hang', N'COLUMN', N'so_luong';
EXEC sp_addextendedproperty N'MS_Description', N'Số tiền', N'SCHEMA', N'dbo', N'TABLE', N'chi_tiet_tra_hang', N'COLUMN', N'so_tien';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Hoá đơn VAT', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_vat';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_vat', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Số hoá đơn VAT', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_vat', N'COLUMN', N'so_hoa_don';
EXEC sp_addextendedproperty N'MS_Description', N'Mã hoá đơn bán', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_vat', N'COLUMN', N'hoa_don_ban_id';
EXEC sp_addextendedproperty N'MS_Description', N'Ngày xuất hoá đơn', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_vat', N'COLUMN', N'ngay_xuat';
EXEC sp_addextendedproperty N'MS_Description', N'Tên người mua', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_vat', N'COLUMN', N'ten_nguoi_mua';
EXEC sp_addextendedproperty N'MS_Description', N'Mã số thuế người mua', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_vat', N'COLUMN', N'mst_nguoi_mua';
EXEC sp_addextendedproperty N'MS_Description', N'Địa chỉ người mua', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_vat', N'COLUMN', N'dia_chi_nguoi_mua';
EXEC sp_addextendedproperty N'MS_Description', N'Tiền hàng chưa VAT', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_vat', N'COLUMN', N'tien_hang';
EXEC sp_addextendedproperty N'MS_Description', N'Tiền VAT', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_vat', N'COLUMN', N'tien_vat';
EXEC sp_addextendedproperty N'MS_Description', N'Tổng thanh toán (gồm VAT)', N'SCHEMA', N'dbo', N'TABLE', N'hoa_don_vat', N'COLUMN', N'tong_tien';
GO
EXEC sp_addextendedproperty N'MS_Description', N'Phiếu thu / phiếu chi (công nợ)', N'SCHEMA', N'dbo', N'TABLE', N'thanh_toan';
EXEC sp_addextendedproperty N'MS_Description', N'Mã (khoá chính, tự tăng)', N'SCHEMA', N'dbo', N'TABLE', N'thanh_toan', N'COLUMN', N'id';
EXEC sp_addextendedproperty N'MS_Description', N'Số phiếu thu (PT...) / phiếu chi (PC...)', N'SCHEMA', N'dbo', N'TABLE', N'thanh_toan', N'COLUMN', N'ma';
EXEC sp_addextendedproperty N'MS_Description', N'Đối tượng (CUSTOMER khách, SUPPLIER nhà cung cấp)', N'SCHEMA', N'dbo', N'TABLE', N'thanh_toan', N'COLUMN', N'loai_doi_tuong';
EXEC sp_addextendedproperty N'MS_Description', N'Khách hàng (khi là phiếu thu)', N'SCHEMA', N'dbo', N'TABLE', N'thanh_toan', N'COLUMN', N'khach_hang_id';
EXEC sp_addextendedproperty N'MS_Description', N'Nhà cung cấp (khi là phiếu chi)', N'SCHEMA', N'dbo', N'TABLE', N'thanh_toan', N'COLUMN', N'nha_cung_cap_id';
EXEC sp_addextendedproperty N'MS_Description', N'Loại chứng từ gốc (SALE / RECEIPT)', N'SCHEMA', N'dbo', N'TABLE', N'thanh_toan', N'COLUMN', N'loai_chung_tu';
EXEC sp_addextendedproperty N'MS_Description', N'Mã chứng từ gốc', N'SCHEMA', N'dbo', N'TABLE', N'thanh_toan', N'COLUMN', N'chung_tu_id';
EXEC sp_addextendedproperty N'MS_Description', N'Số tiền thu / chi', N'SCHEMA', N'dbo', N'TABLE', N'thanh_toan', N'COLUMN', N'so_tien';
EXEC sp_addextendedproperty N'MS_Description', N'Hình thức (CASH, CARD, TRANSFER)', N'SCHEMA', N'dbo', N'TABLE', N'thanh_toan', N'COLUMN', N'hinh_thuc';
EXEC sp_addextendedproperty N'MS_Description', N'Ngày giờ thanh toán', N'SCHEMA', N'dbo', N'TABLE', N'thanh_toan', N'COLUMN', N'thanh_toan_luc';
EXEC sp_addextendedproperty N'MS_Description', N'Ghi chú', N'SCHEMA', N'dbo', N'TABLE', N'thanh_toan', N'COLUMN', N'ghi_chu';
EXEC sp_addextendedproperty N'MS_Description', N'Người tạo (mã người dùng)', N'SCHEMA', N'dbo', N'TABLE', N'thanh_toan', N'COLUMN', N'nguoi_tao_id';
GO
