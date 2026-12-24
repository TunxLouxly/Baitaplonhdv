# CSDL - Quản lý bán lẻ & kho (SQL Server)

Chạy lần lượt trong SSMS (hoặc sqlcmd): `01_tao_bang.sql` -> `02_du_lieu_mau.sql` -> `03_view_thu_tuc.sql` -> `04_mo_ta_tieng_viet.sql`.

```bash
docker run -d --name sql -e ACCEPT_EULA=Y -e MSSQL_SA_PASSWORD='SecurePassword123!' -p 1433:1433 mcr.microsoft.com/mssql/server:2022-latest
sqlcmd -S localhost -U sa -P 'SecurePassword123!' -C -i 01_tao_bang.sql
```
Mật khẩu trên chỉ để học. Tài khoản mẫu (admin, thungan1-3, thukho1, ketoan1) có `mat_khau_ma_hoa = RESET_BY_API_SEEDER`;
API sẽ đặt mật khẩu BCrypt khi khởi động (làm ở bước backend). Tên bảng/cột xem `docs/Tu_dien_du_lieu.md`.
