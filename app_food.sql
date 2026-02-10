-- CREATE DATABASE

CREATE DATABASE IF NOT EXISTS `food_app`;

-- CREATE TABLE
CREATE TABLE IF NOT EXISTS `Users` (
	`id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	
	`full_name` VARCHAR(255),
	`email` VARCHAR(255),
	`password` VARCHAR(255),
	
	`deletedBy` INT NOT NULL DEFAULT 0,
	`isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
	`deletedAt` TIMESTAMP NULL DEFAULT NULL,
	`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS `Restaurants` (
	`id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	
	`res_name` VARCHAR(255),
	`Image` VARCHAR(255),
	`desc` VARCHAR(255),
	
	`deletedBy` INT NOT NULL DEFAULT 0,
	`isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
	`deletedAt` TIMESTAMP NULL DEFAULT NULL,
	`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS `rate_res` (
	`id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	
	`user_id` INT,
	`res_id` INT,
	`amount` INT,
	`date_rate` DATETIME,
	
	`deletedBy` INT NOT NULL DEFAULT 0,
	`isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
	`deletedAt` TIMESTAMP NULL DEFAULT NULL,
	`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
	
	FOREIGN KEY (`user_id`) REFERENCES `Users`(`id`),
	FOREIGN KEY (`res_id`) REFERENCES `Restaurants`(`id`)
);

CREATE TABLE IF NOT EXISTS `like_res` (
	`id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	
	`user_id` INT,
	`res_id` INT,
	`date_like` DATETIME,
	
	`deletedBy` INT NOT NULL DEFAULT 0,
	`isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
	`deletedAt` TIMESTAMP NULL DEFAULT NULL,
	`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
	
	FOREIGN KEY (`user_id`) REFERENCES `Users`(`id`),
	FOREIGN KEY (`res_id`) REFERENCES `Restaurants`(`id`)
);


CREATE TABLE IF NOT EXISTS `food_type` (
	`id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	
	`type_name` VARCHAR(255),
		
	
	`deletedBy` INT NOT NULL DEFAULT 0,
	`isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
	`deletedAt` TIMESTAMP NULL DEFAULT NULL,
	`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS `foods` (
	`id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	
	`food_name` VARCHAR(255),
	`image` VARCHAR(255),
	`price` FLOAT,
	`desc` VARCHAR(255),
	`type_id` INT,
	
	`deletedBy` INT NOT NULL DEFAULT 0,
	`isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
	`deletedAt` TIMESTAMP NULL DEFAULT NULL,
	`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
	
	FOREIGN KEY (`type_id`) REFERENCES `food_type`(`id`)
);

CREATE TABLE IF NOT EXISTS `sub_foods` (
	`id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	
	`sub_name` VARCHAR(255),
	`sub_price` FLOAT,
	`food_id` INT,
	
	`deletedBy` INT NOT NULL DEFAULT 0,
	`isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
	`deletedAt` TIMESTAMP NULL DEFAULT NULL,
	`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
	
	FOREIGN KEY (`food_id`) REFERENCES `foods`(`id`)
);

CREATE TABLE IF NOT EXISTS `orders` (
	`id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	
	`user_id` INT,
	`food_id` INT,
	`amount` INT,
	`code` VARCHAR(255),
	`arr_sub_id` VARCHAR(255),
	
	`deletedBy` INT NOT NULL DEFAULT 0,
	`isDeleted` TINYINT(1) NOT NULL DEFAULT 0,
	`deletedAt` TIMESTAMP NULL DEFAULT NULL,
	`createdAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
	
	FOREIGN KEY (`user_id`) REFERENCES `Users`(`id`),
	FOREIGN KEY (`food_id`) REFERENCES `foods`(`id`)
);


-- INSERT DATA

INSERT INTO Users (full_name, email, password) VALUES
('Nguyen Van A', 'a@gmail.com', '123'),
('Tran Thi B', 'b@gmail.com', '123'),
('Le Van C', 'c@gmail.com', '123'),
('Pham Thi D', 'd@gmail.com', '123'),
('Hoang Van E', 'e@gmail.com', '123'),
('Do Thi F', 'f@gmail.com', '123');

INSERT INTO Restaurants (res_name, Image, `desc`) VALUES
('Pizza Hut', 'pizza.png', 'Pizza ngon'),
('KFC', 'kfc.png', 'Ga ran'),
('McDonalds', 'mc.png', 'Fast food'),
('Lotteria', 'lotte.png', 'Ga va burger'),
('Highlands', 'highlands.png', 'Cafe');

INSERT INTO food_type (type_name) VALUES
('Fast Food'),
('Drink'),
('Rice'),
('Dessert'),
('Snack');

INSERT INTO foods (food_name, image, price, `desc`, type_id) VALUES
('Pizza Hai San', 'pizza1.png', 120000, 'Pizza', 1),
('Ga Ran', 'ga.png', 50000, 'Ga gion', 1),
('Burger Bo', 'burger.png', 45000, 'Burger', 1),
('Com Ga', 'comga.png', 60000, 'Com', 3),
('Tra Sua', 'trasua.png', 30000, 'Drink', 2);

INSERT INTO sub_foods (sub_name, sub_price, food_id) VALUES
('Pho mai', 10000, 1),
('Xot cay', 5000, 2),
('Them pho mai', 7000, 3),
('Them trung', 8000, 4),
('Tran chau', 5000, 5);

INSERT INTO like_res (user_id, res_id, date_like) VALUES
(1, 1, NOW()),
(1, 2, NOW()),
(1, 3, NOW()),
(2, 1, NOW()),
(2, 2, NOW()),
(3, 1, NOW()),
(3, 2, NOW()),
(3, 3, NOW()),
(3, 4, NOW()),
(4, 1, NOW());

INSERT INTO rate_res (user_id, res_id, amount, date_rate) VALUES
(1, 1, 5, NOW()),
(1, 2, 4, NOW()),
(2, 1, 5, NOW()),
(3, 3, 3, NOW()),
(4, 1, 4, NOW());

INSERT INTO orders (user_id, food_id, amount, code, arr_sub_id) VALUES
(1, 1, 2, 'ORD001', '1'),
(1, 2, 1, 'ORD002', '2'),
(2, 3, 3, 'ORD003', '3'),
(3, 1, 1, 'ORD004', '1'),
(3, 4, 2, 'ORD005', '4'),
(3, 5, 5, 'ORD006', '5'),
(4, 2, 1, 'ORD007', '2');

-- CHECK DATA ON TABLES
SELECT * FROM food_type;
SELECT * FROM foods;
SELECT * FROM like_res;
SELECT * FROM orders;
SELECT * FROM rate_res;
SELECT * FROM Restaurants;
SELECT * FROM sub_foods;
SELECT * FROM Users;


-- TÌM 5 NGƯỜI ĐÃ LIKE NHÀ HÀNG NHIỀU NHẤT
SELECT lr.user_id, COUNT(*) as `số lượt like`
FROM `like_res` as lr
WHERE lr.isDeleted = 0
GROUP BY lr.user_id
ORDER BY `số lượt like` DESC
LIMIT 5

-- TÌM 2 NHÀ HÀNG CÓ LƯỢT LIKE NHIỀU NHẤT
SELECT `Restaurants`.`res_name` as `Tên nhà hàng`, COUNT(*) as `số lượt được like`
from `like_res` as lr
INNER JOIN `Restaurants` ON `Restaurants`.`id` = lr.res_id
WHERE lr.isDeleted = 0
GROUP BY lr.res_id
ORDER BY `số lượt được like` DESC
LIMIT 2

-- TÌM NGƯỜI ĐÃ ĐẶT HÀNG NHIỀU NHẤT
SELECT u.full_name, COUNT(*) as `Số lượt đặt hàng`
FROM `orders` as o
INNER JOIN `Users` as u on o.user_id = u.id
WHERE o.isDeleted = 0
GROUP BY o.user_id
ORDER BY `Số lượt đặt hàng` DESC
LIMIT 1

-- Tìm người dùng không hoạt động trong hệ thống(không đặt hàng, không like, không đánh giá nhà hàng).

SELECT u.id, u.full_name
FROM `Users` as u 
LEFT JOIN `orders` as o on o.user_id = u.id
LEFT JOIN `like_res` as lr on lr.user_id = u.id
LEFT JOIN `rate_res` as rr on rr.user_id = u.id
WHERE o.id is NULL AND lr.id is NULL AND rr.id is NULL
