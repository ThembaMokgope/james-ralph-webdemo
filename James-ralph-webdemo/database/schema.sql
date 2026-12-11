CREATE DATABASE IF NOT EXISTS james_ralph_store CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE james_ralph_store;
CREATE TABLE categories(id INT AUTO_INCREMENT PRIMARY KEY,name VARCHAR(80) NOT NULL UNIQUE,slug VARCHAR(80) NOT NULL UNIQUE);
CREATE TABLE products(id BIGINT AUTO_INCREMENT PRIMARY KEY,category_id INT NOT NULL,sku VARCHAR(80) NOT NULL UNIQUE,name VARCHAR(160) NOT NULL,collection_name VARCHAR(100),description TEXT,price_zar DECIMAL(10,2) NOT NULL,stock_quantity INT NOT NULL DEFAULT 0,image_path VARCHAR(255),is_active BOOLEAN NOT NULL DEFAULT TRUE,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,CONSTRAINT fk_product_category FOREIGN KEY(category_id) REFERENCES categories(id),INDEX idx_products_category(category_id),INDEX idx_products_active(is_active),FULLTEXT INDEX idx_products_search(name,sku,description));
CREATE TABLE orders(id BIGINT AUTO_INCREMENT PRIMARY KEY,customer_email VARCHAR(190) NOT NULL,status ENUM('pending','confirmed','cancelled') NOT NULL DEFAULT 'pending',total_zar DECIMAL(10,2) NOT NULL,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE order_items(id BIGINT AUTO_INCREMENT PRIMARY KEY,order_id BIGINT NOT NULL,product_id BIGINT NOT NULL,quantity INT NOT NULL,unit_price_zar DECIMAL(10,2) NOT NULL,CONSTRAINT fk_item_order FOREIGN KEY(order_id) REFERENCES orders(id),CONSTRAINT fk_item_product FOREIGN KEY(product_id) REFERENCES products(id));
INSERT INTO categories(name,slug) VALUES('Watches','watches'),('Calculators','calculators'),('Instruments','instruments');
INSERT INTO products(category_id,sku,name,collection_name,description,price_zar,stock_quantity,image_path) VALUES
(1,'GDG-B100-1A3DR','G-SHOCK GDG-B100','G-SHOCK','Rugged digital watch suited to demanding outdoor use.',5499.00,12,'images/gdg-b100.png'),
(1,'EFR-109D-2ADR','EDIFICE EFR-109D','EDIFICE','Stainless-steel analogue watch with a blue dial.',2999.00,18,'images/efr-109d.png'),
(1,'AQ-230GA-3AMQYDF','Vintage AQ-230GA','CASIO VINTAGE','Compact retro watch with a two-tone finish.',1799.00,22,'images/aq-230ga.png'),
(2,'fx-991ZA PLUS II','fx-991ZA PLUS II','SCIENTIFIC','Advanced scientific calculator for South African curricula.',699.00,40,'images/fx-991za.png'),
(2,'KL-130-W','KL-130-W','LABEL PRINTER','Compact desktop label printer for organised spaces.',1099.00,10,'images/kl-130.png'),
(3,'CT-FS1','CT-FS1','MUSICAL INSTRUMENT','Slim portable digital keyboard for practice and creativity.',8999.00,6,'images/ct-fs1.png');
