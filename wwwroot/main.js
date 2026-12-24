/* main.js - khung giao diện dùng chung: menu theo vai trò, bảng dữ liệu (tìm/lọc/sắp xếp/phân trang), hộp thoại, xuất CSV */
const TRANG = [
  ['tong-quan.html', 'Tổng quan', ['QUAN_TRI', 'THU_NGAN', 'THU_KHO', 'KE_TOAN']],
  ['ban-hang.html', 'Bán hàng (POS)', ['QUAN_TRI', 'THU_NGAN']],
  ['tra-hang.html', 'Trả hàng', ['QUAN_TRI', 'THU_NGAN']],
  ['san-pham.html', 'Sản phẩm', ['QUAN_TRI', 'THU_NGAN', 'THU_KHO']],
  ['danh-muc.html', 'Danh mục (nhóm, NCC, khách, thuế)', ['QUAN_TRI', 'THU_KHO', 'KE_TOAN']],
  ['nhap-kho.html', 'Mua hàng & nhập kho', ['QUAN_TRI', 'THU_KHO']],
  ['ton-kho.html', 'Tồn kho theo lô', ['QUAN_TRI', 'THU_KHO']],
  ['khuyen-mai.html', 'Khuyến mãi', ['QUAN_TRI', 'KE_TOAN']],
  ['cong-no.html', 'Công nợ & hoá đơn VAT', ['QUAN_TRI', 'KE_TOAN']],
  ['bao-cao.html', 'Báo cáo', ['QUAN_TRI', 'KE_TOAN']]];
const tien = (n) => Math.round(n).toLocaleString('vi-VN') + ' đ';
const so = (n) => Math.round(Number(n)).toLocaleString('vi-VN');
const ngayVN = (s) => s ? s.split('-').reverse().join('/') : '';
const tuoiNgay = (s) => Math.floor((new Date() - new Date(s)) / 86400000);
const conHan = (s) => Math.ceil((new Date(s) - new Date()) / 86400000);
const nhan = (txt, loai) => `<span class="nhan ${loai}">${txt}</span>`;
const TRANG_THAI = { NHAP: nhan('Nháp', 'xam'), DA_DUYET: nhan('Đã duyệt', 'xm'), DA_NHAP: nhan('Đã nhập kho', 'xa'), DA_HUY: nhan('Đã huỷ', 'de') };

function nguoiDung() { try { return JSON.parse(sessionStorage.getItem('nd')); } catch { return null; } }
function dangXuat() { sessionStorage.removeItem('nd'); location.href = 'index.html'; }

/* Dựng khung trang. Trả về phần tử nội dung. */
function khung(trangHienTai, tieuDe) {
  const nd = nguoiDung();
  if (!nd) { location.href = 'index.html'; return null; }
  const quyen = TRANG.find(t => t[0] === trangHienTai);
  document.title = tieuDe + ' - Quản lý bán lẻ & kho';
  document.body.innerHTML = `<div class="khung"><nav class="menu"><h1>Bán lẻ & Kho<small>POS + Inventory</small></h1>
    ${TRANG.filter(t => t[2].includes(nd.vai_tro)).map(t => `<a href="${t[0]}" class="${t[0] === trangHienTai ? 'on' : ''}">${t[1]}</a>`).join('')}</nav>
    <div class="chinh"><div class="thanh"><h2>${tieuDe}</h2><div>${nd.ho_ten} <span class="nhan xm">${VAI_TRO[nd.vai_tro]}</span>
    <button class="btn phu nho" onclick="dangXuat()">Đăng xuất</button></div></div><div class="nd" id="nd"></div></div></div>`;
  if (quyen && !quyen[2].includes(nd.vai_tro)) { document.getElementById('nd').innerHTML = '<div class="the">Vai trò của bạn không có quyền xem trang này (403).</div>'; return null; }
  return document.getElementById('nd');
}

/* Hộp thoại */
function hop(html) { const l = document.createElement('div'); l.className = 'lop'; l.innerHTML = `<div class="hop">${html}</div>`;
  l.addEventListener('mousedown', e => { if (e.target === l) l.remove(); }); document.body.appendChild(l); return l; }
const dongHop = (el) => el.closest('.lop').remove();

