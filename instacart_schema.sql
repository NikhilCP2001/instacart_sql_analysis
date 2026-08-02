-- aisles table
CREATE TABLE `aisles` (
  `aisle_id` int NOT NULL,
  `aisle` varchar(100) NOT NULL,
  PRIMARY KEY (`aisle_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- departments table
CREATE TABLE `departments` (
  `department_id` int NOT NULL AUTO_INCREMENT,
  `department` varchar(45) NOT NULL,
  PRIMARY KEY (`department_id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- products table
CREATE TABLE `products` (
  `product_id` int NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `aisle_id` int NOT NULL,
  `department_id` int NOT NULL,
  PRIMARY KEY (`product_id`),
  KEY `aislesfk_idx` (`aisle_id`),
  KEY `departmentsfk_idx` (`department_id`),
  CONSTRAINT `aislesfk` FOREIGN KEY (`aisle_id`) REFERENCES `aisles` (`aisle_id`),
  CONSTRAINT `departmentsfk` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- orders table
CREATE TABLE `orders` (
  `order_id` int NOT NULL,
  `user_id` int NOT NULL,
  `order_number` smallint NOT NULL,
  `order_dow` tinyint NOT NULL,
  `order_hour_of_day` tinyint NOT NULL,
  `days_since_prior_order` tinyint DEFAULT NULL,
  PRIMARY KEY (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- The order_products table was created by merging
-- order_products__prior and order_products__train,
-- which were originally separated for the Instacart ML competition.
-- order_products table
CREATE TABLE `order_products` (
  `order_id` int NOT NULL DEFAULT '0',
  `product_id` int NOT NULL DEFAULT '0',
  `add_to_cart_order` int NOT NULL DEFAULT '0',
  `reordered` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`order_id`,`product_id`),
  KEY `order_id_fk_idx` (`order_id`),
  KEY `product_id_fk_idx` (`product_id`),
  KEY `idx_reordered_product` (`reordered`,`product_id`),
  CONSTRAINT `order_id_fk` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `product_id_fk` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- product_catalog view
CREATE VIEW product_catalog AS
SELECT
    products.product_id,
    products.product_name,
    aisles.aisle,
    departments.department
FROM products 
JOIN aisles ON products.aisle_id = aisles.aisle_id
JOIN departments ON products.department_id = departments.department_id
ORDER BY products.product_id;