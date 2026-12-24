# Từ điển dữ liệu

Tên bảng và cột đều bằng tiếng Việt không dấu. Bên dưới là ý nghĩa từng cột.


## vai_tro - Vai trò (quyền)

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| ma | Mã quyền (ADMIN, CASHIER, WAREHOUSE, ACCOUNTANT) |
| ten | Tên vai trò (Quản trị, Thu ngân, Thủ kho, Kế toán) |

## nguoi_dung - Tài khoản người dùng

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| ten_dang_nhap | Tên đăng nhập |
| mat_khau_ma_hoa | Mật khẩu đã mã hoá (BCrypt) |
| ho_ten | Họ và tên |
| email | Email |
| so_dien_thoai | Số điện thoại |
| vai_tro_id | Mã vai trò |
| dang_hoat_dong | Đang hoạt động (1=có, 0=không) |
| da_xoa | Đã xoá mềm (1=đã xoá, 0=còn dùng) |
| ngay_tao | Ngày giờ tạo |
| ngay_cap_nhat | Ngày giờ cập nhật gần nhất |

## token_lam_moi - Token làm mới đăng nhập (JWT)

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| nguoi_dung_id | Mã người dùng |
| token | Chuỗi token |
| het_han_luc | Thời điểm hết hạn |
| thu_hoi_luc | Thời điểm bị thu hồi |
| ngay_tao | Ngày giờ tạo |

## nhat_ky - Nhật ký thao tác

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| nguoi_dung_id | Mã người dùng |
| hanh_dong | Hành động (CREATE/UPDATE/DELETE/LOGIN) |
| ten_bang | Tên bảng bị tác động |
| ban_ghi_id | Mã bản ghi bị tác động |
| gia_tri_cu | Giá trị cũ |
| gia_tri_moi | Giá trị mới |
| ngay_tao | Ngày giờ tạo |

## danh_muc - Danh mục / nhóm sản phẩm

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| ten | Tên nhóm |
| cha_id | Mã nhóm cha |
| da_xoa | Đã xoá mềm (1=đã xoá, 0=còn dùng) |

## thue - Mức thuế VAT

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| ten | Tên mức thuế |
| thue_suat | Thuế suất (%) |

## san_pham - Sản phẩm

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| ma_sku | Mã sản phẩm nội bộ (SKU) |
| ma_vach | Mã vạch |
| ten | Tên sản phẩm |
| danh_muc_id | Mã nhóm sản phẩm |
| thue_id | Mã mức thuế |
| don_vi_tinh | Đơn vị tính (gói, chai, hộp...) |
| gia_von | Giá vốn |
| gia_ban | Giá bán (đã gồm VAT) |
| ton_toi_thieu | Tồn kho tối thiểu (dưới mức này sẽ cảnh báo) |
| quan_ly_lo | Quản lý theo lô / hạn dùng |
| thuoc_tinh | Thuộc tính mở rộng (JSON: thương hiệu, kích cỡ...) |
| dang_hoat_dong | Đang hoạt động (1=có, 0=không) |
| da_xoa | Đã xoá mềm (1=đã xoá, 0=còn dùng) |
| ngay_tao | Ngày giờ tạo |
| ngay_cap_nhat | Ngày giờ cập nhật gần nhất |

## nha_cung_cap - Nhà cung cấp

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| ma | Mã nhà cung cấp |
| ten | Tên |
| ma_so_thue | Mã số thuế |
| so_dien_thoai | Số điện thoại |
| email | Email |
| dia_chi | Địa chỉ |
| cong_no | Công nợ hiện tại |
| da_xoa | Đã xoá mềm (1=đã xoá, 0=còn dùng) |

## khach_hang - Khách hàng

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| ma | Mã khách hàng |
| ten | Tên |
| so_dien_thoai | Số điện thoại |
| email | Email |
| dia_chi | Địa chỉ |
| ma_so_thue | Mã số thuế (khi xuất hoá đơn công ty) |
| cong_no | Công nợ hiện tại |
| da_xoa | Đã xoá mềm (1=đã xoá, 0=còn dùng) |
| ngay_tao | Ngày giờ tạo |

## don_dat_hang - Đơn đặt hàng nhà cung cấp (PO)

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| ma | Số đơn đặt hàng (PO...) |
| nha_cung_cap_id | Nhà cung cấp được đặt hàng |
| ngay_dat | Ngày đặt hàng |
| trang_thai | Trạng thái (DRAFT nháp, APPROVED đã duyệt, RECEIVED đã nhập, CANCELLED huỷ) |
| tong_tien | Tổng giá trị đơn đặt |
| ghi_chu | Ghi chú |
| nguoi_tao_id | Người tạo (mã người dùng) |
| ngay_tao | Ngày giờ tạo |

## chi_tiet_don_dat_hang - Chi tiết đơn đặt hàng

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| don_dat_hang_id | Mã đơn đặt hàng |
| san_pham_id | Mã sản phẩm |
| so_luong | Số lượng đặt |
| don_gia_nhap | Đơn giá nhập / giá vốn |

