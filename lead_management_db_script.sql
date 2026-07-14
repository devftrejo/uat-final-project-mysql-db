-- Drop schema:
DROP SCHEMA IF EXISTS `lead_management_system` ;

-- Create schema:
CREATE SCHEMA `lead_management_system` ;
USE `lead_management_system` ;

-- Create leads table:
DROP TABLE IF EXISTS `lead_management_system`.`leads` ;

CREATE TABLE `lead_management_system`.`leads` (
  `lead_id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(45) NOT NULL,
  `email` VARCHAR(45) NOT NULL,
  `phone` VARCHAR(30) NOT NULL,
  `source` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`lead_id`),
  UNIQUE INDEX `email_UNIQUE` (`email` ASC) VISIBLE);
  
-- Create clients table:
DROP TABLE IF EXISTS `lead_management_system`.`clients` ;

CREATE TABLE `lead_management_system`.`clients` (
  `client_id` INT NOT NULL AUTO_INCREMENT,
  `lead_id` INT NOT NULL,
  `registration_date` DATE NOT NULL,
  PRIMARY KEY (`client_id`),
  INDEX `lead_id_idx` (`lead_id` ASC) VISIBLE,
  CONSTRAINT `lead_id`
    FOREIGN KEY (`lead_id`)
    REFERENCES `lead_management_system`.`leads` (`lead_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);

-- Create services table:
DROP TABLE IF EXISTS `lead_management_system`.`services` ;

CREATE TABLE `lead_management_system`.`services` (
  `service_id` INT NOT NULL AUTO_INCREMENT,
  `service_name` VARCHAR(45) NOT NULL,
  `description` TEXT NOT NULL,
  PRIMARY KEY (`service_id`));
  
-- Create conversions table:
DROP TABLE IF EXISTS `lead_management_system`.`conversions` ;

CREATE TABLE `lead_management_system`.`conversions` (
  `conversion_id` INT NOT NULL AUTO_INCREMENT,
  `lead_id` INT NOT NULL,
  `service_id` INT NOT NULL,
  `conversion_date` DATE NOT NULL,
  `status` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`conversion_id`),
  INDEX `service_id_idx` (`service_id` ASC) VISIBLE,
  INDEX `conversion_lead_id_idx` (`lead_id` ASC) VISIBLE,
  CONSTRAINT `conversion_lead_id`
    FOREIGN KEY (`lead_id`)
    REFERENCES `lead_management_system`.`leads` (`lead_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `service_id`
    FOREIGN KEY (`service_id`)
    REFERENCES `lead_management_system`.`services` (`service_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);
    
-- Create sales_representatives table:
DROP TABLE IF EXISTS `lead_management_system`.`sales_representatives` ;

CREATE TABLE `lead_management_system`.`sales_representatives` (
  `sales_representative_id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(45) NOT NULL,
  `email` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`sales_representative_id`));
  
-- Create views:
DROP TABLE IF EXISTS `lead_management_system`.`view_active_leads`;
DROP VIEW IF EXISTS `lead_management_system`.`view_active_leads` ;
USE `lead_management_system`;

CREATE  OR REPLACE VIEW `view_active_leads` AS
SELECT name, email, source
FROM leads
WHERE lead_id NOT IN (SELECT lead_id FROM clients);

DROP TABLE IF EXISTS `lead_management_system`.`view_service_conversions`;
DROP VIEW IF EXISTS `lead_management_system`.`view_service_conversions` ;
USE `lead_management_system`;

CREATE  OR REPLACE VIEW `view_service_conversions` AS
SELECT service_name, COUNT(*) AS number_of_conversions
FROM services
JOIN conversions ON services.service_id = conversions.service_id
GROUP BY service_name;

-- Create stored procedures:
USE `lead_management_system`;
DROP procedure IF EXISTS `add_new_lead`;

DELIMITER $$
USE `lead_management_system`$$
CREATE PROCEDURE add_new_lead(IN name VARCHAR(45), IN email VARCHAR(45), IN phone VARCHAR(45), IN source VARCHAR(45))
BEGIN
INSERT INTO leads (name, email, phone, source) VALUES (name, email, phone, source);
END$$

DELIMITER ;

USE `lead_management_system`;
DROP procedure IF EXISTS `update_lead_status`;

DELIMITER $$
USE `lead_management_system`$$
CREATE PROCEDURE update_lead_status(IN lead_id INT, IN new_status VARCHAR(45))
BEGIN
UPDATE conversions SET status = new_status WHERE lead_id = lead_id;
END$$

DELIMITER ;
