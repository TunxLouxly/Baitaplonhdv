/* Dữ liệu mẫu cho web tĩnh (cùng cấu trúc với CSDL QuanLyBanLeKho). Sau này thay bằng gọi API. */
const HOM_NAY = new Date();
const cong = (n) => { const d = new Date(HOM_NAY); d.setDate(d.getDate() + n); return d.toISOString().slice(0, 10); };
const NGUOI_DUNG = [
  { ten_dang_nhap: 'admin', ho_ten: 'Nguyễn Quản Trị', vai_tro: 'QUAN_TRI' },
  { ten_dang_nhap: 'thungan1', ho_ten: 'Trần Thị Lan', vai_tro: 'THU_NGAN' },
  { ten_dang_nhap: 'thukho1', ho_ten: 'Đỗ Minh Khoa', vai_tro: 'THU_KHO' },
  { ten_dang_nhap: 'ketoan1', ho_ten: 'Vũ Thanh Mai', vai_tro: 'KE_TOAN' }];
const VAI_TRO = { QUAN_TRI: 'Quản trị viên', THU_NGAN: 'Thu ngân', THU_KHO: 'Thủ kho', KE_TOAN: 'Kế toán' };
const THUE = [{ id: 1, ten: 'Không chịu thuế', thue_suat: 0 }, { id: 2, ten: 'VAT 5%', thue_suat: 5 }, { id: 3, ten: 'VAT 8%', thue_suat: 8 }, { id: 4, ten: 'VAT 10%', thue_suat: 10 }];
const DANH_MUC = [
  { id: 1, ten: 'Thực phẩm khô', cha: '' }, { id: 2, ten: 'Mì & bún phở', cha: 'Thực phẩm khô' }, { id: 3, ten: 'Gia vị', cha: 'Thực phẩm khô' },
  { id: 4, ten: 'Đồ uống', cha: '' }, { id: 5, ten: 'Nước ngọt', cha: 'Đồ uống' }, { id: 6, ten: 'Sữa', cha: 'Đồ uống' },
  { id: 7, ten: 'Bánh kẹo', cha: '' }, { id: 8, ten: 'Hoá mỹ phẩm', cha: '' }];
const NHA_CUNG_CAP = [
  { id: 1, ma: 'NCC001', ten: 'Công ty TNHH Hoà Phát 1', ma_so_thue: '0123456781', so_dien_thoai: '0243111222', cong_no: 4500000 },
  { id: 2, ma: 'NCC002', ten: 'Công ty TNHH An Khang 2', ma_so_thue: '0123456782', so_dien_thoai: '0243333444', cong_no: 0 },
  { id: 3, ma: 'NCC003', ten: 'Công ty TNHH Minh Long 3', ma_so_thue: '0123456783', so_dien_thoai: '0243555666', cong_no: 12800000 },
  { id: 4, ma: 'NCC004', ten: 'Công ty TNHH Bình Minh 4', ma_so_thue: '0123456784', so_dien_thoai: '0243777888', cong_no: 0 },
  { id: 5, ma: 'NCC005', ten: 'Công ty TNHH Sao Mai 5', ma_so_thue: '0123456785', so_dien_thoai: '0243999000', cong_no: 2300000 }];
const KHACH_HANG = [
  { id: 1, ma: 'KH0001', ten: 'Nguyễn Văn An', so_dien_thoai: '0912345678', dia_chi: 'Số 12 Lê Lợi, Hưng Yên', cong_no: 0 },
  { id: 2, ma: 'KH0002', ten: 'Trần Thị Bình', so_dien_thoai: '0987654321', dia_chi: 'Số 5 Trần Phú, Hưng Yên', cong_no: 350000 },
  { id: 3, ma: 'KH0003', ten: 'Lê Minh Cường', so_dien_thoai: '0903111222', dia_chi: 'Số 88 Nguyễn Huệ, Hưng Yên', cong_no: 0 },
  { id: 4, ma: 'KH0004', ten: 'Phạm Thu Dung', so_dien_thoai: '0977333444', dia_chi: 'Số 9 Kim Mã, Hà Nội', cong_no: 120000 },
  { id: 5, ma: 'KH0005', ten: 'Công ty Sao Mai', so_dien_thoai: '0243888999', dia_chi: 'KCN Phố Nối, Hưng Yên', ma_so_thue: '0109988776', cong_no: 1850000 }];