## phieu_nhap - Phiếu nhập kho

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| ma | Số phiếu nhập (PN...) |
| don_dat_hang_id | Mã đơn đặt hàng |
| nha_cung_cap_id | Nhà cung cấp giao hàng |
| ngay_nhap | Ngày nhập kho |
| tong_tien | Tổng giá trị phiếu nhập |
| da_thanh_toan | Đã trả nhà cung cấp (phần còn lại là công nợ) |
| ghi_chu | Ghi chú |
| nguoi_tao_id | Người tạo (mã người dùng) |
| ngay_tao | Ngày giờ tạo |

## chi_tiet_phieu_nhap - Chi tiết phiếu nhập (theo lô)

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| phieu_nhap_id | Mã phiếu nhập |
| san_pham_id | Mã sản phẩm |
| so_lo | Số lô |
| ngay_san_xuat | Ngày sản xuất |
| han_su_dung | Hạn sử dụng |
| so_luong | Số lượng nhập |
| don_gia_nhap | Đơn giá nhập / giá vốn |

## ton_kho_lo - Tồn kho theo lô

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| san_pham_id | Mã sản phẩm |
| so_lo | Số lô |
| chi_tiet_phieu_nhap_id | Mã dòng phiếu nhập tạo ra lô |
| ngay_nhap_lo | Ngày nhập lô (để tính tuổi hàng) |
| han_su_dung | Hạn sử dụng |
| don_gia_nhap | Giá vốn của lô |
| so_luong_ton | Số lượng tồn hiện tại của lô |

## the_kho - Thẻ kho (lịch sử nhập/xuất)

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| san_pham_id | Mã sản phẩm |
| lo_id | Mã lô |
| loai_giao_dich | Loại giao dịch (RECEIPT nhập, SALE bán, SALE_RETURN trả, ADJUST điều chỉnh) |
| chung_tu_id | Mã chứng từ gốc |
| so_luong_nhap | Số lượng nhập |
| so_luong_xuat | Số lượng xuất |
| ton_sau | Tồn của sản phẩm sau giao dịch |
| don_gia_nhap | Giá vốn |
| ghi_chu | Ghi chú |
| ngay_tao | Ngày giờ tạo |

## khuyen_mai - Chương trình khuyến mãi

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| ten | Tên chương trình |
| kieu_giam | Kiểu giảm (PERCENT %, AMOUNT số tiền) |
| gia_tri_giam | Giá trị giảm |
| pham_vi | Phạm vi áp dụng (PRODUCT sản phẩm, CATEGORY nhóm, ORDER hoá đơn) |
| don_toi_thieu | Giá trị hoá đơn tối thiểu để áp dụng |
| bat_dau | Bắt đầu |
| ket_thuc | Kết thúc |
| dang_hoat_dong | Đang hoạt động (1=có, 0=không) |

## khuyen_mai_ap_dung - Sản phẩm / nhóm được khuyến mãi

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| khuyen_mai_id | Mã khuyến mãi |
| san_pham_id | Sản phẩm được áp dụng |
| danh_muc_id | Nhóm được áp dụng |

## ca_lam_viec - Ca làm việc của thu ngân

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| thu_ngan_id | Thu ngân phụ trách ca |
| mo_ca_luc | Giờ mở ca |
| dong_ca_luc | Giờ đóng ca |
| tien_dau_ca | Tiền đầu ca |
| tien_cuoi_ca | Tiền cuối ca |

## hoa_don_ban - Hoá đơn bán hàng (POS)

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| ma | Số hoá đơn bán (HD...) |
| ca_id | Mã ca làm việc |
| thu_ngan_id | Thu ngân bán hàng |
| khach_hang_id | Khách hàng (trống = khách lẻ) |
| ngay_ban | Ngày giờ bán |
| tien_hang | Tổng tiền hàng trước giảm giá |
| tien_giam_gia | Tổng tiền giảm giá |
| tien_thue | Tiền thuế VAT |
| tong_tien | Tổng khách phải trả |
| da_thanh_toan | Khách đã trả (phần còn lại là ghi nợ) |
| hinh_thuc_thanh_toan | Hình thức thanh toán (CASH tiền mặt, CARD thẻ, TRANSFER chuyển khoản, DEBT ghi nợ) |
| trang_thai | Trạng thái (COMPLETED hoàn tất, CANCELLED huỷ) |

## chi_tiet_hoa_don_ban - Chi tiết hoá đơn bán

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| hoa_don_ban_id | Mã hoá đơn bán |
| san_pham_id | Mã sản phẩm |
| so_luong | Số lượng bán |
| don_gia_ban | Đơn giá bán |
| giam_gia | Giảm giá của dòng |
| thue_suat_dong | Thuế suất của dòng (%) |
| thanh_tien | Thành tiền của dòng |
| tien_von | Giá vốn của dòng (tính lợi nhuận gộp) |
| khuyen_mai_id | Khuyến mãi đã áp dụng cho dòng này |

## chi_tiet_ban_theo_lo - Dòng bán xuất từ lô nào (FEFO)

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| chi_tiet_ban_id | Mã dòng hoá đơn bán |
| lo_id | Mã lô |
| so_luong | Số lượng lấy từ lô này |
| don_gia_nhap | Giá vốn của lô |