/* Xuất CSV (mở được bằng Excel, có BOM để hiển thị tiếng Việt) */
function xuatCSV(ten, cot, dong) {
  const q = v => '"' + String(v ?? '').replace(/"/g, '""') + '"';
  const t = [cot.map(c => q(c.t)).join(',')].concat(dong.map(r => cot.map(c => q(c.csv ? c.csv(r) : r[c.k])).join(','))).join('\r\n');
  const a = document.createElement('a'); a.href = URL.createObjectURL(new Blob(['\ufeff' + t], { type: 'text/csv' })); a.download = ten + '.csv'; a.click();
}

/* Bảng dữ liệu: tìm kiếm, lọc, sắp xếp, phân trang.
   cot: [{k, t, f(r)->html, s:true(số), sx:true(cho sắp xếp), csv}], dong: mảng, opt: {tim:[key...], loc:{k,nhan,giaTri:[...]}, trang:5, hanhDong(r)->html, ten:'file'} */
function bangDuLieu(el, cot, dong, opt = {}) {
  const st = { q: '', loc: '', sx: null, giam: false, tr: 1 }, n = opt.trang || 8;
  el.innerHTML = `<div class="hang"><input class="co" placeholder="Tìm kiếm..." data-q>${opt.loc ? `<select data-l><option value="">${opt.loc.nhan}: tất cả</option>${opt.loc.giaTri.map(v => `<option>${v}</option>`).join('')}</select>` : ''}
    ${opt.nut || ''}<button class="btn phu" data-csv>Xuất CSV</button></div><div class="bang"><table></table></div><div class="phan"></div>`;
  const ve = () => {
    let d = dong.filter(r => (!st.q || (opt.tim || cot.map(c => c.k)).some(k => String(r[k] ?? '').toLowerCase().includes(st.q))) && (!st.loc || r[opt.loc.k] === st.loc));
    if (st.sx) d = [...d].sort((a, b) => (a[st.sx] > b[st.sx] ? 1 : -1) * (st.giam ? -1 : 1));
    const tong = Math.max(1, Math.ceil(d.length / n)); st.tr = Math.min(st.tr, tong);
    el.querySelector('table').innerHTML = `<tr>${cot.map(c => `<th class="${c.s ? 's' : ''} ${c.sx ? 'sx' : ''}" data-k="${c.sx ? c.k : ''}">${c.t}${st.sx === c.k ? (st.giam ? ' ▼' : ' ▲') : ''}</th>`).join('')}${opt.hanhDong ? '<th></th>' : ''}</tr>` +
      (d.slice((st.tr - 1) * n, st.tr * n).map((r, i) => `<tr>${cot.map(c => `<td class="${c.s ? 's' : ''}">${c.f ? c.f(r) : (r[c.k] ?? '')}</td>`).join('')}${opt.hanhDong ? `<td class="s">${opt.hanhDong(r, dong.indexOf(r))}</td>` : ''}</tr>`).join('') || `<tr><td colspan="${cot.length + 1}">Không có dữ liệu</td></tr>`);
    el.querySelector('.phan').innerHTML = `${d.length} dòng &nbsp; <button class="btn phu nho" data-p="-1">‹</button> Trang ${st.tr}/${tong} <button class="btn phu nho" data-p="1">›</button>`;
    el._d = d;
  };
  el.addEventListener('input', e => { if (e.target.dataset.q !== undefined) { st.q = e.target.value.toLowerCase(); st.tr = 1; ve(); } });
  el.addEventListener('change', e => { if (e.target.dataset.l !== undefined) { st.loc = e.target.value; st.tr = 1; ve(); } });
  el.addEventListener('click', e => {
    const th = e.target.closest('th[data-k]'); if (th && th.dataset.k) { st.giam = st.sx === th.dataset.k ? !st.giam : false; st.sx = th.dataset.k; ve(); }
    if (e.target.dataset.p) { st.tr += +e.target.dataset.p; if (st.tr < 1) st.tr = 1; ve(); }
    if (e.target.dataset.csv !== undefined) xuatCSV(opt.ten || 'du-lieu', cot, el._d);
  });
  ve(); el.ve = ve; return el;
}

/* Khuyến mãi áp dụng cho 1 sản phẩm tại thời điểm hiện tại: trả về số tiền giảm trên 1 đơn vị */
function giamGia(sp) {
  const nay = new Date().toISOString().slice(0, 10); let tot = 0, km = null;
  KHUYEN_MAI.forEach(k => {
    if (!k.dang_hoat_dong || k.pham_vi === 'HOA_DON' || nay < k.bat_dau || nay > k.ket_thuc) return;
    if (!(k.pham_vi === 'SAN_PHAM' ? k.ap_dung.includes(sp.ma_sku) : k.ap_dung.includes(sp.nhom))) return;
    const g = k.kieu_giam === 'PHAN_TRAM' ? sp.gia_ban * k.gia_tri_giam / 100 : Math.min(sp.gia_ban, k.gia_tri_giam);
    if (g > tot) { tot = g; km = k; }
  });
  return { giam: tot, km };
}
