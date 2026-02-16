create database real_estate_analytics;
use real_estate_analytics;

show tables;

SELECT * FROM nashville_housing LIMIT 10;
describe nashville_housing;

alter table nashville_housing
add SaleDateConverted DATE;

set sql_safe_updates=0;

update nashville_housing 
set saledateconverted = str_to_date(saledate,'%m/%d/%Y');

select * from nashville_housing ;

UPDATE nashville_housing a
JOIN nashville_housing b
  ON a.ParcelID = b.ParcelID
 AND a.UniqueID <> b.UniqueID
SET a.PropertyAddress = b.PropertyAddress
WHERE a.PropertyAddress IS NULL OR a.PropertyAddress = '';


select * from nashville_housing ;

ALTER TABLE nashville_housing
ADD PropertyStreet VARCHAR(255),
ADD PropertyCity VARCHAR(100);


UPDATE nashville_housing
SET PropertyStreet = SUBSTRING_INDEX(PropertyAddress, ',', 1),
    PropertyCity = TRIM(SUBSTRING_INDEX(PropertyAddress, ',', -1));

ALTER TABLE nashville_housing
ADD OwnerStreet VARCHAR(255),
ADD OwnerCity VARCHAR(100),
ADD OwnerState VARCHAR(50);

select * from nashville_housing;

UPDATE nashville_housing
SET OwnerStreet = SUBSTRING_INDEX(OwnerAddress, ',', 1),
    OwnerCity   = TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(OwnerAddress, ',', 2), ',', -1)),
    OwnerState  = TRIM(SUBSTRING_INDEX(OwnerAddress, ',', -1));
    
select * from nashville_housing;

UPDATE nashville_housing
SET SoldAsVacant =
    CASE
        WHEN SoldAsVacant = 'Y' THEN 'Yes'
        WHEN SoldAsVacant = 'N' THEN 'No'
        ELSE SoldAsVacant
    END;
    
select * from nashville_housing;

DELETE nh1
FROM nashville_housing nh1
INNER JOIN nashville_housing nh2
  ON nh1.ParcelID = nh2.ParcelID
 AND nh1.SalePrice = nh2.SalePrice
 AND nh1.SaleDate = nh2.SaleDate
 AND nh1.UniqueID > nh2.UniqueID;
 
 SELECT ParcelID, SalePrice, SaleDate, COUNT(*) AS cnt
FROM nashville_housing
GROUP BY ParcelID, SalePrice, SaleDate
HAVING cnt > 1;

select * from nashville_housing;

ALTER TABLE nashville_housing
DROP COLUMN PropertyAddress,
DROP COLUMN OwnerAddress;

select * from nashville_housing;

SELECT COUNT(*) AS total_rows FROM nashville_housing;

SELECT PropertyStreet, PropertyCity, OwnerStreet, OwnerCity, OwnerState, SaleDateConverted, SoldAsVacant
FROM nashville_housing
LIMIT 20;

-- Drop original column
ALTER TABLE nashville_housing
DROP COLUMN SaleDate;

-- Rename cleaned column
ALTER TABLE nashville_housing
CHANGE COLUMN SaleDateConverted SaleDate DATE;

select * from nashville_housing;

-- Check first 10 rows
SELECT * FROM nashville_housing LIMIT 10;

-- Check for remaining duplicates
SELECT ParcelID, SalePrice, SaleDate, COUNT(*) AS cnt
FROM nashville_housing
GROUP BY ParcelID, SalePrice, SaleDate
HAVING cnt > 1;

-- Check for missing values
SELECT 
    SUM(CASE WHEN SaleDate IS NULL THEN 1 ELSE 0 END) AS missing_dates,
    SUM(CASE WHEN PropertyStreet IS NULL OR PropertyStreet = '' THEN 1 ELSE 0 END) AS missing_property,
    SUM(CASE WHEN OwnerStreet IS NULL OR OwnerStreet = '' THEN 1 ELSE 0 END) AS missing_owner
FROM nashville_housing;






