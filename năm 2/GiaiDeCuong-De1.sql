--cau1--
Create database QLDA_DE1
  on primary
(
  name = QLDA_DE1_Data,
  filename = 'C:\SQLData\QLDA_DE1_Data.mdf',
  size = 10MB,
  maxsize = 100MB,
  filegrowth = 5MB
)
log on
(
  name = QLDA_DE1_Log,
  filename = 'C:\SQLData\QLDA_DE1_Log.ldf',
  size = 5MB,
  maxsize = 50MB,
  filegrowth = 2MB
)

--cau2--
Create table DEAN
(
  TENDA nvarchar(50) NOT NULL,
  MADA int,
  DDIEM_DA nvarchar(50),
  PHONG int,
  Primary key (MADA),
  Foreign key (PHONG) references PHONGBAN(MAPHG)
)

--cau3--
ALTER TABLE NHANVIEN
ADD DIENTHOAI VARCHAR(15)

--cau4--
INSERT INTO PHONGBAN VALUES (N'Nghiên cứu', 5, '005', '1978-05-22')
INSERT INTO PHONGBAN VALUES (N'Điều hành', 4, '008', '1985-01-01')

--cau5--
Update NHANVIEN
set LUONG = LUONG * 1.1
where phai = N'Nam' and PHG = 5

--cau6--
--a--
CREATE FUNCTION fn_TongThoiGianNhanVien (@MaNV VARCHAR(9))
RETURNS FLOAT
AS
BEGIN
    DECLARE @TongGio FLOAT;
    SELECT @TongGio = SUM(THOIGIAN)
    FROM PHANCONG
    WHERE MA_NVIEN = @MaNV
    RETURN @TongGio
END

--b--
SELECT dbo.fn_TongThoiGianNhanVien('009') AS TongThoiGian

--cau7--
--a--
CREATE PROC sp_DanhSachNhanVienTheoPhong (@MaPHG INT)
AS
BEGIN
    SELECT MANV, HONV+''+TENLOT+''+TENNV,LUONG
    FROM NHANVIEN
    WHERE PHG = @MaPHG
END

--b--
EXEC sp_DanhSachNhanVienTheoPhong 4;

--cau8--
BACKUP DATABASE QLDA_DE1
TO DISK = 'C:\Backup\QLDA_DE1_Full.bak'
  
RESTORE DATABASE QLDA_DE1
FROM DISK = 'C:\Backup\QLDA_DE1_Full.bak'

--cau9--
--a--
CREATE LOGIN User_KeToan WITH PASSWORD = 'Pass123456!'

--b--
USE QLDA_DE1
GO
CREATE USER User_KeToan FOR LOGIN User_KeToan

--c--
GRANT Select ON NHANVIEN
TO User_KeToan