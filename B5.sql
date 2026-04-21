DROP DATABASE IF EXISTS b5s6;
CREATE DATABASE b5s6;
USE b5s6;

CREATE TABLE rooms (
    room_id INT PRIMARY KEY,
    room_name VARCHAR(100)
);

CREATE TABLE bookings (
    id INT PRIMARY KEY,
    room_id INT
);

INSERT INTO rooms (room_id, room_name) VALUES
(1, 'Standard'),
(2, 'Deluxe'),
(3, 'Suite'),
(4, 'VIP');

INSERT INTO bookings (id, room_id) VALUES
(1, 1),
(2, 1),
(3, 2),
(4, NULL);

SELECT r.room_id, r.room_name
FROM rooms r
LEFT JOIN bookings b 
    ON r.room_id = b.room_id
WHERE b.room_id IS NULL;

/*
Giải thích:
1. LEFT JOIN:
- Lấy toàn bộ rooms
- Nếu không có booking tương ứng → b.room_id = NULL

2. WHERE b.room_id IS NULL:
- Lọc ra các phòng chưa từng xuất hiện trong bookings

Ưu điểm:
- Không bị ảnh hưởng bởi NULL trong bảng bookings
- Tối ưu tốt với index (room_id)
- Dễ đọc, dễ maintain

*/