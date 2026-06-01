-- MySQL E-Commerce Seed Data
-- Version: 1.0.0

-- Clear existing data (caution: table order matters due to foreign keys)
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE `reviews`;
TRUNCATE TABLE `payments`;
TRUNCATE TABLE `order_items`;
TRUNCATE TABLE `orders`;
TRUNCATE TABLE `product_images`;
TRUNCATE TABLE `products`;
TRUNCATE TABLE `categories`;
TRUNCATE TABLE `user_roles`;
TRUNCATE TABLE `roles`;
TRUNCATE TABLE `users`;
SET FOREIGN_KEY_CHECKS = 1;

-- -----------------------------------------------------
-- Seed `roles`
-- -----------------------------------------------------
INSERT INTO `roles` (`id`, `name`, `description`) VALUES
(1, 'admin', 'System administrator with full read/write privileges'),
(2, 'staff', 'Support and store managers with catalog management privileges'),
(3, 'customer', 'Standard registered retail shopper');

-- -----------------------------------------------------
-- Seed `users`
-- (Passwords are bcrypt hashes of 'Password123' for illustrative purposes)
-- -----------------------------------------------------
INSERT INTO `users` (`id`, `username`, `email`, `password_hash`, `first_name`, `last_name`, `phone`, `status`) VALUES
(1, 'admin_alex', 'alex.admin@example.com', '$2a$12$N9qo8uLOpvIEl4Q0L3n3Fe9b9Mepk6Vv2B1WlY74l6Dk9L66t2Y8i', 'Alex', 'Johnson', '+1555010010', 'active'),
(2, 'staff_sarah', 'sarah.staff@example.com', '$2a$12$N9qo8uLOpvIEl4Q0L3n3Fe9b9Mepk6Vv2B1WlY74l6Dk9L66t2Y8i', 'Sarah', 'Miller', '+1555010011', 'active'),
(3, 'john_doe', 'john.doe@example.com', '$2a$12$N9qo8uLOpvIEl4Q0L3n3Fe9b9Mepk6Vv2B1WlY74l6Dk9L66t2Y8i', 'John', 'Doe', '+1555010022', 'active'),
(4, 'jane_smith', 'jane.smith@example.com', '$2a$12$N9qo8uLOpvIEl4Q0L3n3Fe9b9Mepk6Vv2B1WlY74l6Dk9L66t2Y8i', 'Jane', 'Smith', '+1555010033', 'active'),
(5, 'suspended_user', 'bad.user@example.com', '$2a$12$N9qo8uLOpvIEl4Q0L3n3Fe9b9Mepk6Vv2B1WlY74l6Dk9L66t2Y8i', 'Bad', 'User', '+1555010044', 'suspended');

-- -----------------------------------------------------
-- Seed `user_roles`
-- -----------------------------------------------------
INSERT INTO `user_roles` (`user_id`, `role_id`) VALUES
(1, 1), -- Alex is Admin
(2, 2), -- Sarah is Staff
(3, 3), -- John is Customer
(4, 3); -- Jane is Customer

-- -----------------------------------------------------
-- Seed `categories`
-- -----------------------------------------------------
INSERT INTO `categories` (`id`, `parent_id`, `name`, `slug`, `description`) VALUES
(1, NULL, 'Electronics', 'electronics', 'Computers, smartphones, tablets, and smart gadgets'),
(2, NULL, 'Apparel', 'apparel', 'High quality clothing for men and women'),
(3, 1, 'Laptops & Computers', 'laptops-computers', 'High performance laptops and desktop systems'),
(4, 1, 'Smartphones & Accessories', 'smartphones-accessories', 'Latest smartphones and mobile peripherals'),
(5, 2, 'Mens Fashion', 'mens-fashion', 'Shirts, pants, suits, and accessories for men'),
(6, 2, 'Womens Fashion', 'womens-fashion', 'Dresses, blouses, skirts, and jewelry for women');

-- -----------------------------------------------------
-- Seed `products`
-- -----------------------------------------------------
INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `price`, `sku`, `stock_quantity`, `status`) VALUES
(1, 3, 'ApexBook Pro 15', 'apexbook-pro-15', '15-inch ultra-fast laptop with 16GB RAM, 512GB SSD', 1299.99, 'LAP-APX-15P', 45, 'active'),
(2, 3, 'Titan Workstation X', 'titan-workstation-x', 'Desktop workhorse with 32GB RAM, 1TB NVMe, RTX 4070', 2199.50, 'DESK-TTN-WRK', 12, 'active'),
(3, 4, 'Phonex Quantum 12', 'phonex-quantum-12', 'Flagship smartphone with OLED display, triple camera setup', 899.00, 'MOB-PHX-Q12', 120, 'active'),
(4, 4, 'QuietComfort Wireless Earbuds', 'quietcomfort-earbuds', 'Active noise cancelling wireless earbuds with charging case', 149.99, 'ACC-QCF-ERB', 85, 'active'),
(5, 5, 'Classic Oxford Cotton Shirt', 'classic-oxford-shirt', 'Slim-fit breathable 100% cotton casual/formal shirt', 45.00, 'CLO-M-OXF-S', 150, 'active'),
(6, 6, 'Silk Floral Summer Dress', 'silk-floral-summer-dress', 'Premium elegant floral printed silk dress with matching belt', 85.00, 'CLO-F-SLK-D', 60, 'active'),
(7, 3, 'Legacy Desktop 2018', 'legacy-desktop-2018', 'Refurbished old system', 199.99, 'DESK-LEG-2018', 0, 'out_of_stock');