/* lo: số lô, ngày nhập, hạn sử dụng, số lượng tồn */
const SAN_PHAM = [
  ['SKU00001', '8930000000011', 'Mì Hảo Hảo tôm chua cay 75g', 'Mì & bún phở', 'gói', 3200, 4000, 8, 100, [['L2611-01', cong(-30), cong(150), 120], ['L2612-02', cong(-8), cong(200), 80]]],
  ['SKU00002', '8930000000028', 'Mì Omachi sườn hầm 80g', 'Mì & bún phở', 'gói', 5500, 7000, 8, 50, [['L2611-03', cong(-30), cong(120), 22]]],
  ['SKU00003', '8930000000035', 'Nước mắm Nam Ngư 500ml', 'Gia vị', 'chai', 28000, 36000, 8, 20, [['L2610-04', cong(-60), cong(300), 35]]],
  ['SKU00004', '8930000000042', 'Dầu ăn Simply 1L', 'Gia vị', 'chai', 48000, 59000, 8, 20, [['L2610-05', cong(-60), cong(250), 14]]],
  ['SKU00005', '8930000000059', 'Coca Cola lon 330ml', 'Nước ngọt', 'lon', 6500, 9000, 10, 60, [['L2611-06', cong(-25), cong(12), 90], ['L2612-07', cong(-5), cong(160), 140]]],
  ['SKU00006', '8930000000066', 'Pepsi chai 1.5L', 'Nước ngọt', 'chai', 12000, 16000, 10, 30, [['L2612-08', cong(-7), cong(140), 48]]],
  ['SKU00007', '8930000000073', 'Sữa tươi TH True Milk 1L', 'Sữa', 'hộp', 28000, 35000, 5, 24, [['L2612-09', cong(-4), cong(6), 18], ['L2612-10', cong(-1), cong(30), 40]]],
  ['SKU00008', '8930000000080', 'Sữa chua Vinamilk lốc 4 hộp', 'Sữa', 'lốc', 18000, 24000, 5, 20, [['L2612-11', cong(-3), cong(20), 12]]],
  ['SKU00009', '8930000000097', 'Bánh quy bơ Kinh Đô 200g', 'Bánh kẹo', 'hộp', 22000, 29000, 8, 15, [['L2611-12', cong(-40), cong(90), 60]]],
  ['SKU00010', '8930000000103', 'Snack khoai tây Oishi 50g', 'Bánh kẹo', 'gói', 5500, 8000, 8, 40, [['L2611-13', cong(-35), cong(-3), 25], ['L2612-14', cong(-6), cong(100), 70]]],
  ['SKU00011', '8930000000110', 'Dầu gội Clear bạc hà 340g', 'Hoá mỹ phẩm', 'chai', 98000, 125000, 10, 10, [['L2610-15', cong(-70), cong(700), 9]]],
  ['SKU00012', '8930000000127', 'Nước rửa chén Sunlight 750g', 'Hoá mỹ phẩm', 'chai', 31000, 40000, 10, 20, [['L2611-16', cong(-30), cong(600), 33]]],
  ['SKU00013', '8930000000134', 'Kem đánh răng P/S 180g', 'Hoá mỹ phẩm', 'tuýp', 24000, 32000, 10, 20, [['L2611-17', cong(-28), cong(500), 45]]],
  ['SKU00014', '8930000000141', 'Hạt nêm Knorr 900g', 'Gia vị', 'gói', 52000, 66000, 8, 15, [['L2611-18', cong(-45), cong(260), 26]]]
].map((a, i) => ({ id: i + 1, ma_sku: a[0], ma_vach: a[1], ten: a[2], nhom: a[3], don_vi_tinh: a[4], gia_von: a[5], gia_ban: a[6], thue_suat: a[7], ton_toi_thieu: a[8],
  lo: a[9].map(l => ({ so_lo: l[0], ngay_nhap: l[1], han_su_dung: l[2], so_luong_ton: l[3] })) }));
