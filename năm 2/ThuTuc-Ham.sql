CREATE DATABASE QuanLyDeAn;
GO
USE QuanLyDeAn;
GO
-- Tạo bảng Nhân Viên
create table NHANVIEN
(
	HONV nvarchar(15),
	TENLOT nvarchar(15),
	TENNV nvarchar(15),
	MANV char(9),
	NGSINH date,
	DCHI nvarchar(30),
	PHAI nvarchar(3),
	LUONG float,
	MA_NQL  char(9),
	PHG  int,
	PRIMARY KEY (MANV)
)

-- Tạo bảng Đề Án
create table DEAN
(
	TENDA nvarchar(15),
	MADA int,
	DDIEM_DA nvarchar(15),
	PHONG int,
	PRIMARY KEY (MADA)
)

-- Tạo bảng Công Việc
create table CONGVIEC
(
	MADA int,
	STT int,
	TEN_CONG_VIEC nvarchar(50),
	PRIMARY KEY (MADA, STT)
)

-- Tạo bảng Phòng Ban
create table PHONGBAN
(
	TENPHG nvarchar(15),
	MAPHG int,
	TRPHG char(9),
	NG_NHANCHUC date,
	PRIMARY KEY (MAPHG)
)

-- Tạo bảng Phân Công
create table PHANCONG
(
	MA_NVIEN  char(9),
	MADA int,
	STT int,
	THOIGIAN float,
	PRIMARY KEY (MA_NVIEN, MADA, STT)
)

-- Tạo bảng Thân Nhân
create table THANNHAN
(
	MA_NVIEN char(9),
	TENTN nvarchar(15),
	PHAI nvarchar(3),
	NGSINH date,
	QUANHE  nvarchar(15),
	PRIMARY KEY (MA_NVIEN, TENTN)
)

-- Tạo bảng Địa Điểm Phòng
create table DIADIEM_PHG
(
	MAPHG  int,
	DIADIEM nvarchar(15),
	PRIMARY KEY (MAPHG, DIADIEM)
)

-- Tạo khóa ngọai FK_NHANVIEN_NHANVIEN
alter table NHANVIEN 
	add constraint FK_NHANVIEN_NHANVIEN
		foreign key (MA_NQL)
			references NHANVIEN(MANV)

-- Tạo khóa ngọai FK_NHANVIEN_PHONGBAN
alter table NHANVIEN 
	add constraint FK_NHANVIEN_PHONGBAN
		foreign key (PHG)
			references PHONGBAN(MAPHG)

-- Tạo khóa ngọai FK_PHONGBAN_NHANVIEN
alter table PHONGBAN 
	add constraint FK_PHONGBAN_NHANVIEN
		foreign key (TRPHG)
			references NHANVIEN(MANV)

-- Tạo khóa ngọai FK_DEAN_PHONGBAN
alter table DEAN 
	add constraint FK_DEAN_PHONGBAN
		foreign key (PHONG)
			references PHONGBAN(MAPHG)

-- Tạo khóa ngọai FK_CONGVIEC_DEAN
alter table CONGVIEC 
	add constraint FK_CONGVIEC_DEAN
		foreign key (MADA)
			references DEAN(MADA)

-- Tạo khóa ngọai FK_PHANCONG_CONGVIEC
alter table PHANCONG 
	add constraint FK_PHANCONG_CONGVIEC
		foreign key (MADA, STT)
			references CONGVIEC(MADA, STT)

-- Tạo khóa ngọai FK_PHANCONG_NHANVIEN
alter table PHANCONG 
	add constraint FK_PHANCONG_NHANVIEN
		foreign key (MA_NVIEN)
			references NHANVIEN(MANV)

-- Tạo khóa ngọai FK_DIADIEM_PHG_PHONGBAN
alter table THANNHAN 
	add constraint FK_THANNHAN_NHANVIEN
		foreign key (MA_NVIEN)
			references NHANVIEN(MANV)

-- Tạo khóa ngọai FK_DIADIEM_PHG_PHONGBAN
alter table DIADIEM_PHG 
	add constraint FK_DIADIEM_PHG_PHONGBAN
		foreign key (MAPHG)
			references PHONGBAN(MAPHG)