-- -----------------------------------------------------
-- Seed `product_images`
-- -----------------------------------------------------
INSERT INTO `product_images` (`id`, `product_id`, `image_url`, `is_primary`) VALUES
(1, 1, 'https://images.example.com/products/apexbook-15-main.jpg', TRUE),
(2, 1, 'https://images.example.com/products/apexbook-15-angle.jpg', FALSE),
(3, 2, 'https://images.example.com/products/titan-x-main.jpg', TRUE),
(4, 3, 'https://images.example.com/products/phonex-12-front.jpg', TRUE),
(5, 3, 'https://images.example.com/products/phonex-12-back.jpg', FALSE),
(6, 4, 'https://images.example.com/products/earbuds-main.jpg', TRUE),
(7, 5, 'https://images.example.com/products/oxford-shirt-white.jpg', TRUE),
(8, 6, 'https://images.example.com/products/silk-dress-red.jpg', TRUE);

-- -----------------------------------------------------
-- Seed `orders`
-- -----------------------------------------------------
INSERT INTO `orders` (`id`, `user_id`, `order_status`, `total_amount`, `shipping_address`, `billing_address`, `payment_method`, `payment_status`) VALUES
(1, 3, 'delivered', 1449.98, '123 Main St, New York, NY 10001, US', '123 Main St, New York, NY 10001, US', 'Stripe', 'paid'),
(2, 4, 'processing', 944.00, '456 Oak Ave, San Francisco, CA 94102, US', '456 Oak Ave, San Francisco, CA 94102, US', 'PayPal', 'paid'),
(3, 3, 'pending', 45.00, '123 Main St, New York, NY 10001, US', '123 Main St, New York, NY 10001, US', 'COD', 'pending'),
(4, 4, 'cancelled', 2199.50, '456 Oak Ave, San Francisco, CA 94102, US', '456 Oak Ave, San Francisco, CA 94102, US', 'Stripe', 'failed');

-- -----------------------------------------------------
-- Seed `order_items`
-- -----------------------------------------------------
INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `unit_price`, `total_price`) VALUES
-- Order 1: 1 ApexBook Pro 15 (1299.99) + 1 QuietComfort Earbuds (149.99) = 1449.98
(1, 1, 1, 1, 1299.99, 1299.99),
(2, 1, 4, 1, 149.99, 149.99),
-- Order 2: 1 Phonex Quantum 12 (899.00) + 1 Classic Oxford Shirt (45.00) = 944.00
(3, 2, 3, 1, 899.00, 899.00),
(4, 2, 5, 1, 45.00, 45.00),
-- Order 3: 1 Classic Oxford Shirt (45.00)
(5, 3, 5, 1, 45.00, 45.00),
-- Order 4: 1 Titan Workstation X (2199.50)
(6, 4, 2, 1, 2199.50, 2199.50);

-- -----------------------------------------------------
-- Seed `payments`
-- -----------------------------------------------------
INSERT INTO `payments` (`id`, `order_id`, `payment_gateway`, `transaction_id`, `amount`, `status`) VALUES
(1, 1, 'Stripe', 'ch_1IqX32K7fR1x8W2p3J90eLhK', 1449.98, 'completed'),
(2, 2, 'PayPal', 'PAYID-MLP90123512354890A', 944.00, 'completed'),
(3, 4, 'Stripe', 'ch_2JtZ54N9gS2y9U3q4K21fMiL', 2199.50, 'failed');

-- -----------------------------------------------------
-- Seed `reviews`
-- -----------------------------------------------------
INSERT INTO `reviews` (`id`, `user_id`, `product_id`, `rating`, `comment`) VALUES
(1, 3, 1, 5, 'Absolutely amazing performance. Best laptop I have owned in years!'),
(2, 3, 4, 4, 'Noise cancelling is top-tier, but charging case feels slightly bulky.'),
(3, 4, 3, 5, 'Stunning display and the camera setup is phenomenal. Worth every penny.'),
(4, 4, 5, 3, 'Decent fit but fabric is a bit thinner than expected. Good for hot weather.');
