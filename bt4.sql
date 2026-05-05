-- PHAN 1: GIAI PHAP 1 - SU DUNG OR
SELECT *
FROM Orders
WHERE reason = 'KHACH_HUY'
   OR reason = 'QUAN_DONG_CUA'
   OR reason = 'KHONG_CO_TAI_XE'
   OR reason = 'BOM_HANG';


-- PHAN 2: GIAI PHAP 2 - SU DUNG IN
SELECT *
FROM Orders
WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');


-- PHAN 3: BANG SO SANH
-- Tieu chi 1: Code sach
-- OR: Dai dong, lap lai nhieu
-- IN: Ngan gon, de doc

-- Tieu chi 2: Mo rong (them 20 nguyen nhan)
-- OR: Rat dai, kho bao tri
-- IN: Chi can them vao danh sach

-- Tieu chi 3: Hieu nang
-- OR: Tuong duong IN (SQL Engine tu toi uu)
-- IN: Tuong duong OR

-- Ket luan: IN tot hon ve maintain va readability


-- PHAN 4: XU LY BAY (ARRAY RONG)
-- Van de:
-- WHERE reason IN () -> loi syntax

-- Logic Backend (pseudo code):

-- Neu danh sach reasons rong:
--     Khong goi SQL
--     Tra ve danh sach rong
-- Hoac:
--     Them dieu kien WHERE 1 = 0


-- PHAN 5: CAU SQL TOT NHAT
SELECT *
FROM Orders
WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');