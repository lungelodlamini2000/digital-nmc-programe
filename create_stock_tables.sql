-- Database structure for agro dealer stock management system

-- Categories table for different types of farming inputs
CREATE TABLE IF NOT EXISTS stock_categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Brands table for managing different brands
CREATE TABLE IF NOT EXISTS brands (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Products table for all farming inputs
CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    category_id INT,
    brand_id INT,
    description TEXT,
    unit VARCHAR(50) NOT NULL, -- e.g., 'kg', 'liters', 'bags', 'bottles'
    image VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES stock_categories(id),
    FOREIGN KEY (brand_id) REFERENCES brands(id)
);

-- Dealer stock table to track inventory per dealer
CREATE TABLE IF NOT EXISTS dealer_stock (
    id INT AUTO_INCREMENT PRIMARY KEY,
    dealer_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity_available DECIMAL(10,2) NOT NULL DEFAULT 0,
    unit_price DECIMAL(10,2) NOT NULL DEFAULT 0,
    min_stock_level DECIMAL(10,2) DEFAULT 10, -- Alert when stock is low
    last_restocked TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (dealer_id) REFERENCES agro_dealers(id),
    FOREIGN KEY (product_id) REFERENCES products(id),
    UNIQUE KEY (dealer_id, product_id)
);

-- Farmer shopping cart
CREATE TABLE IF NOT EXISTS farmer_cart (
    id INT AUTO_INCREMENT PRIMARY KEY,
    farmer_id INT NOT NULL,
    dealer_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity DECIMAL(10,2) NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    total_price DECIMAL(10,2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (farmer_id) REFERENCES farmers(id),
    FOREIGN KEY (dealer_id) REFERENCES agro_dealers(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Stock transactions for tracking
CREATE TABLE IF NOT EXISTS stock_transactions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    dealer_id INT NOT NULL,
    product_id INT NOT NULL,
    transaction_type ENUM('stock_in', 'stock_out', 'sale') NOT NULL,
    quantity DECIMAL(10,2) NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    reference_id INT, -- Can reference cart ID, order ID, etc.
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (dealer_id) REFERENCES agro_dealers(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Insert default categories
INSERT IGNORE INTO stock_categories (id, name, description) VALUES
(1, 'Seeds', 'Agricultural seeds for planting'),
(2, 'Fertilizers', 'Chemical and organic fertilizers'),
(3, 'Pesticides', 'Chemical pest control products'),
(4, 'Herbicides', 'Weed control chemicals'),
(5, 'Fungicides', 'Fungal disease control'),
(6, 'Insecticides', 'Insect control chemicals'),
(7, 'Equipment', 'Farming tools and equipment'),
(8, 'Animal Feed', 'Livestock feed and supplements'),
(9, 'Veterinary', 'Animal health products');

-- Insert some common brands
INSERT IGNORE INTO brands (id, name, description) VALUES
(1, 'Syngenta', 'Global agricultural company'),
(2, 'BASF', 'Chemical company'),
(3, 'Bayer', 'Agricultural products'),
(4, 'Monsanto', 'Seed and chemical company'),
(5, 'Yara', 'Fertilizer company'),
(6, 'Corteva', 'Agricultural science'),
(7, 'FMC', 'Chemical solutions'),
(8, 'UPL', 'Agro solutions'),
(9, 'Local Brands', 'Eswatini local products'),
(10, 'Generic', 'Unbranded products');
