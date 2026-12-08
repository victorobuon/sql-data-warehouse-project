---CREATE DATABASE--
script change
  this script creates new database 'databasewarehouse'afterchecking if it already exists
  if database exists its dropped and recreated,additionally the script set up three schemas;bronze,gold and silver

  warning;
running this script will drop entire 'datawarehouse'if database exists
  all data in database will be permanently erased proceed with caution and ensure they are backed up.
USE master;
GO
-- Drop existing database if it exists
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'databasewarahouse')
BEGIN
    ALTER DATABASE databasewarahouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE databasewarahouse;
END;
-- Create and switch to new database
CREATE DATABASE databasewarahouse;
GO

USE databasewarahouse;
GO

-- Creating schema--
CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO
