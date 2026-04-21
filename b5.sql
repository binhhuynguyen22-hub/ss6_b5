-- Về bản chất toán học, IN/NOT IN hoạt động giống so sánh với một tập giá trị.

-- Trong SQL dùng 3-valued logic (TRUE / FALSE / UNKNOWN):

-- TRUE AND TRUE AND UNKNOWN → UNKNOWN
-- Mà WHERE chỉ giữ lại TRUE, còn UNKNOWN bị loại

-- Kết quả: toàn bộ bản ghi bị loại → trả về 0 dòng

-- giải pháp an toàn

-- ý tưởng: 
-- Join Rooms với Bookings
-- Nếu không có bản ghi match → bên Bookings sẽ là NULL

-- code 
SELECT 
    r.room_id,
    r.room_name
FROM Rooms r
LEFT JOIN Bookings b 
    ON r.room_id = b.room_id
WHERE b.room_id IS NULL;