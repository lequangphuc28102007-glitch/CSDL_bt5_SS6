-- SELECT room_id
-- FROM Rooms
-- WHERE room_id NOT IN (
--     SELECT room_id FROM Bookings
-- );
-- SQL không chỉ có:
-- TRUE
-- FALSE
-- mà còn có:
-- UNKNOWN (do NULL)
-- Khi đó điều kiện:
-- room_id NOT IN (101, 102, NULL)

-- tương đương:

-- room_id != 101
-- AND room_id != 102
-- AND room_id != NULL
-- Nhưng:
-- room_id != NULL  → UNKNOWN

--  Vì bất kỳ so sánh nào với NULL đều là UNKNOWN

-- Và trong SQL:
-- TRUE AND TRUE AND UNKNOWN = UNKNOWN

--  WHERE chỉ giữ lại TRUE
--  UNKNOWN bị loại
-- bản chuẩn 
SELECT r.room_id, r.room_name
FROM Rooms r
LEFT JOIN Bookings b 
    ON r.room_id = b.room_id
WHERE b.room_id IS NULL;

-- Không bị ảnh hưởng bởi NULL
-- Database tối ưu JOIN rất tốt
-- Dễ tận dụng index