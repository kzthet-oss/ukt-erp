-- Seed Data for UKT ERP
-- Initial data for development and testing

-- Roles
INSERT INTO roles (name, description) VALUES
('Admin', 'Full system access'),
('Manager', 'Branch manager access'),
('Sales', 'Sales staff access'),
('Driver', 'Delivery driver access'),
('Warehouse', 'Warehouse staff access')
ON CONFLICT (name) DO NOTHING;

-- Admin User (password: admin123)
INSERT INTO users (username, email, password_hash, full_name, role_id) VALUES
('admin', 'admin@ukt-erp.com', '$2a$10$rXqvqxK9yZYZ8lQqHxH3BuH8vqVqT7K9H8vqVqT7K9H8vqVqT7K9H', 'System Admin', 1)
ON CONFLICT (username) DO NOTHING;

-- Categories
INSERT INTO categories (name, description) VALUES
('Grocery', 'Grocery items'),
('Beverages', 'Drinks and beverages'),
('Snacks', 'Snacks and confectionery'),
('Household', 'Household items'),
('Personal Care', 'Personal care products')
ON CONFLICT DO NOTHING;

-- Brands
INSERT INTO brands (name) VALUES
('Generic Brand'),
('Premium Brand'),
('Local Brand')
ON CONFLICT DO NOTHING;

-- Sample Products
INSERT INTO products (sku, name, category_id, brand_id, unit, price, cost, stock_quantity, min_stock) VALUES
('SKU001', 'Rice 5kg', 1, 1, 'bag', 8000, 6500, 100, 20),
('SKU002', 'Cooking Oil 1L', 1, 1, 'bottle', 3500, 2800, 80, 15),
('SKU003', 'Pepsi 1.5L', 2, 2, 'bottle', 1500, 1200, 200, 50),
('SKU004', 'Coca Cola 1.5L', 2, 2, 'bottle', 1500, 1200, 200, 50),
('SKU005', 'Instant Noodles', 3, 1, 'pack', 500, 350, 500, 100)
ON CONFLICT (sku) DO NOTHING;

-- Customer Groups
INSERT INTO customer_groups (name, discount_percentage) VALUES
('Regular', 0),
('Wholesale', 5),
('VIP', 10)
ON CONFLICT DO NOTHING;

-- Sample Customers
INSERT INTO customers (name, phone, address, city, customer_group_id) VALUES
('Aung Aung Shop', '09123456789', 'No.123, Main Road', 'Yangon', 2),
('Kyaw Kyaw Store', '09987654321', 'No.456, Market Street', 'Mandalay', 2),
('Ma Ma Shop', '09111222333', 'No.789, Center Road', 'Yangon', 1)
ON CONFLICT DO NOTHING;

-- Suppliers
INSERT INTO suppliers (name, phone, address, city) VALUES
('ACK Trading Co.', '09555666777', 'Industrial Zone A', 'Yangon'),
('Myanmar Wholesale', '09444555666', 'Trading Center', 'Mandalay')
ON CONFLICT DO NOTHING;

-- Drivers
INSERT INTO drivers (name, phone, license_number) VALUES
('Ko Mg Mg', '09111111111', 'DL-12345'),
('Ko Win', '09222222222', 'DL-67890')
ON CONFLICT DO NOTHING;

-- Vehicles
INSERT INTO vehicles (vehicle_number, type, capacity) VALUES
('VAN-001', 'Van', 1000),
('VAN-002', 'Van', 1000),
('TRUCK-001', 'Truck', 3000)
ON CONFLICT (vehicle_number) DO NOTHING;

-- Expense Categories
INSERT INTO expense_categories (name, description) VALUES
('Fuel', 'Vehicle fuel expenses'),
('Maintenance', 'Vehicle maintenance'),
('Salary', 'Staff salaries'),
('Utilities', 'Utilities and bills'),
('Other', 'Miscellaneous expenses')
ON CONFLICT DO NOTHING;

-- Payment Accounts
INSERT INTO payment_accounts (account_name, account_type, balance) VALUES
('Cash', 'Cash', 1000000),
('Bank - KBZ', 'Bank', 5000000),
('Bank - AYA', 'Bank', 3000000)
ON CONFLICT DO NOTHING;
