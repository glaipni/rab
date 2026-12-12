DROP DATABASE IF EXISTS "a.mayer";
CREATE DATABASE "a.mayer" WITH ENCODING 'UTF8';
\c "a.mayer"
CREATE EXTENSION IF NOT EXISTS btree_gist;CREATE SEQUENCE clients_client_id_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE cars_car_id_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE rentals_rental_id_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE extra_options_option_id_seq START WITH 1 INCREMENT BY 1;
CREATE TABLE clients (
	client_id INTEGER NOT NULL DEFAULT nextval('clients_client_id_seq'),
	full_name VARCHAR(100) NOT NULL,
 	driver_license VARCHAR(20) NOT NULL,
    	phone VARCHAR(20) NOT NULL,
    	email VARCHAR(100) NOT NULL,
    	birth_date DATE NOT NULL
);
CREATE TABLE cars (
	car_id INTEGER NOT NULL DEFAULT nextval('cars_car_id_seq'),
	brand VARCHAR(50) NOT NULL,
	model VARCHAR(50) NOT NULL,
	license_plate VARCHAR(15) NOT NULL,
	manufacture_year SMALLINT NOT NULL,
	daily_rate NUMERIC(8,2) NOT NULL,
	car_class VARCHAR(20) NOT NULL
);
CREATE TABLE rentals (
	rental_id INTEGER NOT NULL DEFAULT nextval('rentals_rental_id_seq'),
	client_id INTEGER NOT NULL,
	car_id INTEGER NOT NULL,
	rental_period TSRANGE NOT NULL,
	status VARCHAR(20) NOT NULL,
	pickup_mileage INTEGER NOT NULL
);
CREATE TABLE extra_options(
	option_id INTEGER NOT NULL DEFAULT nextval('extra_options_option_id_seq'),
	option_name VARCHAR(80) NOT NULL,
	daily_price NUMERIC(8,2) NOT NULL
);
CREATE TABLE rental_options(
	rental_id INTEGER NOT NULL,
	option_id INTEGER NOT NULL,
	quantity SMALLINT NOT NULL
);
INSERT INTO clients (client_id, full_name, driver_license, phone, email, birth_date) VALUES
   	(1, 'Artem Mayer', '7701123456', '+79161110001', 'a.mayer@example.com', '1998-04-12'),
    	(2, 'Elena Sokolova', '7701234567', '+79161110002', 'e.sokolova@example.com', '1992-07-23'),
   	(3, 'Dmitry Volkov', '7701345678', '+79161110003', 'd.volkov@example.com', '1987-11-05'),
   	(4, 'Anna Morozova', '7701456789', '+79161110004', 'a.morozova@example.com', '1999-02-18'),
	(5, 'Sergey Kuznetsov', '7701567890', '+79161110005', 's.kuznetsov@example.com', '1984-09-30'),
    	(6, 'Olga Lebedeva', '7701678901', '+79161110006', 'o.lebedeva@example.com', '1996-06-14'),
    	(7, 'Maxim Petrov', '7701789012', '+79161110007', 'm.petrov@example.com', '1991-03-27'),
    	(8, 'Natalia Orlova', '7701890123', '+79161110008', 'n.orlova@example.com', '1989-12-09'),
    	(9, 'Igor Smirnov', '7701901234', '+79161110009', 'i.smirnov@example.com', '1995-08-21'),
    	(10, 'Maria Kozlova', '7702012345', '+79161110010', 'm.kozlova@example.com', '2000-01-11'),
    	(11, 'Alexey Novikov', '7702123456', '+79161110011', 'a.novikov@example.com', '1986-05-03'),
    	(12, 'Victoria Pavlova', '7702234567', '+79161110012', 'v.pavlova@example.com', '1997-10-16'),
    	(13, 'Andrey Popov', '7702345678', '+79161110013', 'a.popov@example.com', '1982-04-28'),
    	(14, 'Ekaterina Fedorova', '7702456789', '+79161110014', 'e.fedorova@example.com', '1993-11-19'),
  	(15, 'Roman Mikhailov', '7702567890', '+79161110015', 'r.mikhailov@example.com', '1990-07-07'),
    	(16, 'Daria Egorova', '7702678901', '+79161110016', 'd.egorova@example.com', '2001-03-25');