## phieu_tra_hang - Phiếu trả hàng

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| ma | Số phiếu trả (TH...) |
| hoa_don_ban_id | Hoá đơn gốc được trả |
| ngay_tra | Ngày giờ trả hàng |
| tien_hoan | Số tiền hoàn lại cho khách |
| ly_do | Lý do trả hàng |
| nguoi_tao_id | Người tạo (mã người dùng) |

## chi_tiet_tra_hang - Chi tiết phiếu trả hàng

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| phieu_tra_id | Mã phiếu trả |
| chi_tiet_ban_id | Mã dòng hoá đơn bán |
| lo_id | Hoàn hàng về lô nào |
| so_luong | Số lượng |
| so_tien | Số tiền |

## hoa_don_vat - Hoá đơn VAT

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| so_hoa_don | Số hoá đơn VAT |
| hoa_don_ban_id | Mã hoá đơn bán |
| ngay_xuat | Ngày xuất hoá đơn |
| ten_nguoi_mua | Tên người mua |
| mst_nguoi_mua | Mã số thuế người mua |
| dia_chi_nguoi_mua | Địa chỉ người mua |
| tien_hang | Tiền hàng chưa VAT |
| tien_vat | Tiền VAT |
| tong_tien | Tổng thanh toán (gồm VAT) |

## thanh_toan - Phiếu thu / phiếu chi (công nợ)

| Cột | Ý nghĩa |
|---|---|
| id | Mã (khoá chính, tự tăng) |
| ma | Số phiếu thu (PT...) / phiếu chi (PC...) |
| loai_doi_tuong | Đối tượng (CUSTOMER khách, SUPPLIER nhà cung cấp) |
| khach_hang_id | Khách hàng (khi là phiếu thu) |
| nha_cung_cap_id | Nhà cung cấp (khi là phiếu chi) |
| loai_chung_tu | Loại chứng từ gốc (SALE / RECEIPT) |
| chung_tu_id | Mã chứng từ gốc |
| so_tien | Số tiền thu / chi |
| hinh_thuc | Hình thức (CASH, CARD, TRANSFER) |
| thanh_toan_luc | Ngày giờ thanh toán |
| ghi_chu | Ghi chú |
| nguoi_tao_id | Người tạo (mã người dùng) |

## Đối chiếu tên bảng tiếng Anh (đề bài) và tên trong CSDL

| Tên trong đề bài | Tên trong CSDL |
|---|---|
| roles | vai_tro |
| users | nguoi_dung |
| refresh_tokens | token_lam_moi |
| audit_logs | nhat_ky |
| categories | danh_muc |
| taxes | thue |
| products | san_pham |
| suppliers | nha_cung_cap |
| customers | khach_hang |
| purchase_orders | don_dat_hang |
| purchase_order_items | chi_tiet_don_dat_hang |
| goods_receipts | phieu_nhap |
| goods_receipt_items | chi_tiet_phieu_nhap |
| stock_lots | ton_kho_lo |
| stock_cards | the_kho |
| promotions | khuyen_mai |
| promotion_targets | khuyen_mai_ap_dung |
| shifts | ca_lam_viec |
| sales | hoa_don_ban |
| sales_items | chi_tiet_hoa_don_ban |
| sales_item_lots | chi_tiet_ban_theo_lo |
| sales_returns | phieu_tra_hang |
| sales_return_items | chi_tiet_tra_hang |
| invoices | hoa_don_vat |
| payments | thanh_toan |

## Bổ sung theo yêu cầu mới (file 05_bo_sung_yeu_cau_moi.sql)

| Bảng / đối tượng | Ý nghĩa | Yêu cầu của giảng viên |
|---|---|---|
| nguoi_dung.bat_2fa, khoa_bi_mat_2fa | Bật xác thực 2 bước (tuỳ chọn) | Xác thực 2 bước |
| dat_lai_mat_khau | Token đặt lại mật khẩu qua email, có hạn, dùng một lần | Đặt lại mật khẩu |
| thong_bao | Thông báo trong ứng dụng (tồn thấp, sắp hết hạn) | Thông báo in-app |
| hang_doi_tac_vu | Hàng đợi job: GUI_EMAIL, XUAT_BAO_CAO; trạng thái CHO, DANG_CHAY, XONG, LOI; thử lại tối đa 3 lần | Hàng đợi tác vụ |
| lich_su_phien_ban | Lưu giá cũ/mới dạng JSON mỗi khi đổi giá bán, giá vốn (trigger trg_san_pham_phien_ban) | Versioning cơ bản |
| sp_ThongBao_QuetCanhBao | Quét tồn thấp/sắp hết hạn, tạo thông báo, xếp job gửi email | Thông báo email |
| sp_HangDoi_LayViec, sp_HangDoi_HoanTat | Worker lấy job và báo kết quả | Hàng đợi tác vụ |

Đã có từ trước: audit log (`nhat_ky`), xoá mềm (`da_xoa`), seed dữ liệu, RBAC (4 vai trò).
