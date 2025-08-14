/*BUS TICKET MANAGEMENT SYSTEM
We need to design and also create the working Schema 
and insert demo data into the database*/

CREATE DATABASE Bus_Ticket_System;
USE Bus_Ticket_System;

-- 1. 
CREATE TABLE user_roles (
    role_id INT AUTO_INCREMENT PRIMARY KEY,
    role_name VARCHAR(50) UNIQUE NOT NULL
);

-- 2.
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    password VARCHAR(255) NOT NULL,
    role_id INT NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (role_id) REFERENCES user_roles(role_id)
);

-- 3.
CREATE TABLE locations (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location_name VARCHAR(100) UNIQUE NOT NULL
);

-- 4. 
CREATE TABLE routes (
    route_id INT AUTO_INCREMENT PRIMARY KEY,
    origin_id INT,
    destination_id INT,
    distance_km INT NOT NULL,
    FOREIGN KEY (origin_id) REFERENCES locations(location_id),
    FOREIGN KEY (destination_id) REFERENCES locations(location_id)
);

-- 5. 
CREATE TABLE buses (
    bus_id INT AUTO_INCREMENT PRIMARY KEY,
    bus_number VARCHAR(20),
    capacity INT,
    route_id INT,
    departure_time DATETIME,
    arrival_time DATETIME,
    FOREIGN KEY (route_id) REFERENCES routes(route_id)
);

-- 6. 
CREATE TABLE tickets (
    ticket_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    bus_id INT,
    seat_number INT,
    booking_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (bus_id) REFERENCES buses(bus_id),
    CONSTRAINT unique_seat_per_bus UNIQUE (bus_id, seat_number)
);
-- 7. 
CREATE TABLE payment_methods (
    method_id INT AUTO_INCREMENT PRIMARY KEY,
    method_name VARCHAR(50) UNIQUE NOT NULL
);

-- 8. 
CREATE TABLE payment_statuses (
    status_id INT AUTO_INCREMENT PRIMARY KEY,
    status_name VARCHAR(50) UNIQUE NOT NULL
);

-- 9. 
CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    ticket_id INT,
    amount DECIMAL(10,2),
    method_id INT,
    status_id INT,
    payment_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ticket_id) REFERENCES tickets(ticket_id),
    FOREIGN KEY (method_id) REFERENCES payment_methods(method_id),
    FOREIGN KEY (status_id) REFERENCES payment_statuses(status_id)
);

-- 10. 
CREATE TABLE action_types (
    action_id INT AUTO_INCREMENT PRIMARY KEY,
    action_name VARCHAR(50) UNIQUE NOT NULL
);

--11
CREATE TABLE activity_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    action_id INT,
    description TEXT,
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (action_id) REFERENCES action_types(action_id)
);

--12.
CREATE TABLE announcements (
    announcement_id INT AUTO_INCREMENT PRIMARY KEY,
    admin_id INT,
    title VARCHAR(255),
    message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (admin_id) REFERENCES users(user_id)
);
CREATE TABLE booking_statuses (
    status_id INT AUTO_INCREMENT PRIMARY KEY,
    status_name VARCHAR(50) UNIQUE NOT NULL
);



INSERT INTO user_roles(role_name)
VALUES
('Driver'),
('Customer'),
('Admin');


INSERT INTO payment_methods (method_name) VALUES 
('Credit Card'),
('Debit Card'),
('PayPal'),
('Cash'),
('Bank Transfer');

INSERT INTO payment_statuses (status_name) VALUES 
('Paid'),
('Pending'),
('Failed'),
('Refunded'),
('Cancelled');


INSERT INTO action_types (action_name) VALUES
('Login'),
('Logout'),
('BookTicket'),
('Pay'),
('ReceivePayment'),
('Update'),
('CancelBooking'),
('MakeAnnouncement');

-- Users (passwords are placeholders; should be hashed in production)
INSERT INTO users (username, password, role_id, email, phone) VALUES 
('Alice Wnter', 'pass123', 2, 'alice@gmail.com', '0741234567'),
('Bob Marley', 'adminpass', 3, 'bob@gmail.com', '0827894561'),
('John Paul', 'driver123', 1, 'john@gmail.com', '0781234569'),
('Mosa Moganedi', 'mosapass', 2, 'mosa@gmail.com', '0711234567'),
('Bradley Moganedi', 'bradpass', 2, 'brad@gmail.com', '0791234567');