-- Thêm dữ liệu cho NHANVIEN với MA_NQL = NULL và PHG = NULL Vì ràng buộc khóa ngoại
insert into NHANVIEN values (N'Đinh', N'Bá', N'Tiên','009', convert(date,'11/02/1960',103), N'119 Cống Quỳnh, Tp HCM', N'Nam', '30000', NULL, NULL)
insert into NHANVIEN values (N'Nguyễn', N'Thanh', N'Tùng', '005', convert(date,'20/08/1962',103), N'222 Nguyễn Văn Cừ, Tp HCM', N'Nam', '40000', NULL, NULL) 
insert into NHANVIEN values (N'Bùi', N'Ngọc', N'Hằng', '007', convert(date,'11/03/1954',103), N'332 Nguyễn Thái Học, Tp HCM', N'Nam', '25000', NULL, NULL) 
insert into NHANVIEN values (N'Lê', N'Quỳnh', N'Như', '001', convert(date,'01/02/1967',103), N'291 Hồ Văn Huê,  Tp HCM', N'Nữ', '43000', NULL, NULL)
insert into NHANVIEN values (N'Nguyễn', N'Mạnh', N'Hùng', '004', convert(date,'04/03/1967',103), N'95 Bà Rịa, Vũng Tàu', N'Nam', '38000', NULL, NULL)
insert into NHANVIEN values (N'Trần', N'Thanh', N'Tâm', '003', convert(date,'04/05/1957',103), N'34 Mai Thị Lự, Tp HCM', N'Nam', '25000', NULL, NULL)
insert into NHANVIEN values (N'Trần', N'Hồng', N'Quang', '008', convert(date,'01/09/1967',103), N'80 Lê Hồng Phong, Tp HCM', N'Nam', '25000', NULL, NULL)
insert into NHANVIEN values (N'Phạm', N'Văn', N'Vinh', '006', convert(date,'01/01/1965',103), N'45 Trưng Vương, Hà Nội', N'Nữ', '55000', NULL, NULL)

-- Update MA_NQL cho  NHANVIEN
update NHANVIEN set MA_NQL = '005' where MANV = '009'
update NHANVIEN set MA_NQL = '006' where MANV = '005'
update NHANVIEN set MA_NQL = '001' where MANV = '007'
update NHANVIEN set MA_NQL = '006' where MANV = '001'
update NHANVIEN set MA_NQL = '005' where MANV = '004'
update NHANVIEN set MA_NQL = '005' where MANV = '003'
update NHANVIEN set MA_NQL = '001' where MANV = '008'

-- Thêm dữ liệu cho PHONGBAN
insert into PHONGBAN values (N'Nghiên cứu',  '5',  '005',  convert(date,'22/05/1978',103))
insert into PHONGBAN values (N'Điều hành',  '4',  '008',  convert(date,'01/01/1985',103))
insert into PHONGBAN values (N'Quản lý',  '1',  '006',  convert(date,'19/06/1971',103))

-- Update PHG cho NHANVIEN
update NHANVIEN set PHG = '5' where MANV = '009'
update NHANVIEN set PHG = '5' where MANV = '005'
update NHANVIEN set PHG = '4' where MANV = '007'
update NHANVIEN set PHG = '4' where MANV = '001'
update NHANVIEN set PHG = '5' where MANV = '004'
update NHANVIEN set PHG = '5' where MANV = '003'
update NHANVIEN set PHG = '4' where MANV = '008'
update NHANVIEN set PHG = '1' where MANV = '006'


-- Thêm dữ liệu cho DIADIEM_PHG
insert into DIADIEM_PHG values ('1',  N'TP HCM')
insert into DIADIEM_PHG values ('4',  N'Hà Nội')
insert into DIADIEM_PHG values ('5',  N'Vũng Tàu')
insert into DIADIEM_PHG values ('5',  N'NHA TRANG')
insert into DIADIEM_PHG values ('5',  N'TP HCM')

-- Thêm dữ liệu cho DEAN
insert into DEAN values (N'Sản phẩm X',  '1',  N'Vũng Tàu',  '5')
insert into DEAN values (N'Sản phẩm Y',  '2',  N'Nha Trang',  '5') 
insert into DEAN values (N'Sản phẩm Z',  '3',  N'TP HCM',  '5')
insert into DEAN values (N'Tin học hoá',  '10',  N'Hà Nội',  '4') 
insert into DEAN values (N'Cáp quang',  '20',  N'TP HCM',  '1')
insert into DEAN values (N'Đào tạo',  '30',  N'Hà Nội',  '4')

