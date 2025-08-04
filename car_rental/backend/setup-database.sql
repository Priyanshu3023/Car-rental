CREATE DATABASE IF NOT EXISTS autorent_pro_db_modified;
USE autorent_pro_db_modified;

CREATE TABLE IF NOT EXISTS cars (
    id INT PRIMARY KEY AUTO_INCREMENT,
    model VARCHAR(100) NOT NULL,
    type ENUM('economy', 'compact', 'suv', 'luxury') NOT NULL,
    price_per_day DECIMAL(10, 2) NOT NULL,
    available BOOLEAN DEFAULT TRUE,
    image VARCHAR(500) DEFAULT 'https://via.placeholder.com/300x200/6366f1/ffffff?text=Vehicle+Image',
    features JSON,
    year INT,
    color VARCHAR(50),
    fuel_type VARCHAR(50),
    license_plate VARCHAR(20) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    license_number VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_email (email)
);

CREATE TABLE IF NOT EXISTS bookings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    car_id INT NOT NULL,
    customer_id INT NOT NULL,
    pickup_date DATE NOT NULL,
    return_date DATE NOT NULL,
    days INT NOT NULL,
    total_cost DECIMAL(10, 2) NOT NULL,
    status ENUM('active', 'completed', 'cancelled') DEFAULT 'active',
    booking_date DATE NOT NULL,
    additional_charges DECIMAL(10, 2) DEFAULT 0,
    return_condition ENUM('excellent', 'good', 'fair', 'poor') NULL,
    return_notes TEXT NULL,
    actual_return_date DATE NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (car_id) REFERENCES cars(id),
    FOREIGN KEY (customer_id) REFERENCES customers(id),
    INDEX idx_status (status),
    INDEX idx_dates (pickup_date, return_date)
);

CREATE TABLE IF NOT EXISTS returns (
    id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT NOT NULL,
    return_date DATE NOT NULL,
    return_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    condition_rating ENUM('excellent', 'good', 'fair', 'poor') NOT NULL,
    notes TEXT,
    mileage INT,
    fuel_level INT,
    damages JSON,
    additional_charges DECIMAL(10, 2) DEFAULT 0,
    total_amount DECIMAL(10, 2) NOT NULL,
    processed_by VARCHAR(100) DEFAULT 'System',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (booking_id) REFERENCES bookings(id),
    INDEX idx_return_date (return_date)
);

-- Insert new unique car data with different names and images
INSERT INTO cars (model, type, price_per_day, available, image, features, year, color, fuel_type, license_plate) VALUES
('Nissan Altima Sport', 'economy', 38.00, TRUE, 'https://images.unsplash.com/photo-1552519507-da3b142c6e3d?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80', '["AC", "Automatic", "5 Seats", "Apple CarPlay", "Rear Camera"]', 2023, 'Pearl White', 'Gasoline', 'NAS-101'),
('Hyundai Elantra GT', 'compact', 35.00, TRUE, 'https://images.unsplash.com/photo-1583121274602-3e2820c69888?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80', '["AC", "Manual", "4 Seats", "Bluetooth", "Cruise Control"]', 2022, 'Cosmic Blue', 'Gasoline', 'HEG-102'),
('Jeep Grand Cherokee', 'suv', 95.00, FALSE, 'https://images.unsplash.com/photo-1544636331-e26879cd4d9b?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80', '["AC", "Automatic", "7 Seats", "4WD", "Panoramic Roof", "Premium Sound"]', 2024, 'Granite Crystal', 'Gasoline', 'JGC-103'),
('Audi A4 Premium', 'luxury', 155.00, TRUE, 'https://images.unsplash.com/photo-1555215695-3004980ad54e?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80', '["AC", "Automatic", "5 Seats", "Leather", "Bang & Olufsen Audio", "Virtual Cockpit", "Heated Seats"]', 2024, 'Glacier White', 'Gasoline', 'AA4-104'),
('GMC Yukon XL', 'suv', 105.00, TRUE, 'https://images.unsplash.com/photo-1609521263047-f8f205293f24?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80', '["AC", "Automatic", "8 Seats", "AWD", "Captain Chairs", "Rear Entertainment"]', 2023, 'Onyx Black', 'Gasoline', 'GYX-105'),
('Lexus ES 350', 'luxury', 175.00, TRUE, 'https://images.unsplash.com/photo-1563720223185-11003d516935?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80', '["AC", "Automatic", "5 Seats", "Premium Leather", "Mark Levinson Audio", "Ventilated Seats", "Wireless Charging"]', 2024, 'Atomic Silver', 'Gasoline', 'LES-106');

SELECT 'DriveEasy Rentals database setup completed successfully!' as message;