INSERT INTO locations (location_name) VALUES
('JHB'),
('Cape Town'),
('Durban'),
('Polokwane'),
('Middleburg'),
('Marblehall'),
('Pretoria');

INSERT INTO routes (origin_id, destination_id, distance_km) VALUES 
(1, 2, 350),
(4, 7, 450),
(3, 7, 550),
(4, 3, 650),
(5, 1, 750);


INSERT INTO buses (bus_number, capacity, route_id, departure_time, arrival_time) VALUES 
('BUS123', 40, 1, '2025-08-02 08:00:00', '2025-08-02 12:00:00'),
('BUS456', 50, 2, '2025-08-02 09:00:00', '2025-08-02 13:30:00'),
('BUS789', 55, 3, '2025-08-02 10:00:00', '2025-08-03 18:30:00'),
('BUS101', 45, 4, '2025-08-02 11:00:00', '2025-08-04 19:30:00'),
('BUS112', 60, 5, '2025-08-02 12:00:00', '2025-08-02 20:30:00');

INSERT INTO tickets (user_id, bus_id, seat_number) VALUES 
(1, 1, 5),
(2, 2, 12),
(3, 3, 6),
(4, 4, 9),
(5, 5, 3);


INSERT INTO payments (ticket_id, amount, method_id, status_id) VALUES 
(1, 45.00, 1, 1),
(2, 50.00, 2, 2),
(3, 55.00, 3, 1),
(4, 60.00, 1, 3),
(5, 65.00, 2, 4);


INSERT INTO activity_logs (user_id, action_id, description) VALUES 
(1, 1, 'User logged in from IP 192.168.1.10 using Chrome browser.'),
(4, 3, 'User booked seat 12 on bus BUS123 for route from JHB to Cape Town.'),
(2, 4, 'Payment of $45.00 received via Credit Card for ticket #1.'),
(4, 7, 'User canceled ticket #2 for bus BUS456 due to change of plans.'),
(1, 6, 'User updated profile email from old@example.com to new@example.com.');

INSERT INTO announcements (admin_id, title, message) VALUES
(2, 'Service Delay Notice', 'Buses scheduled on route JHB to Cape Town may be delayed by 30 minutes due to road maintenance.'),
(2, 'System Maintenance', 'The ticket booking system will be under maintenance on 2025-08-15 from 02:00 AM to 04:00 AM.'),
(2, 'New Routes Added', 'We have added new routes to Polokwane and Marblehall starting from next week.'),
(2, 'COVID-19 Precautions', 'Please wear a mask and sanitize your hands when boarding the bus.'),
(2, 'Promo Alert', 'Get 10% off on all bookings made via PayPal until the end of August.');

--Get all tickets for a specific user (e.g., Alice Wnter)
SELECT 
    t.ticket_id,
    b.bus_number,
    t.seat_number,
    t.booking_time
FROM tickets t
INNER JOIN users u ON t.user_id = u.user_id
INNER JOIN buses b ON t.bus_id = b.bus_id
WHERE u.username = 'Alice Wnter';

--List all tickets with user names and bus numbers
SELECT 
    t.ticket_id,
    u.username,
    b.bus_number,
    t.seat_number,
    t.booking_time
FROM tickets t
INNER JOIN users u ON t.user_id = u.user_id
INNER JOIN buses b ON t.bus_id = b.bus_id;

--Show all routes with origin and destination names
SELECT 
    r.route_id,
    l1.location_name AS origin,
    l2.location_name AS destination,
    r.distance_km
FROM routes r
INNER JOIN locations l1 ON r.origin_id = l1.location_id
INNER JOIN locations l2 ON r.destination_id = l2.location_id;

--Show all payments with user, method, and status

SELECT 
    p.payment_id,
    u.username,
    p.amount,
    pm.method_name,
    ps.status_name,
    p.payment_time