-- Thêm dữ liệu cho THANNHAN
insert into THANNHAN values ('005',  N'Trinh',  N'Nữ',  convert(date,'05/04/1976',103),  N'Con gái')
insert into THANNHAN values ('005',  N'Khang',  N'Nam',  convert(date,'25/10/1973',103),  N'Con trai') 
insert into THANNHAN values ('005',  N'Phương',  N'Nữ',  convert(date,'03/05/1948',103),  N'Vợ chồng')
insert into THANNHAN values ('001',  N'Minh',  N'Nam',  convert(date,'29/02/1932',103),  N'Vợ chồng')
insert into THANNHAN values ('009',  N'Tiến',  N'Nam',  convert(date,'01/01/1978',103),  N'Con trai')
insert into THANNHAN values ('009',  N'Châu',  N'Nữ',  convert(date,'30/12/1978',103),  N'Con gái')
insert into THANNHAN values ('009',  N'Phương',  N'Nữ',  convert(date,'05/05/1957',103),  N'Vợ chồng')

-- Thêm dữ liệu cho CONGVIEC
insert into CONGVIEC values ('1',  '1',  N'Thiết kế sản phẩm X')
insert into CONGVIEC values ('1',  '2',  N'Thử nghiệm sản phẩm X')
insert into CONGVIEC values ('2',  '1',  N'Sản xuất sản phẩm Y')
insert into CONGVIEC values ('2',  '2',  N'Quảng cáo sản phẩm Y')
insert into CONGVIEC values ('3',  '1',  N'Khuyến mãi sản phẩm Z')
insert into CONGVIEC values ('10',  '1',  N'Tin học hoá phòng nhân sự')
insert into CONGVIEC values ('10',  '2',  N'Tin học hoá phòng kinh doanh') 
insert into CONGVIEC values ('20',  '1',  N'Lắp đặt cáp quang')
insert into CONGVIEC values ('30',  '1',  N'Đào tạo nhân viên Marketing')
insert into CONGVIEC values ('30',  '2',  N'Đào tạo chuyên viên thiết kế')

-- Thêm dữ liệu cho PHANCONG
insert into PHANCONG values ('009',  '1',  '1',  '32')
insert into PHANCONG values ('009',  '2',  '2',  '8')
insert into PHANCONG values ('004',  '3',  '1',  '40')
insert into PHANCONG values ('003',  '1',  '2',  '20.0')
insert into PHANCONG values ('003',  '2',  '1',  '20.0')
insert into PHANCONG values ('008',  '10',  '1',  '35')
insert into PHANCONG values ('008',  '30',  '2',  '5')
insert into PHANCONG values ('001',  '30',  '1',  '20')
insert into PHANCONG values ('001',  '20',  '1',  '15')
insert into PHANCONG values ('006',  '20',  '1',  '30')
insert into PHANCONG values ('005',  '3',  '1',  '10')
insert into PHANCONG values ('005',  '10',  '2',  '10')
insert into PHANCONG values ('005',  '20',  '1',  '10')
insert into PHANCONG values ('007',  '30',  '2',  '30')
insert into PHANCONG values ('007',  '10',  '2',  '10')

-- Xuất các bảng
select * from NHANVIEN
select * from PHONGBAN
select * from DIADIEM_PHG
select * from DEAN
select * from THANNHAN
select * from CONGVIEC
select * from PHANCONG
Go
---------------------------------------------------------------------------
--Thủ tục không có tham số--
--cau1--
Create sp_NVNSTD
AsProc 
	Select * from NHANVIEN
	Order by NGSINH

EXEC sp_NVNSTD

--cau2--
Create Proc sp_NVNH
As
	Select * from NHANVIEN
	Where (PHAI=N'Nam' and year(getdate()) - year(NGSINH) >= 60) OR (PHAI=N'Nữ' and year(getdate()) - year(NGSINH) >= 50)

EXEC sp_NVNH

