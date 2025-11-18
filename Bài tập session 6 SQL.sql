-- Bai 1 --
create database QuanLyThuVien;
create table TacGia(
Matacgia int primary key auto_increment,
TenTacGia varchar(100) not null,
QuocTich varchar(50)
);
create table DocGia(
MaDocGia int primary key auto_increment,
TenDocGia VARCHAR(100) not null,
DiaChi VARCHAR(255),
SoDienThoai VARCHAR(15) unique
);
-- Bài 1--
insert into tacgia(TenTacGia, QuocTich)
values('Nguyễn Nhật Ánh', 'Việt Nam'),
('J.K. Rowling', 'Anh'),
('Haruki Murakami', 'Nhật Bản'),
('Dale Carnegie', 'Mỹ');
insert into Docgia( TenDocGia, DiaChi, SoDienThoai)
values ('Nguyễn Văn A', '123 Đường ABC, Hà Nội', '0901234567'),
('Trần Thị B', '456 Đường XYZ, TP.HCM', '0912345678'),
('Lê Văn C', '789 Đường LMN, Đà Nẵng', '0923456789'),
('Phạm Thị D', '101 Đường QRS, Hà Nội', '0934567890'),
('Hoàng Văn E', '202 Đường UVW, Cần Thơ', '0945678901');
-- Bài 3--
select*
from tacgia 
where QuocTich like'Việt Nam';

select*
from docgia
where DiaChi like'%Hà Nội';

select tendocgia, sodienthoai
from docgia;
-- Bài 4 --
update docgia
set diachi='200 Đường XYZ, TP. Thủ Đức'
where MaDocGia = 2;
delete from tacgiadocgia
where MaTacGia = 3;
-- Bài 5--
create table Sach(
Masach int primary key auto_increment,
Tensach varchar(200) not null,
Namxuatban int,
Matacgia int ,
foreign key ( matacgia) references tacgia ( matacgia)
);

insert into Sach ( TenSach, Namxuatban, Matacgia)
values ('Cho tôi xin một vé đi tuổi thơ', 2008, 1),
('Mắt biếc', 1990, 1),
('Harry Potter và Hòn đá Phù thủy', 1997, 2),
('Harry Potter và Phòng chứa Bí mật', 1998, 2),
('Đắc nhân tâm', 1936, 4);

-- Bài 6--
select *
from sach
where Namxuatban >=1990 and Namxuatban <=2000;

select*
from sach
where tensach ='Harry Potter và Hòn đá Phù thủy' or tensach='Harry Potter và Phòng chứa Bí mật';

select*
from sach
where matacgia =1 and namxuatban>2000

-- Bài 7--
select *
from sach
order by namxuatban desc;

select*
from docgia
order by TenDocGia asc;

create table PhieuMuon(
MaPhieuMuon INT primary key auto_increment,
NgayMuon date,
NgayTra date null,
MaDocGia INT,
 foreign key ( madocgia) references docgia(madocgia),
MaSach INT, 
foreign key ( masach) references sach(masach)
);

-- Bài 8--
alter table sach add trangthai varchar(50);

update Sach
set trangthai='còn hàng' 
where namxuatban <2000;
SET SQL_SAFE_UPDATES = 0;

update sach
set trangthai= 'mới nhập'
where namxuatban >2000;
-- bài 9 --------
insert into ma_phien_muon (ma_sach,ngay_muon,ngay_tra)
values
( 1, '2024-01-10', '2024-01-25'),
( 3, '2024-02-15' ,null),
( 2, '2024-03-01', '2024-03-15'),
( 4, '2024-03-05' ,null),
( 5, '2024-04-20', '2024-05-01');

insert into ma_phien_muon (ma_doc_gia)
values
( 1 ),
( 2),
( 1),
( 3),
( 5);


select *
from doc_gia
where ma_doc_gia = 1;

SELECT *
FROM ma_phien_muon
WHERE Ngay_Tra IS NOT NULL;

------ bài 10 ------

SELECT T1.*
FROM doc_gia AS T1
JOIN ma_phien_muon AS T2
  ON T1.ma_doc_gia = T2.ma_doc_gia
WHERE
  T1.ma_doc_gia = 1 AND T2.ngay_tra IS NULL;

DELETE FROM ma_phien_muon
WHERE Ma_phien_muon = 1;

SET SQL_SAFE_UPDATES = 0;


DELETE FROM ma_phien_muon
WHERE Ma_Doc_Gia = 1;

DELETE FROM Doc_Gia
WHERE Ma_Doc_Gia = 1;

    




