-- Creating a table and adding fields
create table manufacturer (
car_id INT PRIMARY KEY,
car_name VARCHAR (50) NOT NULL,
car_models VARCHAR (50) NOT NULL,
vehicle_type VARCHAR (50) NOT NULL);

-- Adding a column
ALTER TABLE manufacturer
ADD COLUMN fuel_capacity DECIMAL (10,2);

ALTER TABLE manufacturer
ADD COLUMN fuel INT NOT NULL

-- Changin names
ALTER TABLE manufacturer
CHANGE fuel fuel_efficiency INT NOT NULL

ALTER TABLE manufacturer
DROP PRIMARY KEY

ALTER TABLE manufacturer
ADD PRIMARY KEY(car_id);

ALTER TABLE manufacturer
MODIFY COLUMN carsales_id VARCHAR(100)

ALTER TABLE manufacturer
MODIFY COLUMN carsales_id INT NOT NULL;

CREATE TABLE sales (
sales_id INT PRIMARY KEY NOT NULL,
carsales_id INT NOT NULL,
sales DECIMAL(10,2) NOT NULL,
vehicle_type VARCHAR(100) NOT NULL,
FOREIGN KEY (carsales_id) REFERENCES manufacturer(car_id));

SELECT *
FROM sales;

ALTER TABLE manufacturer
ADD CONSTRAINT fk_manufacturer 
foreign key (car_id) references sales(carsales_id);

insert into manufacturer  (car_id, car_name, car_models, vehicle_type, fuel_capacity, fuel_efficiency, carsales_id)
values 
(1001, 'Acura', 'Integra', 'Passenger', 13.2, 28, 20101),
(1002, 'Acura', 'Tl', 'Car', 17.2, 28, 20102),
(1003, 'Acura', 'Cl', 'Passenger', 17.2, 26, 20102);

alter table manufacturer
drop foreign key fk_manufacturer;

SELECT *
FROM manufacturer;

insert into car_specs (car_id, engine_size, horsepower, wheelbase, width, length, power_perf_factor, curb_weight)
values
(1101, 1.8, 140, 101.2, 67.3, 172.4, 58.28, 2.64),
(1102, 3.2, 225, 108.1, 70.3, 192.9, 98.37, 3.52),
(1103, 2.5, 125, 100.5, 65.5, 162.5, 80.33, 3.45);

alter table car_specs
drop foreign key fk_car_specs;

SELECT *
FROM car_specs;













