-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema lead_management_system
-- -----------------------------------------------------
DROP SCHEMA IF EXISTS `lead_management_system` ;

-- -----------------------------------------------------
-- Schema lead_management_system
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `lead_management_system` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `lead_management_system` ;

-- -----------------------------------------------------
-- Table `lead_management_system`.`leads`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `lead_management_system`.`leads` ;

CREATE TABLE IF NOT EXISTS `lead_management_system`.`leads` (
  `lead_id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(45) NOT NULL,
  `email` VARCHAR(45) NOT NULL,
  `phone` VARCHAR(30) NOT NULL,
  `source` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`lead_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 6
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

CREATE UNIQUE INDEX `email_UNIQUE` ON `lead_management_system`.`leads` (`email` ASC) VISIBLE;


-- -----------------------------------------------------
-- Table `lead_management_system`.`clients`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `lead_management_system`.`clients` ;

CREATE TABLE IF NOT EXISTS `lead_management_system`.`clients` (
  `client_id` INT NOT NULL AUTO_INCREMENT,
  `lead_id` INT NOT NULL,
  `registration_date` DATE NOT NULL,
  PRIMARY KEY (`client_id`),
  CONSTRAINT `lead_id`
    FOREIGN KEY (`lead_id`)
    REFERENCES `lead_management_system`.`leads` (`lead_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 4
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

CREATE INDEX `lead_id_idx` ON `lead_management_system`.`clients` (`lead_id` ASC) VISIBLE;


-- -----------------------------------------------------
-- Table `lead_management_system`.`services`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `lead_management_system`.`services` ;

CREATE TABLE IF NOT EXISTS `lead_management_system`.`services` (
  `service_id` INT NOT NULL AUTO_INCREMENT,
  `service_name` VARCHAR(45) NOT NULL,
  `description` TEXT NOT NULL,
  PRIMARY KEY (`service_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 6
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `lead_management_system`.`conversions`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `lead_management_system`.`conversions` ;

CREATE TABLE IF NOT EXISTS `lead_management_system`.`conversions` (
  `conversion_id` INT NOT NULL AUTO_INCREMENT,
  `lead_id` INT NOT NULL,
  `service_id` INT NOT NULL,
  `conversion_date` DATE NOT NULL,
  `status` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`conversion_id`),
  CONSTRAINT `conversion_lead_id`
    FOREIGN KEY (`lead_id`)
    REFERENCES `lead_management_system`.`leads` (`lead_id`),
  CONSTRAINT `service_id`
    FOREIGN KEY (`service_id`)
    REFERENCES `lead_management_system`.`services` (`service_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 6
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

CREATE INDEX `service_id_idx` ON `lead_management_system`.`conversions` (`service_id` ASC) VISIBLE;

CREATE INDEX `conversion_lead_id_idx` ON `lead_management_system`.`conversions` (`lead_id` ASC) VISIBLE;


-- -----------------------------------------------------
-- Table `lead_management_system`.`sales_representatives`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `lead_management_system`.`sales_representatives` ;

CREATE TABLE IF NOT EXISTS `lead_management_system`.`sales_representatives` (
  `sales_representative_id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(45) NOT NULL,
  `email` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`sales_representative_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 6
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

USE `lead_management_system` ;

-- -----------------------------------------------------
-- Placeholder table for view `lead_management_system`.`view_active_leads`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `lead_management_system`.`view_active_leads` (`name` INT, `email` INT, `source` INT);

-- -----------------------------------------------------
-- Placeholder table for view `lead_management_system`.`view_service_conversions`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `lead_management_system`.`view_service_conversions` (`service_name` INT, `number_of_conversions` INT);

-- -----------------------------------------------------
-- procedure add_new_lead
-- -----------------------------------------------------

USE `lead_management_system`;
DROP procedure IF EXISTS `lead_management_system`.`add_new_lead`;

DELIMITER $$
USE `lead_management_system`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `add_new_lead`(IN name VARCHAR(45), IN email VARCHAR(45), IN phone VARCHAR(45), IN source VARCHAR(45))
BEGIN
INSERT INTO leads (name, email, phone, source) VALUES (name, email, phone, source);
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure update_lead_status
-- -----------------------------------------------------

USE `lead_management_system`;
DROP procedure IF EXISTS `lead_management_system`.`update_lead_status`;

DELIMITER $$
USE `lead_management_system`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `update_lead_status`(IN lead_id INT, IN new_status VARCHAR(45))
BEGIN
UPDATE conversions SET status = new_status WHERE lead_id = lead_id;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- View `lead_management_system`.`view_active_leads`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `lead_management_system`.`view_active_leads`;
DROP VIEW IF EXISTS `lead_management_system`.`view_active_leads` ;
USE `lead_management_system`;
CREATE  OR REPLACE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `lead_management_system`.`view_active_leads` AS select `lead_management_system`.`leads`.`name` AS `name`,`lead_management_system`.`leads`.`email` AS `email`,`lead_management_system`.`leads`.`source` AS `source` from `lead_management_system`.`leads` where `lead_management_system`.`leads`.`lead_id` in (select `lead_management_system`.`clients`.`lead_id` from `lead_management_system`.`clients`) is false;

-- -----------------------------------------------------
-- View `lead_management_system`.`view_service_conversions`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `lead_management_system`.`view_service_conversions`;
DROP VIEW IF EXISTS `lead_management_system`.`view_service_conversions` ;
USE `lead_management_system`;
CREATE  OR REPLACE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `lead_management_system`.`view_service_conversions` AS select `lead_management_system`.`services`.`service_name` AS `service_name`,count(0) AS `number_of_conversions` from (`lead_management_system`.`services` join `lead_management_system`.`conversions` on((`lead_management_system`.`services`.`service_id` = `lead_management_system`.`conversions`.`service_id`))) group by `lead_management_system`.`services`.`service_name`;

SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