INSERT INTO cars (car_id, brand, model, license_plate, manufacture_year, daily_rate, car_class) VALUES
    	(1, 'Toyota', 'Camry', 'A101AA77', 2022, 4800.00, 'business'),
   	(2, 'Toyota', 'Corolla', 'A102AA77', 2021, 3200.00, 'comfort'),
    	(3, 'Toyota', 'RAV4', 'A103AA77', 2023, 5500.00, 'suv'),
   	(4, 'Hyundai', 'Solaris', 'B201BB77', 2020, 2400.00, 'economy'),
   	(5, 'Hyundai', 'Elantra', 'B202BB77', 2022, 3400.00, 'comfort'),
   	(6, 'Hyundai', 'Tucson', 'B203BB77', 2023, 5200.00, 'suv'),
   	(7, 'Kia', 'Rio', 'C301CC77', 2021, 2500.00, 'economy'),
    	(8, 'Kia', 'K5', 'C302CC77', 2023, 4600.00, 'business'),
    	(9, 'Kia', 'Sportage', 'C303CC77', 2022, 5100.00, 'suv'),
    	(10, 'Volkswagen', 'Polo', 'E401EE77', 2019, 2300.00, 'economy'),
    	(11, 'Volkswagen', 'Tiguan', 'E402EE77', 2021, 5000.00, 'suv'),
    	(12, 'Skoda', 'Octavia', 'K501KK77', 2022, 3600.00, 'comfort'),
    	(13, 'BMW', '320i', 'M601MM77', 2023, 7200.00, 'business'),
    	(14, 'BMW', 'X5', 'M602MM77', 2024, 9800.00, 'suv'),
    	(15, 'Mercedes', 'E200', 'O701OO77', 2023, 8500.00, 'business'),
    	(16, 'Renault', 'Logan', 'P801PP77', 2018, 2100.00, 'economy');
INSERT INTO rentals (rental_id, client_id, car_id, rental_period, status, pickup_mileage) VALUES
    	(1, 1, 1, '[2025-02-01 10:00:00, 2025-02-05 10:00:00)', 'completed', 24500),
    	(2, 2, 2, '[2025-02-10 09:00:00, 2025-02-13 09:00:00)', 'completed', 38100),
    	(3, 3, 3, '[2025-03-01 12:00:00, 2025-03-06 12:00:00)', 'completed', 15200),
    	(4, 4, 1, '[2025-03-10 10:00:00, 2025-03-12 10:00:00)', 'completed', 25100),
    	(5, 5, 4, '[2025-02-15 08:00:00, 2025-02-18 08:00:00)', 'completed', 62300),
    	(6, 6, 5, '[2025-03-05 11:00:00, 2025-03-10 11:00:00)', 'completed', 29400),
    	(7, 7, 6, '[2025-04-01 10:00:00, 2025-04-04 10:00:00)', 'completed', 18700),
    	(8, 8, 5, '[2025-04-12 09:00:00, 2025-04-16 09:00:00)', 'completed', 30200),
    	(9, 9, 7, '[2025-03-18 14:00:00, 2025-03-21 14:00:00)', 'completed', 45000),
    	(10, 10, 8, '[2025-04-20 10:00:00, 2025-04-25 10:00:00)', 'completed', 14300),
    	(11, 11, 9, '[2025-05-01 10:00:00, 2025-05-07 10:00:00)', 'completed', 31000),
    	(12, 12, 12, '[2025-05-10 09:00:00, 2025-05-14 09:00:00)', 'completed', 27800),
    	(13, 1, 13, '[2025-05-15 10:00:00, 2025-05-20 10:00:00)', 'completed', 11200),
    	(14, 3, 14, '[2025-06-01 12:00:00, 2025-06-08 12:00:00)', 'completed', 8400),
    	(15, 5, 15, '[2025-06-10 10:00:00, 2025-06-15 10:00:00)', 'completed', 16900),
    	(16, 13, 10, '[2025-06-18 09:00:00, 2025-06-21 09:00:00)', 'cancelled', 74200),
    	(17, 14, 10, '[2025-06-19 09:00:00, 2025-06-22 09:00:00)', 'completed', 74200),
    	(18, 2, 11, '[2026-12-10 10:00:00, 2026-12-15 10:00:00)', 'active', 41500),
    	(19, 15, 2, '[2026-12-11 09:00:00, 2026-12-14 09:00:00)', 'active', 42800),
    	(20, 4, 8, '[2026-12-10 12:00:00, 2026-12-16 12:00:00)', 'active', 19600);
INSERT INTO extra_options (option_id, option_name, daily_price) VALUES
    	(1, 'Child Safety Seat', 350.00),
    	(2, 'GPS Navigator', 250.00),
    	(3, 'Full Casco Insurance', 900.00),
    	(4, 'Additional Driver', 400.00),
    	(5, 'Wi-Fi Router', 300.00),
    	(6, 'Roof Cargo Box', 600.00),
    	(7, 'Snow Chains', 200.00),
    	(8, 'Airport Delivery', 1200.00),
    	(9, 'Phone Mount and Charger', 100.00),
    	(10, 'Roadside Assistance Plus', 450.00);