--cau3--
Create Proc sp_TLNVphongNC
As
	Update NHANVIEN
	Set LUONG = LUONG * 1.10
	Where PHG = (Select MAPHG from PHONGBAN where TENPHG=N'Nghiên cứu')

EXEC sp_TLNVphongNC

--cau4--
Create Proc sp_TangTGLV
As
	Update PHANCONG
	Set THOIGIAN = THOIGIAN + 1
	Where MA_NVIEN='001' and MADA=20 and STT=1

EXEC sp_TangTGLV

--cau5--
Create Proc sp_xoaphancong_dean20
As
	Delete from	PHANCONG
	Where MADA=20

EXEC sp_xoaphancong_dean20

--cau6--
Create Proc sp_xoadean20
As
	Delete from	DEAN
	Where MADA=20

EXEC sp_xoadean20

--cau7--
Create Proc sp_them1phancong
As
	Insert into PHANCONG values ('001', 10, 2, 15)

EXEC sp_them1phancong

--cau8--
Create Proc sp_them1NV
As
	Insert into NHANVIEN values (N'Nguyễn', N'Văn', N'A', '010', '1977-02-12', N'11 Tuyên Quang, Tuyên Quang', 'Nam', 30000, 005, 5)

EXEC sp_them1NV
---------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Thủ tục có tham số đầu vào--
--cau9--
Create Proc sp_lietkenv_tuoi(@TUOI int)
AS
	Select * from NHANVIEN
	Where (year(getdate()) - year(NGSINH)) >= @TUOI
	order by year(getdate()) - year(NGSINH) desc

EXEC sp_lietkenv_tuoi @TUOI = 70

--cau10--
Create Proc sp_NVVH (@TUOINAM int, @TUOINU int)
As
	Select * from NHANVIEN
	Where (PHAI=N'Nam' and year(getdate()) - year(NGSINH) >= @TUOINAM) OR (PHAI=N'Nữ' and year(getdate()) - year(NGSINH) >= @TUOINU)
	order by year(getdate()) - year(NGSINH) desc
EXEC sp_NVVH @TUOINAM = 60, @TUOINU = 55

--cau11--
Create Proc sp_tangluong_phong(@PHG nvarchar(20))
As
	Update NHANVIEN
	Set LUONG = LUONG * 1.10
	where PHG = (select MAPHG from PHONGBAN where TENPHG = @PHG)

EXEC sp_tangluong_phong @PHG = N'Nghiên cứu'

--cau12--
Create Proc sp_tangthoigian (@TG float, @MANV char(9), @STT int, @MADA int)
As
	Update PHANCONG
	Set THOIGIAN += @TG
	Where MA_NVIEN = @MANV and STT = @STT and MADA = @MADA

EXEC sp_tangthoigian @TG = 3, @MANV = 001, @STT = 2, @MADA = 002

--cau13--
Create Proc sp_xoadeancuaphancong (@MADA int)
As
	Delete from PHANCONG
	Where MADA = @MADA

EXEC sp_xoadeancuaphancong @MADA = 1

--cau14--
Create Proc sp_xoadean (@MADA int)
As
	Delete from DEAN
	Where MADA = @MADA

EXEC sp_xoadean @MADA = 1

--cau15--
 


 ---------------------------------------------------------------------------------------------------------------------------------------------------------------------
 --Thủ tục có tham số đầu ra--
 --cau17--
Create Proc sp_lietkenv_tuoi (@TUOI int, @LUONGTB money OUT)
As
	Select * from NHANVIEN
	Where year(getdate()) - year(NGSINH) >= @TUOI
	Order by NGSINH

	Select @LUONGTB = avg(LUONG)
	From NHANVIEN
	Where year(getdate()) - year(NGSINH) >= @TUOI

Declare @LUONGTB money
EXEC sp_lietkenv_tuoi 60, @LUONGTB OUT
Print @LUONGTB

Select year(getdate()) - year(NGSINH) as 'Nhom tuoi'
From NHANVIEN
Group by year(getdate()) - year(NGSINH)
Having avg(LUONG) > @LUONGTB

--cau18--
Create Proc sp_lietkenv_vehuu (@TUOI int, @DEMNAM int, @DEMNU int)
As
	Select * from NHANVIEN
	Where (year(getdate()) - year(NGSINH)) >= @TUOI