const tonSP = (sp) => sp.lo.reduce((t, l) => t + l.so_luong_ton, 0);
const KHUYEN_MAI = [
  { id: 1, ten: 'Giảm 10% đồ uống', kieu_giam: 'PHAN_TRAM', gia_tri_giam: 10, pham_vi: 'NHOM', ap_dung: ['Nước ngọt', 'Sữa'], don_toi_thieu: 0, bat_dau: cong(-20), ket_thuc: cong(10), dang_hoat_dong: true },
  { id: 2, ten: 'Giảm 1.000đ mì Hảo Hảo', kieu_giam: 'SO_TIEN', gia_tri_giam: 1000, pham_vi: 'SAN_PHAM', ap_dung: ['SKU00001'], don_toi_thieu: 0, bat_dau: cong(-60), ket_thuc: cong(30), dang_hoat_dong: true },
  { id: 3, ten: 'Giảm 15% bánh kẹo cuối năm', kieu_giam: 'PHAN_TRAM', gia_tri_giam: 15, pham_vi: 'NHOM', ap_dung: ['Bánh kẹo'], don_toi_thieu: 0, bat_dau: cong(-5), ket_thuc: cong(20), dang_hoat_dong: true },
  { id: 4, ten: 'Giảm 20.000đ cho đơn từ 500.000đ', kieu_giam: 'SO_TIEN', gia_tri_giam: 20000, pham_vi: 'HOA_DON', ap_dung: [], don_toi_thieu: 500000, bat_dau: cong(-90), ket_thuc: cong(40), dang_hoat_dong: true },
  { id: 5, ten: 'Giảm 8% hoá mỹ phẩm (đã hết hạn)', kieu_giam: 'PHAN_TRAM', gia_tri_giam: 8, pham_vi: 'NHOM', ap_dung: ['Hoá mỹ phẩm'], don_toi_thieu: 0, bat_dau: cong(-60), ket_thuc: cong(-10), dang_hoat_dong: false }];
const DON_DAT_HANG = [
  { ma: 'DH000001', ncc: 'Công ty TNHH Hoà Phát 1', ngay: cong(-30), tong_tien: 18500000, trang_thai: 'DA_NHAP' },
  { ma: 'DH000002', ncc: 'Công ty TNHH Minh Long 3', ngay: cong(-20), tong_tien: 12800000, trang_thai: 'DA_NHAP' },
  { ma: 'DH000003', ncc: 'Công ty TNHH Sao Mai 5', ngay: cong(-6), tong_tien: 6400000, trang_thai: 'DA_DUYET' },
  { ma: 'DH000004', ncc: 'Công ty TNHH An Khang 2', ngay: cong(-2), tong_tien: 9100000, trang_thai: 'NHAP' },
  { ma: 'DH000005', ncc: 'Công ty TNHH Bình Minh 4', ngay: cong(-12), tong_tien: 3200000, trang_thai: 'DA_HUY' }];
const PHIEU_NHAP = [
  { ma: 'PN000001', ncc: 'Công ty TNHH Hoà Phát 1', ngay: cong(-29), tong_tien: 18500000, da_thanh_toan: 14000000 },
  { ma: 'PN000002', ncc: 'Công ty TNHH Minh Long 3', ngay: cong(-19), tong_tien: 12800000, da_thanh_toan: 0 },
  { ma: 'PN000003', ncc: 'Công ty TNHH An Khang 2', ngay: cong(-8), tong_tien: 5200000, da_thanh_toan: 5200000 }];
/* Hoá đơn bán 7 ngày gần nhất, sinh cố định bằng bộ sinh số giả ngẫu nhiên */
let _h = 7; const rnd = () => (_h = (_h * 9301 + 49297) % 233280) / 233280;
const HOA_DON = [];
for (let d = -6; d <= 0; d++) {
  const soHD = 5 + Math.floor(rnd() * 5);
  for (let i = 0; i < soHD; i++) {
    const gio = 7 + Math.floor(rnd() * 14), ca = gio < 14 ? 'Ca sáng' : 'Ca chiều';
    const dong = [], n = 1 + Math.floor(rnd() * 4);
    for (let k = 0; k < n; k++) {
      const sp = SAN_PHAM[Math.floor(rnd() * SAN_PHAM.length)], sl = 1 + Math.floor(rnd() * 4);
      dong.push({ sp: sp.ten, ma_sku: sp.ma_sku, so_luong: sl, don_gia: sp.gia_ban, thanh_tien: sl * sp.gia_ban, tien_von: sl * sp.gia_von, thue_suat: sp.thue_suat });
    }
    const tong = dong.reduce((t, x) => t + x.thanh_tien, 0), von = dong.reduce((t, x) => t + x.tien_von, 0);
    const vat = dong.reduce((t, x) => t + x.thanh_tien * x.thue_suat / (100 + x.thue_suat), 0);
    HOA_DON.push({ ma: 'HD' + String(HOA_DON.length + 1).padStart(6, '0'), ngay: cong(d), gio: gio + ':' + String(Math.floor(rnd() * 60)).padStart(2, '0'), ca,
      thu_ngan: ca === 'Ca sáng' ? 'Trần Thị Lan' : 'Lê Văn Hùng', tong_tien: tong, tien_von: von, tien_vat: vat, dong });
  }
}
const SAN_PHAM_DONG = (ma) => SAN_PHAM.find(s => s.ma_sku === ma);
const tonBan = (sp) => sp.lo.filter(l => l.han_su_dung > cong(0)).reduce((t, l) => t + l.so_luong_ton, 0); // lô hết hạn không được bán