INSERT INTO rental_options (rental_id, option_id, quantity) VALUES
    	(1, 3, 1),
    	(1, 2, 1),
    	(2, 1, 1),
    	(3, 3, 1),
    	(3, 6, 1),
    	(4, 9, 1),
   	(5, 2, 1),
    	(6, 1, 2),
    	(6, 5, 1),
    	(7, 3, 1),
    	(8, 4, 1),
    	(10, 3, 1),
    	(10, 8, 1),
    	(11, 6, 1),
    	(11, 10, 1),
    	(13, 3, 1),
    	(13, 8, 1),
    	(14, 3, 1),
    	(14, 4, 1),
    	(15, 3, 1),
    	(18, 1, 1),
    	(19, 9, 1);
SELECT setval('clients_client_id_seq', (SELECT MAX(client_id) FROM clients));
SELECT setval('cars_car_id_seq', (SELECT MAX(car_id) FROM cars));
SELECT setval('rentals_rental_id_seq', (SELECT MAX(rental_id) FROM rentals));
SELECT setval('extra_options_option_id_seq', (SELECT MAX(option_id) FROM extra_options));
ALTER TABLE clients
    ADD CONSTRAINT pk_clients PRIMARY KEY (client_id),
    ADD CONSTRAINT uq_clients_driver_license UNIQUE (driver_license),
    ADD CONSTRAINT uq_clients_phone UNIQUE (phone),
    ADD CONSTRAINT uq_clients_email UNIQUE (email),
    ADD CONSTRAINT chk_clients_adult CHECK (birth_date <= CURRENT_DATE - INTERVAL '18 years');
CREATE INDEX idx_clients_birth_date ON clients (birth_date);
ALTER TABLE cars
    ADD CONSTRAINT pk_cars PRIMARY KEY (car_id),
    ADD CONSTRAINT uq_cars_license_plate UNIQUE (license_plate),
    ADD CONSTRAINT chk_cars_year CHECK (manufacture_year BETWEEN 2010 AND 2026),
    ADD CONSTRAINT chk_cars_daily_rate CHECK (daily_rate > 0),
    ADD CONSTRAINT chk_cars_class CHECK (car_class IN ('economy', 'comfort', 'business', 'suv'));
CREATE INDEX idx_cars_class_rate ON cars (car_class, daily_rate);
CREATE INDEX idx_cars_brand_year ON cars (brand, manufacture_year);
ALTER TABLE extra_options
    ADD CONSTRAINT pk_extra_options PRIMARY KEY (option_id),
    ADD CONSTRAINT uq_extra_options_name UNIQUE (option_name),
    ADD CONSTRAINT chk_extra_options_price CHECK (daily_price >= 0);
ALTER TABLE rentals
    ADD CONSTRAINT pk_rentals PRIMARY KEY (rental_id),
    ADD CONSTRAINT fk_rentals_client FOREIGN KEY (client_id)
        REFERENCES clients (client_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    ADD CONSTRAINT fk_rentals_car FOREIGN KEY (car_id)
        REFERENCES cars (car_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    ADD CONSTRAINT chk_rentals_period CHECK (NOT isempty(rental_period) AND lower(rental_period) < upper(rental_period)),
    ADD CONSTRAINT chk_rentals_status CHECK (status IN ('active', 'completed', 'cancelled')),
    ADD CONSTRAINT chk_rentals_mileage CHECK (pickup_mileage >= 0),
    ADD CONSTRAINT excl_rentals_no_overlap EXCLUDE USING gist (
        car_id WITH =,
        rental_period WITH &&
    ) WHERE (status <> 'cancelled');

CREATE INDEX idx_rentals_status ON rentals (status);
CREATE INDEX idx_rentals_client_id ON rentals (client_id);
CREATE INDEX idx_rentals_car_id ON rentals (car_id);
ALTER TABLE rental_options
    ADD CONSTRAINT pk_rental_options PRIMARY KEY (rental_id, option_id),
    ADD CONSTRAINT fk_rental_options_rental FOREIGN KEY (rental_id)
        REFERENCES rentals (rental_id) ON DELETE CASCADE ON UPDATE CASCADE,
    ADD CONSTRAINT fk_rental_options_option FOREIGN KEY (option_id)
        REFERENCES extra_options (option_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    ADD CONSTRAINT chk_rental_options_qty CHECK (quantity > 0);
CREATE INDEX idx_rental_options_option_id ON rental_options (option_id);
CREATE VIEW v_rental_details AS
SELECT
    r.rental_id,
    c.full_name AS client_name,
    car.brand || ' ' || car.model AS car_name,
    car.car_class,
    lower(r.rental_period) AS start_time,
    upper(r.rental_period) AS end_time,
    GREATEST(1, CEIL(EXTRACT(EPOCH FROM (upper(r.rental_period) - lower(r.rental_period))) / 86400.0))::INT AS rental_days,
    r.status
FROM rentals r
JOIN clients c ON r.client_id = c.client_id
JOIN cars car ON r.car_id = car.car_id;