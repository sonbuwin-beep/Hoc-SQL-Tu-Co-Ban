/* ============================================================
HỆ THỐNG DỮ LIỆU ADVENTUREWORKSDW2022
1. Giới thiệu các bảng
2. Giải đáp các bài tập truy vấn
============================================================
*/

USE [AdventureWorksDW2022]
GO

-- BÀI 1: TẠO BẢNG THÔNG TIN MÔ TẢ CÁC BẢNG (DATA DICTIONARY)
-- Tạo database mới để chứa tài liệu
CREATE DATABASE THONGTIN_AdventureWorksDW2022
GO

USE THONGTIN_AdventureWorksDW2022
GO

CREATE TABLE THONGTIN (
    DU_LIEU NVARCHAR(100), 
    CHUC_NANG NVARCHAR(MAX) 
);
GO

-- Chèn dữ liệu nhóm DIMENSION
INSERT INTO THONGTIN VALUES 
('dbo.DimAccount', N'Lưu trữ: Danh mục tài khoản kế toán.' + CHAR(13)+CHAR(10) + N'Đại diện: Tài khoản kế toán cụ thể.'),
('dbo.DimCurrency', N'Lưu trữ: Danh sách các loại tiền tệ.' + CHAR(13)+CHAR(10) + N'Đại diện: Một đơn vị tiền tệ (VND, USD).'),
('dbo.DimCustomer', N'Lưu trữ: Thông tin khách hàng cá nhân.' + CHAR(13)+CHAR(10) + N'Đại diện: Khách hàng bán lẻ.'),
('dbo.DimDate', N'Lưu trữ: Dữ liệu thời gian chi tiết.' + CHAR(13)+CHAR(10) + N'Đại diện: Một ngày cụ thể.'),
('dbo.DimDepartmentGroup', N'Lưu trữ: Cơ cấu phòng ban.' + CHAR(13)+CHAR(10) + N'Đại diện: Nhóm phòng ban.'),
('dbo.DimEmployee', N'Lưu trữ: Hồ sơ nhân sự, lương.' + CHAR(13)+CHAR(10) + N'Đại diện: Một nhân viên.'),
('dbo.DimGeography', N'Lưu trữ: Thông tin địa lý.' + CHAR(13)+CHAR(10) + N'Đại diện: Vùng miền/Quốc gia.'),
('dbo.DimProduct', N'Lưu trữ: Thông tin kỹ thuật sản phẩm.' + CHAR(13)+CHAR(10) + N'Đại diện: Sản phẩm cụ thể.');
-- (Bạn có thể thêm các bảng còn lại tương tự vào đây)

-- BÀI 2: CÁC TRUY VẤN CƠ BẢN

-- Câu 1: Nhân viên Nam, phòng Engineering, BaseRate từ 30 đến 40
SELECT BaseRate, Gender, Title 
FROM [AdventureWorksDW2022].[dbo].[DimEmployee]
WHERE BaseRate BETWEEN 30 AND 40 
  AND Gender = 'M' 
  AND DepartmentName = 'Engineering';

-- Câu 2: Danh sách Reseller theo yêu cầu kinh doanh
-- Yêu cầu: (Thành lập thế kỷ 21, Sales >= 3tr) HOẶC (Thành lập trước thế kỷ 21, Sales <= 800k)
SELECT ResellerName, AnnualSales, YearOpened
FROM [AdventureWorksDW2022].[dbo].[DimReseller]
WHERE (AnnualSales >= 3000000 AND YearOpened >= 2001)
   OR (AnnualSales <= 800000 AND YearOpened < 2001);

-- Câu 3: Danh sách sản phẩm có tên bắt đầu bằng 'HL'
SELECT EnglishProductName, Color, Size
FROM [AdventureWorksDW2022].[dbo].[DimProduct]
WHERE EnglishProductName LIKE 'HL%';
GO
