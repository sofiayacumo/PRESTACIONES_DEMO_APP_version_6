ALTER TABLE `prestaciones`
ADD COLUMN `kilometraje_salida` INT NULL,
ADD COLUMN `combustible_salida` VARCHAR(50) NULL,
ADD COLUMN `rueda_auxilio_salida` BOOLEAN NULL,
ADD COLUMN `observaciones_salida` TEXT NULL,
ADD COLUMN `kilometraje_devolucion` INT NULL,
ADD COLUMN `combustible_devolucion` VARCHAR(50) NULL,
ADD COLUMN `rueda_auxilio_devolucion` BOOLEAN NULL,
ADD COLUMN `observaciones_devolucion` TEXT NULL;