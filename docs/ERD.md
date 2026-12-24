# ERD & từ điển dữ liệu - POS + Inventory

```mermaid
erDiagram
  vai_tro ||--o{ nguoi_dung : "có"
  nguoi_dung ||--o{ hoa_don_ban : "thu ngân"
  nguoi_dung ||--o{ don_dat_hang : "tạo"
  nguoi_dung ||--o{ ca_lam_viec : "mở ca"
  danh_muc ||--o{ danh_muc : "cha-con"
  danh_muc ||--o{ san_pham : "thuộc"
  thue ||--o{ san_pham : "VAT"
  nha_cung_cap ||--o{ don_dat_hang : "đặt"
  nha_cung_cap ||--o{ phieu_nhap : "giao"
  don_dat_hang ||--o{ chi_tiet_don_dat_hang : ""
  don_dat_hang ||--o{ phieu_nhap : "nhập theo"
  phieu_nhap ||--o{ chi_tiet_phieu_nhap : ""
  chi_tiet_phieu_nhap ||--o| ton_kho_lo : "tạo lô"
  san_pham ||--o{ ton_kho_lo : "có nhiều lô"
  ton_kho_lo ||--o{ the_kho : "biến động"
  khach_hang ||--o{ hoa_don_ban : "mua"
  ca_lam_viec ||--o{ hoa_don_ban : "trong ca"
  hoa_don_ban ||--o{ chi_tiet_hoa_don_ban : ""
  chi_tiet_hoa_don_ban ||--o{ chi_tiet_ban_theo_lo : "xuất từ lô (FEFO)"
  ton_kho_lo ||--o{ chi_tiet_ban_theo_lo : ""
  hoa_don_ban ||--o| hoa_don_vat : "xuất VAT"
  hoa_don_ban ||--o{ phieu_tra_hang : ""
  phieu_tra_hang ||--o{ chi_tiet_tra_hang : ""
  khuyen_mai ||--o{ khuyen_mai_ap_dung : "áp dụng cho"
  khuyen_mai ||--o{ chi_tiet_hoa_don_ban : ""
  khach_hang ||--o{ thanh_toan : "thu nợ"
  nha_cung_cap ||--o{ thanh_toan : "chi trả"
```

## 6 chức năng bắt buộc -> bảng
| Chức năng đề bài | Bảng / đối tượng |
|---|---|
| 1. Danh mục (SP, nhóm, NCC, KH, thuế, KM) | san_pham, danh_muc, nha_cung_cap, khach_hang, thue, khuyen_mai |
| 2. Mua hàng/nhập kho, bán hàng/xuất kho, trả hàng | don_dat_hang(+items), phieu_nhap(+items), hoa_don_ban(+items), phieu_tra_hang(+items); sp_PhieuNhap_Tao, sp_BanHang_ThanhToan, sp_TraHang_Tao |
| 3. Tồn kho theo lô, cảnh báo tồn tối thiểu | ton_kho_lo, the_kho, vw_canh_bao_ton |
| 4. Hoá đơn VAT, phiếu nhập/xuất, công nợ | hoa_don_vat, phieu_nhap, hoa_don_ban, thanh_toan, nha_cung_cap.cong_no, khach_hang.cong_no; sp_ThanhToan_Tao |
| 5. Khuyến mãi %/giá trị, nhóm SP, thời gian | khuyen_mai, khuyen_mai_ap_dung (tính tự động trong sp_BanHang_ThanhToan) |
| 6. Báo cáo | vw_doanh_thu_ngay, vw_tuoi_hang; sp_Report_*; sp_Dashboard_Kpi |

## Quy ước nghiệp vụ quan trọng
- **Giá bán đã gồm VAT**: VAT dòng = `thanh_tien * thue_suat / (100 + thue_suat)`.
- **FEFO**: xuất lô hết hạn sớm nhất trước, hết hạn bằng nhau thì lô nhập trước. Lô hết hạn không được bán.
- **Mỗi biến động kho** ghi 1 dòng `the_kho` (RECEIPT, SALE, SALE_RETURN, ADJUST) kèm tồn sau giao dịch.
- **Công nợ**: `nha_cung_cap.cong_no` = tổng (phiếu nhập - đã trả); `khach_hang.cong_no` = tổng (hoá đơn - đã thu). Trả nợ qua `thanh_toan`.
- **Xoá mềm** (`da_xoa`) cho nguoi_dung, danh_muc, san_pham, nha_cung_cap, khach_hang; SKU/ma_vach/SĐT duy nhất chỉ xét bản ghi chưa xoá.
- **Lợi nhuận gộp** = doanh thu chưa VAT - `chi_tiet_hoa_don_ban.tien_von` (giá vốn theo đúng lô đã xuất).
- **Tồn không âm**: CHECK `so_luong_ton >= 0` trên `ton_kho_lo`.

## Từ điển bảng
| Bảng | Mô tả | Khoá/ràng buộc chính |
|---|---|---|
| vai_tro, nguoi_dung, token_lam_moi | Tài khoản, 4 vai trò, token làm mới JWT | ten_dang_nhap UNIQUE |
| nhat_ky | Nhật ký thao tác | - |
| danh_muc | Nhóm SP 2 cấp (cha_id) | FK tự tham chiếu |
| thue | Mức VAT 0/5/8/10% | thue_suat 0..100 |
| san_pham | SKU, ma_vach, thuộc tính JSON, giá vốn, giá bán, tồn tối thiểu | UNIQUE lọc ma_sku/ma_vach; ISJSON |
| nha_cung_cap, khach_hang | Đối tác + công nợ | ma UNIQUE |
| don_dat_hang / _items | Đơn đặt hàng NCC (DRAFT, APPROVED, RECEIVED, CANCELLED) | CHECK trang_thai |
| phieu_nhap / _items | Phiếu nhập kho, mỗi dòng 1 lô (so_lo, NSX, HSD) | - |
| ton_kho_lo | Tồn theo lô | UNIQUE(san_pham_id, so_lo); index FEFO |
| the_kho | Thẻ kho | CHECK loai_giao_dich |
| khuyen_mai, khuyen_mai_ap_dung | KM %/số tiền theo SP, nhóm, hoá đơn, thời gian | CHECK end > start |
| ca_lam_viec | Ca làm việc của thu ngân | - |
| hoa_don_ban / chi_tiet_hoa_don_ban / chi_tiet_ban_theo_lo | Hoá đơn bán, dòng hàng, lô đã xuất | CHECK hinh_thuc_thanh_toan |
| phieu_tra_hang / _items | Trả hàng, hoàn về đúng lô | - |
| hoa_don_vat | Hoá đơn VAT đơn giản, 1-1 với hoa_don_ban | hoa_don_ban_id UNIQUE |
| thanh_toan | Phiếu thu (khách) / phiếu chi (NCC) | CHECK loai_doi_tuong |