FROM payments p
INNER JOIN tickets t ON p.ticket_id = t.ticket_id
INNER JOIN users u ON t.user_id = u.user_id
INNER JOIN payment_methods pm ON p.method_id = pm.method_id
INNER JOIN payment_statuses ps ON p.status_id = ps.status_id;

--List buses with their route info (origin → destination)
SELECT 
    b.bus_number,
    b.capacity,
    b.departure_time,
    b.arrival_time,
    l1.location_name AS origin,
    l2.location_name AS destination
FROM buses b
INNER JOIN routes r ON b.route_id = r.route_id
INNER JOIN locations l1 ON r.origin_id = l1.location_id
INNER JOIN locations l2 ON r.destination_id = l2.location_id;

--List all activity logs with user and action type
SELECT 
    al.log_id,
    u.username,
    at.action_name,
    al.description,
    al.log_time
FROM activity_logs al
INNER JOIN users u ON al.user_id = u.user_id
INNER JOIN action_types at ON al.action_id = at.action_id;

--Get all announcements made by admins
SELECT 
    a.announcement_id,
    u.username AS admin_name,
    a.title,
    a.message,
    a.created_at
FROM announcements a
INNER JOIN users u ON a.admin_id = u.user_id
WHERE u.role_id = 3;  -- Role 3 = Admin

--List failed or cancelled payments
SELECT 
    p.payment_id,
    u.username,
    p.amount,
    ps.status_name,
    p.payment_time
FROM payments p
INNER JOIN tickets t ON p.ticket_id = t.ticket_id
INNER JOIN users u ON t.user_id = u.user_id
INNER JOIN payment_statuses ps ON p.status_id = ps.status_id
WHERE ps.status_name IN ('Failed', 'Cancelled');



-- View all bookings
SELECT 
    ticket_id,
    username,
    bus_number,
    seat_number,
    booking_time
FROM tickets tickets
INNER JOIN users users ON user_id = user_id
INNER JOIN buses buses ON bus_id = bus_id;


SELECT t.ticket_id, username, b.bus_number, r.origin_id, r.destination_id, t.seat_number
FROM tickets t
JOIN users u ON t.user_id = u.user_id
JOIN buses b ON t.bus_id = b.bus_id
JOIN routes r ON b.route_id = r.route_id;

SELECT ticket_id, username, bus_number, seat_number
FROM tickets 
INNER JOIN users on tickets.user_id= user_id
INNER JOIN buses ON tickets.bus_id = bus_id;
INNER JOIN routes r ON b.route_id = r.route_id;


-- Check available seats on a bus
SELECT capacity - COUNT(t.ticket_id) AS available_seats
FROM buses b
LEFT JOIN tickets t ON b.bus_id = t.bus_id
WHERE b.bus_id = 3
GROUP BY b.capacity;

--LEFT JOIN: Show all users and any tickets they have (if any)
SELECT 
    u.user_id,
    u.username,
    t.ticket_id,
    t.seat_number,
    t.booking_time
FROM users u
LEFT JOIN tickets t ON u.user_id = t.user_id;

--RIGHT JOIN: Show all tickets and their users (including orphan tickets if any)
SELECT 
    t.ticket_id,
    t.seat_number,
    u.username,
    u.email
FROM tickets t
RIGHT JOIN users u ON t.user_id = u.user_id;


ALTER TABLE users ADD role VARCHAR(50);
UPDATE users SET role='Driver' WHERE user_id = 5;

ALTER TABLE payments ADD payment_status VARCHAR(50);
UPDATE payments SET payment_status='Successfull' WHERE payment_id = 5;

ALTER TABLE users ADD FOREIGN KEY (role_id) REFERENCES user_roles(role_id);

ALTER TABLE users
DROP COLUMN userrole;

ALTER TABLE users
CHANGE role userroles VARCHAR(50);

UPDATE users
SET role_id = 1
WHERE user_id = 5;

ALTER TABLE users
MODIFY COLUMN username VARCHAR(100) NOT NULL,
MODIFY COLUMN email VARCHAR(100) NOT NULL;

ALTER TABLE users
CHANGE name username VARCHAR(50);

UPDATE users SET password='bradpass' WHERE user_id = 5;
