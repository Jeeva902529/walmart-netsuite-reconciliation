-- ============================================================================
-- Walmart Marketplace vs. NetSuite Reconciliation Database Schema
-- Structure-only export (zero client data).
-- ============================================================================

CREATE DATABASE IF NOT EXISTS `walmart_reconciliation`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_general_ci;

USE `walmart_reconciliation`;
/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
DROP TABLE IF EXISTS `cash_refund`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cash_refund` (
  `orderid` varchar(500) NOT NULL DEFAULT '',
  `internalid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `cash_sale`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cash_sale` (
  `orderid` varchar(500) NOT NULL DEFAULT '',
  `internalid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `credit_memo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `credit_memo` (
  `orderid` varchar(500) NOT NULL DEFAULT '',
  `internalid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `invoice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `invoice` (
  `orderid` varchar(500) NOT NULL DEFAULT '',
  `internalid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `invoice_missing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `invoice_missing` (
  `orderid` varchar(500) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `netsuite_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `netsuite_report` (
  `internal_id` bigint(20) unsigned NOT NULL,
  `type` varchar(50) NOT NULL,
  `netsuite_connector_storefront_order_number` varchar(50) NOT NULL,
  KEY `idx_internal_id` (`internal_id`),
  KEY `idx_order_number` (`netsuite_connector_storefront_order_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ns-mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ns-mapping` (
  `Internal_ID` text DEFAULT NULL,
  `CA_Market_place_ID` text DEFAULT NULL,
  `Date` text DEFAULT NULL,
  `Location` text DEFAULT NULL,
  `Department` text DEFAULT NULL,
  `Type` text DEFAULT NULL,
  `Name` text DEFAULT NULL,
  `Item` text DEFAULT NULL,
  `Amount` text DEFAULT NULL,
  `Quantity` text DEFAULT NULL,
  `Amount__Tax_` text DEFAULT NULL,
  `NetSuite_Connector_Storefront_Order_Number` text DEFAULT NULL,
  `Memo__Main_` text DEFAULT NULL,
  `Amount__Gross_` text DEFAULT NULL,
  `Amount__Net_` text DEFAULT NULL,
  `Amount__Credit_` text DEFAULT NULL,
  `Amount__Debit_` text DEFAULT NULL,
  `Memo` text DEFAULT NULL,
  `Settlement_ID` text DEFAULT NULL,
  `Amount__Shipping_` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ns-report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ns-report` (
  `Internal_ID` text DEFAULT NULL,
  `CA_Market_place_ID` text DEFAULT NULL,
  `Date` text DEFAULT NULL,
  `Location` text DEFAULT NULL,
  `Department` text DEFAULT NULL,
  `Type` text DEFAULT NULL,
  `Name` text DEFAULT NULL,
  `Item` text DEFAULT NULL,
  `Amount` text DEFAULT NULL,
  `Quantity` text DEFAULT NULL,
  `Amount__Tax_` text DEFAULT NULL,
  `NetSuite_Connector_Storefront_Order_Number` text DEFAULT NULL,
  `Memo__Main_` text DEFAULT NULL,
  `Amount__Gross_` text DEFAULT NULL,
  `Amount__Net_` text DEFAULT NULL,
  `Amount__Credit_` text DEFAULT NULL,
  `Amount__Debit_` text DEFAULT NULL,
  `Memo` text DEFAULT NULL,
  `Settlement_ID` text DEFAULT NULL,
  `Amount__Shipping_` text DEFAULT NULL,
  `Ship_Charge` text DEFAULT NULL,
  `Status` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ns_amt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ns_amt` (
  `orderid` varchar(50) DEFAULT NULL,
  `amount` varchar(50) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ns_import`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ns_import` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `entity` varchar(200) DEFAULT NULL,
  `account` varchar(200) DEFAULT NULL,
  `subsidiary` varchar(150) DEFAULT NULL,
  `department` varchar(150) DEFAULT NULL,
  `class` varchar(150) DEFAULT NULL,
  `location` varchar(200) DEFAULT NULL,
  `memo` text DEFAULT NULL,
  `date` date DEFAULT NULL,
  `entity_discount` varchar(100) DEFAULT NULL,
  `amount_debit` decimal(15,2) DEFAULT NULL,
  `amount_credit` decimal(15,2) DEFAULT NULL,
  `currency` varchar(50) DEFAULT NULL,
  `exchange_rate` decimal(10,5) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ns_sku`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ns_sku` (
  `wsku` varchar(50) DEFAULT '0',
  `nssku` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `principal_id`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `principal_id` (
  `orderid` varchar(500) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `refund_difference`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `refund_difference` (
  `orderid` varchar(100) DEFAULT NULL,
  `ns_amount` decimal(18,2) DEFAULT NULL,
  `wa_amount` decimal(18,2) DEFAULT NULL,
  `difference` decimal(18,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `report_maker`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `report_maker` (
  `r1` varchar(50) NOT NULL DEFAULT '0',
  `r2` varchar(50) DEFAULT NULL,
  `r3` decimal(20,6) DEFAULT NULL,
  `map` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `report_maker_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `report_maker_mapping` (
  `wa` varchar(50) DEFAULT NULL,
  `ns` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `report_maker_wa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `report_maker_wa` (
  `w1` varchar(50) DEFAULT NULL,
  `amount` decimal(20,6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `sale_difference`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sale_difference` (
  `orderid` varchar(100) DEFAULT NULL,
  `ns_amount` decimal(18,2) DEFAULT NULL,
  `wa_amount` decimal(18,2) DEFAULT NULL,
  `difference` decimal(18,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `sku`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sku` (
  `MSKU` varchar(500) NOT NULL DEFAULT '',
  `Item` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `toimport`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `toimport` (
  `orderid` varchar(100) DEFAULT NULL,
  `date` varchar(100) DEFAULT NULL,
  `Partner Item Id` varchar(100) DEFAULT NULL,
  `Ship Qty` varchar(100) DEFAULT NULL,
  `Amount` varchar(100) DEFAULT NULL,
  `Amount Type` varchar(100) DEFAULT NULL,
  `internalid` varchar(50) DEFAULT NULL,
  `Settlement-id` varchar(100) DEFAULT NULL,
  KEY `orderid` (`orderid`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `toimportinv`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `toimportinv` (
  `Transaction Posted Timestamp` varchar(100) DEFAULT NULL,
  `Customer Order #` varchar(100) DEFAULT NULL,
  `Purchase Order #` varchar(100) DEFAULT NULL,
  `Partner Item Id` varchar(100) DEFAULT NULL,
  `Ship Qty` varchar(100) DEFAULT NULL,
  `Amount` float DEFAULT NULL,
  `Fulfillment Type` varchar(100) DEFAULT NULL,
  `customer` varchar(1000) DEFAULT NULL,
  `Department` varchar(100) DEFAULT NULL,
  `Location` varchar(100) DEFAULT NULL,
  `Settlement-id` varchar(100) DEFAULT NULL,
  `External-ID` varchar(100) DEFAULT NULL,
  KEY `orderid` (`Purchase Order #`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `toimportinv_positive`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `toimportinv_positive` (
  `Transaction Posted Timestamp` varchar(100) DEFAULT NULL,
  `Customer Order #` varchar(100) DEFAULT NULL,
  `Purchase Order #` varchar(100) DEFAULT NULL,
  `Partner Item Id` varchar(100) DEFAULT NULL,
  `Ship Qty` varchar(100) DEFAULT NULL,
  `Amount` varchar(100) DEFAULT NULL,
  `Fulfillment Type` varchar(100) DEFAULT NULL,
  `customer` varchar(1000) DEFAULT NULL,
  `Department` varchar(100) DEFAULT NULL,
  `Location` varchar(100) DEFAULT NULL,
  `Settlement-id` varchar(100) DEFAULT NULL,
  `External-ID` varchar(100) DEFAULT NULL,
  KEY `orderid` (`Purchase Order #`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `toimportinv_positive_nonitemlvl`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `toimportinv_positive_nonitemlvl` (
  `Transaction Posted Timestamp` varchar(100) DEFAULT NULL,
  `Customer Order #` varchar(100) DEFAULT NULL,
  `Purchase Order #` varchar(100) DEFAULT NULL,
  `Partner Item Id` varchar(100) DEFAULT NULL,
  `Ship Qty` varchar(100) DEFAULT NULL,
  `Amount` varchar(100) DEFAULT NULL,
  `Fulfillment Type` varchar(100) DEFAULT NULL,
  `customer` varchar(1000) DEFAULT NULL,
  `Department` varchar(100) DEFAULT NULL,
  `Location` varchar(100) DEFAULT NULL,
  `Settlement-id` varchar(100) DEFAULT NULL,
  `External-ID` varchar(100) DEFAULT NULL,
  KEY `orderid` (`Purchase Order #`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `toimportinv_positive_nonitemlvlpos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `toimportinv_positive_nonitemlvlpos` (
  `Transaction Posted Timestamp` varchar(100) DEFAULT NULL,
  `Customer Order #` varchar(100) DEFAULT NULL,
  `Purchase Order #` varchar(100) DEFAULT NULL,
  `Partner Item Id` varchar(100) DEFAULT NULL,
  `Ship Qty` varchar(100) DEFAULT NULL,
  `Amount` varchar(100) DEFAULT NULL,
  `Fulfillment Type` varchar(100) DEFAULT NULL,
  `customer` varchar(1000) DEFAULT NULL,
  `Department` varchar(100) DEFAULT NULL,
  `Location` varchar(100) DEFAULT NULL,
  `Settlement-id` varchar(100) DEFAULT NULL,
  `External-ID` varchar(100) DEFAULT NULL,
  KEY `orderid` (`Purchase Order #`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `walmart_amt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `walmart_amt` (
  `orderid` varchar(50) DEFAULT NULL,
  `amount` varchar(50) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `walmart_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `walmart_report` (
  `Period_Start_Date` text DEFAULT NULL,
  `Period_End_Date` text DEFAULT NULL,
  `Total_Payable` text DEFAULT NULL,
  `Currency` text DEFAULT NULL,
  `Transaction_Key` text DEFAULT NULL,
  `Transaction_Posted_Timestamp` text DEFAULT NULL,
  `Transaction_Type` text DEFAULT NULL,
  `Transaction_Description` text DEFAULT NULL,
  `Customer_Order__` text DEFAULT NULL,
  `Customer_Order_line__` text DEFAULT NULL,
  `Purchase_Order__` text DEFAULT NULL,
  `Purchase_Order_line__` text DEFAULT NULL,
  `Amount` text DEFAULT NULL,
  `Amount_Type` text DEFAULT NULL,
  `Ship_Qty` text DEFAULT NULL,
  `Commission_Rate` text DEFAULT NULL,
  `Base_Commission_Rate` text DEFAULT NULL,
  `Transaction_Reason_Description` text DEFAULT NULL,
  `Partner_Item_Id` text DEFAULT NULL,
  `Partner_GTIN` text DEFAULT NULL,
  `Partner_Item_Name` text DEFAULT NULL,
  `Product_Tax_Code` text DEFAULT NULL,
  `Ship_to_State` text DEFAULT NULL,
  `Ship_to_City` text DEFAULT NULL,
  `Ship_to_Zipcode` text DEFAULT NULL,
  `Contract_Category` text DEFAULT NULL,
  `Product_Type` text DEFAULT NULL,
  `Commission_Rule` text DEFAULT NULL,
  `Shipping_Method` text DEFAULT NULL,
  `Fulfillment_Type` text DEFAULT NULL,
  `Fulfillment_Details` text DEFAULT NULL,
  `Original_Commission` text DEFAULT NULL,
  `Commission_Incentive_Program` text DEFAULT NULL,
  `Commission_Saving` text DEFAULT NULL,
  `Customer_Promo_Type` text DEFAULT NULL,
  `Total_Walmart_Funded_Savings_Program` text DEFAULT NULL,
  `Campaign_Id` text DEFAULT NULL,
  `Item_Condition` text DEFAULT NULL,
  `Original_charge` text DEFAULT NULL,
  `Charge_Savings` text DEFAULT NULL,
  `Incentive_Program_Name` text DEFAULT NULL,
  `Ship_to_country` text DEFAULT NULL,
  `Store_Id` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `Fix` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE PROCEDURE `Fix`()
BEGIN
SELECT
    a.Internal_ID,
    a.Line_ID,
    a.OrderID,
    a.Item,
    b.wa_qty AS Quantity,
    ROUND(ABS(b.wa_amount / b.wa_qty), 2) AS Rate,
    ABS(b.wa_amount) AS Amount
FROM
(
    SELECT
        Internal_ID,
        Line_ID,
        NetSuite_Connector_Storefront_Order_Number AS OrderID,
        Item,
        SUM(Quantity) AS ns_qty,
        SUM(Amount) AS ns_amount
    FROM `ns-report`
    WHERE Type = 'Credit Memo'
      AND Item LIKE 'z%'
    GROUP BY
        Internal_ID,
        Line_ID,
        NetSuite_Connector_Storefront_Order_Number,
        Item
) a
JOIN
(
    SELECT
        Purchase_Order__,
        Partner_Item_Id,
        SUM(Ship_Qty) AS wa_qty,
        SUM(Amount) AS wa_amount
    FROM walmart_report
    WHERE Transaction_Type = 'Refund'
      AND Amount_Type = 'Product Price'
    GROUP BY
        Purchase_Order__,
        Partner_Item_Id
) b
ON a.OrderID = b.Purchase_Order__
AND a.Item = b.Partner_Item_Id
WHERE
    ABS(a.ns_qty) <> b.wa_qty
    OR ROUND(ABS(a.ns_amount), 2) <> ROUND(ABS(b.wa_amount), 2)
ORDER BY
    a.OrderID,
    a.Item;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `Fixer` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE PROCEDURE `Fixer`()
BEGIN
TRUNCATE toimportinv;
INSERT INTO toimportinv (
    `Transaction Posted Timestamp`,
    `Customer Order #`,
    `Purchase Order #`,
    `Partner Item Id`,
    `Ship Qty`,
    `Amount`,
    `Fulfillment Type`,
    `customer`,
    `Department`,
    `Location`,
	 `Settlement-id`,
    `External-ID`
)
-- 1) Product tax â†’ Walmart Tax
SELECT
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    Partner_Item_Id,
    Ship_Qty,
    Amount,
    Fulfillment_Type,
    '',
    '',
    '',
    '',
    ''
FROM walmart_report
WHERE Transaction_Type = 'Refund'
  AND Amount_Type = 'Product Price'
  AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
 

UNION ALL

-- 1) Product tax â†’ Walmart Tax
SELECT
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    'Walmart Tax',
    '1',
    ROUND(SUM(amount), 2),
    Fulfillment_Type,
    '',
    '',
    '',
    '',
    ''
FROM walmart_report
WHERE Transaction_Type = 'Refund'
  AND Amount_Type = 'Product tax'
  AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
GROUP BY Purchase_Order__

UNION ALL

-- 2) Product tax withheld â†’ Walmart TaxDiscount
SELECT
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    'Walmart TaxDiscount',
    '1',
    ROUND(SUM(amount), 2),
    Fulfillment_Type,
    '',
    '',
    '',
    '',
    ''
FROM walmart_report
WHERE Transaction_Type = 'Refund'
  AND Amount_Type = 'Product tax withheld'
  AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
GROUP BY Purchase_Order__

UNION ALL

-- 3) Commission on Product â†’ Walmart Commission
SELECT
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    'Walmart Commission',
    '1',
    ROUND(SUM(amount), 2),
    Fulfillment_Type,
    '',
    '',
    '',
    '',
    ''
FROM walmart_report
WHERE Transaction_Type = 'Refund'
  AND Amount_Type = 'Commission on Product'
  AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
GROUP BY Purchase_Order__

UNION ALL

-- 4) Extra Savings â†’ Walmart Extra Savings
SELECT
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    'Walmart Extra Savings',
    '1',
    ROUND(SUM(amount), 2),
    Fulfillment_Type,
    '',
    '',
    '',
    '',
    ''
FROM walmart_report
WHERE Transaction_Type = 'Refund'
  AND Amount_Type = 'Extra Savings'
  AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
GROUP BY Purchase_Order__

UNION ALL

-- 5) Other tax (Fees) â†’ Walmart Other tax (Fees)
SELECT
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    'Walmart Other tax (Fees)',
    '1',
    ROUND(SUM(amount), 2),
    Fulfillment_Type,
    '',
    '',
    '',
    '',
    ''
FROM walmart_report
WHERE Transaction_Type = 'Refund'
  AND Amount_Type = 'Other tax (Fees)'
  AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
GROUP BY Purchase_Order__

UNION ALL

-- 6) Promo Code â†’ Walmart Promotion fee
SELECT
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    'Walmart Promotion fee',
    '1',
    ROUND(SUM(amount), 2),
    Fulfillment_Type,
    '',
    '',
    '',
    '',
    ''
FROM walmart_report
WHERE Transaction_Type = 'Refund'
  AND Amount_Type = 'Promo Code'
  AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
GROUP BY Purchase_Order__

UNION ALL

-- 7) Total Walmart Funded Savings â†’ Walmart Total Walmart Funded Savings
SELECT
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    'Walmart Total Walmart Funded Savings',
    '1',
    ROUND(SUM(amount), 2),
    Fulfillment_Type,
    '',
    '',
    '',
    '',
    ''
FROM walmart_report
WHERE Transaction_Type = 'Refund'
  AND Amount_Type = 'Total Walmart Funded Savings'
  AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
GROUP BY Purchase_Order__;

UPDATE toimportinv m JOIN sku s
ON m.`Partner Item Id`=s.MSKU
SET m.`Partner Item Id`=s.Item;

UPDATE toimportinv
SET 
    `customer` = CASE
        WHEN `Fulfillment Type` = 'Walmart-fulfilled(WFS)' 
            THEN 'CUST001:2 Walmart Parent : Walmart WFS'
        WHEN `Fulfillment Type` = 'Seller Fulfilled' 
            THEN 'CUST001:1 Walmart Parent : Walmart FBM'
    END,
    `Department` = CASE
        WHEN `Fulfillment Type` = 'Walmart-fulfilled(WFS)' 
            THEN 'Walmart : Walmart WFS'
        WHEN `Fulfillment Type` = 'Seller Fulfilled' 
            THEN 'Walmart'
    END,
    `Location` = CASE
        WHEN `Fulfillment Type` = 'Walmart-fulfilled(WFS)' 
            THEN 'Walmart WFS'
        WHEN `Fulfillment Type` = 'Seller Fulfilled' 
            THEN 'MAIN_WAREHOUSE'
    END
WHERE `Fulfillment Type` IN ('Walmart-fulfilled(WFS)', 'Seller Fulfilled');

SET @Random = FLOOR(RAND() * 9000000000) + 100000;
UPDATE toimportinv SET `External-ID`=CONCAT(`Purchase Order #`,@RANDOM);

SELECT a.`Partner Item Id`,a.`Ship Qty`,ROUND(-a.Amount,2) AS Amount,b.internalid FROM toimportinv a LEFT JOIN credit_memo b ON a.`Purchase Order #`=b.orderid
ORDER BY `Purchase Order #`, a.Amount;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `fixer_copy` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE PROCEDURE `fixer_copy`()
BEGIN
    DROP TEMPORARY TABLE IF EXISTS tmp_toimportinv;
    DROP TEMPORARY TABLE IF EXISTS tmp_credit_memo;

    CREATE TEMPORARY TABLE tmp_toimportinv (
        `Transaction Posted Timestamp` varchar(100) DEFAULT NULL,
        `Customer Order #` varchar(100) DEFAULT NULL,
        `Purchase Order #` varchar(100) DEFAULT NULL,
        `Partner Item Id` varchar(100) DEFAULT NULL,
        `Ship Qty` varchar(100) DEFAULT NULL,
        `Amount` decimal(12,2) DEFAULT NULL,
        `Fulfillment Type` varchar(100) DEFAULT NULL,
        `customer` varchar(1000) DEFAULT NULL,
        `Department` varchar(100) DEFAULT NULL,
        `Location` varchar(100) DEFAULT NULL,
        `Settlement-id` varchar(100) DEFAULT NULL,
        `External-ID` varchar(100) DEFAULT NULL,
        KEY `idx_po` (`Purchase Order #`)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    CREATE TEMPORARY TABLE tmp_credit_memo (
        `orderid` varchar(500) NOT NULL,
        `internalid` int(11) DEFAULT NULL,
        PRIMARY KEY (`orderid`)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

    INSERT INTO tmp_credit_memo (`orderid`, `internalid`)
    SELECT
        NetSuite_Connector_Storefront_Order_Number,
        MAX(CAST(Internal_ID AS UNSIGNED))
    FROM `ns-report`
    WHERE TRIM(`Type`) = 'Credit Memo'
      AND TRIM(`Status`) = 'Open'
      AND NetSuite_Connector_Storefront_Order_Number IN (SELECT orderid FROM invoice_missing)
      AND (
          Item LIKE 'z%'
          OR Item IN ('Default', 'Walmart Commission', 'Walmart Tax', 'Walmart TaxDiscount', 'Walmart Extra Savings')
      )
    GROUP BY NetSuite_Connector_Storefront_Order_Number;

    INSERT INTO tmp_toimportinv (
        `Transaction Posted Timestamp`,
        `Customer Order #`,
        `Purchase Order #`,
        `Partner Item Id`,
        `Ship Qty`,
        `Amount`,
        `Fulfillment Type`,
        `customer`,
        `Department`,
        `Location`,
        `Settlement-id`,
        `External-ID`
    )
    SELECT
        MAX(Transaction_Posted_Timestamp),
        MAX(Customer_Order__),
        Purchase_Order__,
        Partner_Item_Id,
        CAST(SUM(Ship_Qty) AS SIGNED),
        ROUND(SUM(Amount), 2),
        MAX(Fulfillment_Type),
        '', '', '', '', ''
    FROM walmart_report
    WHERE Transaction_Type = 'Refund'
      AND Amount_Type = 'Product Price'
      AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
    GROUP BY Purchase_Order__, Partner_Item_Id

    UNION ALL
    SELECT
        MAX(Transaction_Posted_Timestamp), MAX(Customer_Order__), Purchase_Order__,
        'Walmart Tax', '1', ROUND(SUM(amount), 2), MAX(Fulfillment_Type), '', '', '', '', ''
    FROM walmart_report
    WHERE Transaction_Type = 'Refund' AND Amount_Type = 'Product tax'
      AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
    GROUP BY Purchase_Order__

    UNION ALL
    SELECT
        MAX(Transaction_Posted_Timestamp), MAX(Customer_Order__), Purchase_Order__,
        'Walmart TaxDiscount', '1', ROUND(SUM(amount), 2), MAX(Fulfillment_Type), '', '', '', '', ''
    FROM walmart_report
    WHERE Transaction_Type = 'Refund' AND Amount_Type = 'Product tax withheld'
      AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
    GROUP BY Purchase_Order__

    UNION ALL
    SELECT
        MAX(Transaction_Posted_Timestamp), MAX(Customer_Order__), Purchase_Order__,
        'Walmart Commission', '1', ROUND(SUM(amount), 2), MAX(Fulfillment_Type), '', '', '', '', ''
    FROM walmart_report
    WHERE Transaction_Type = 'Refund' AND Amount_Type = 'Commission on Product'
      AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
    GROUP BY Purchase_Order__

    UNION ALL
    SELECT
        MAX(Transaction_Posted_Timestamp), MAX(Customer_Order__), Purchase_Order__,
        'Walmart Extra Savings', '1', ROUND(SUM(amount), 2), MAX(Fulfillment_Type), '', '', '', '', ''
    FROM walmart_report
    WHERE Transaction_Type = 'Refund' AND Amount_Type = 'Extra Savings'
      AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
    GROUP BY Purchase_Order__

    UNION ALL
    SELECT
        MAX(Transaction_Posted_Timestamp), MAX(Customer_Order__), Purchase_Order__,
        'Walmart Other tax (Fees)', '1', ROUND(SUM(amount), 2), MAX(Fulfillment_Type), '', '', '', '', ''
    FROM walmart_report
    WHERE Transaction_Type = 'Refund' AND Amount_Type = 'Other tax (Fees)'
      AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
    GROUP BY Purchase_Order__

    UNION ALL
    SELECT
        MAX(Transaction_Posted_Timestamp), MAX(Customer_Order__), Purchase_Order__,
        'Walmart Promotion fee', '1', ROUND(SUM(amount), 2), MAX(Fulfillment_Type), '', '', '', '', ''
    FROM walmart_report
    WHERE Transaction_Type = 'Refund' AND Amount_Type = 'Promo Code'
      AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
    GROUP BY Purchase_Order__

    UNION ALL
    SELECT
        MAX(Transaction_Posted_Timestamp), MAX(Customer_Order__), Purchase_Order__,
        'Walmart Total Walmart Funded Savings', '1', ROUND(SUM(amount), 2), MAX(Fulfillment_Type), '', '', '', '', ''
    FROM walmart_report
    WHERE Transaction_Type = 'Refund' AND Amount_Type = 'Total Walmart Funded Savings'
      AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
    GROUP BY Purchase_Order__;

    UPDATE tmp_toimportinv m
    JOIN (SELECT MSKU, MAX(Item) AS Item FROM sku GROUP BY MSKU) s
      ON m.`Partner Item Id` = s.MSKU
    SET m.`Partner Item Id` = s.Item;

    UPDATE tmp_toimportinv
    SET
        `customer` = CASE
            WHEN `Fulfillment Type` = 'Walmart-fulfilled(WFS)'
                THEN 'CUST001:2 Walmart Parent : Walmart WFS'
            WHEN `Fulfillment Type` = 'Seller Fulfilled'
                THEN 'CUST001:1 Walmart Parent : Walmart FBM'
        END,
        `Department` = CASE
            WHEN `Fulfillment Type` = 'Walmart-fulfilled(WFS)'
                THEN 'Walmart : Walmart WFS'
            WHEN `Fulfillment Type` = 'Seller Fulfilled'
                THEN 'Walmart'
        END,
        `Location` = CASE
            WHEN `Fulfillment Type` = 'Walmart-fulfilled(WFS)'
                THEN 'Walmart WFS'
            WHEN `Fulfillment Type` = 'Seller Fulfilled'
                THEN 'MAIN_WAREHOUSE'
        END
    WHERE `Fulfillment Type` IN ('Walmart-fulfilled(WFS)', 'Seller Fulfilled');

    SET @Random = FLOOR(RAND() * 9000000000) + 100000;
    UPDATE tmp_toimportinv SET `External-ID` = CONCAT(`Purchase Order #`, @Random);

    SELECT
        a.`Partner Item Id`,
        a.`Ship Qty`,
        ROUND(-a.Amount, 2) AS Amount,
        b.internalid
    FROM tmp_toimportinv a
    LEFT JOIN tmp_credit_memo b
      ON a.`Purchase Order #` = b.orderid
    ORDER BY a.`Purchase Order #`, a.Amount;

    DROP TEMPORARY TABLE IF EXISTS tmp_toimportinv;
    DROP TEMPORARY TABLE IF EXISTS tmp_credit_memo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `idcheck` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE PROCEDURE `idcheck`()
BEGIN

TRUNCATE TABLE cash_refund;
TRUNCATE TABLE cash_sale;
TRUNCATE TABLE credit_memo;
TRUNCATE TABLE invoice;

INSERT INTO cash_refund
(orderid, internalid)
SELECT 
NetSuite_Connector_Storefront_Order_Number,
Internal_ID
FROM `ns-report`
WHERE TRIM(`Type`) = 'Cash Refund';

INSERT INTO cash_sale
(orderid, internalid)
SELECT 
NetSuite_Connector_Storefront_Order_Number,
Internal_ID
FROM `ns-report`
WHERE TRIM(`Type`) = 'Cash Sale';

INSERT INTO credit_memo
(orderid, internalid)
SELECT 
NetSuite_Connector_Storefront_Order_Number,
Internal_ID
FROM `ns-report`
WHERE TRIM(`Type`) = 'Credit Memo' AND `Status`='open';

INSERT INTO invoice
(orderid, internalid)
SELECT 
NetSuite_Connector_Storefront_Order_Number,
Internal_ID
FROM `ns-report`
WHERE TRIM(`Type`) = 'Invoice' AND `Status`='open';

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `invoice` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE PROCEDURE `invoice`(
	IN `Settid` INT
)
BEGIN
TRUNCATE toimportinv;
INSERT INTO toimportinv (
    `Transaction Posted Timestamp`,
    `Customer Order #`,
    `Purchase Order #`,
    `Partner Item Id`,
    `Ship Qty`,
    `Amount`,
    `Fulfillment Type`,
    `customer`,
    `Department`,
    `Location`,
	 `Settlement-id`,
    `External-ID`
)
-- 1) Product tax â†’ Walmart Tax
SELECT
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    Partner_Item_Id,
    Ship_Qty,
    Amount,
    Fulfillment_Type,
    '',
    '',
    '',
    Settid,
    ''
FROM walmart_report
WHERE Transaction_Type = 'SALE'
  AND Amount_Type = 'Product Price'
  AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
 

UNION ALL

-- 1) Product tax â†’ Walmart Tax
SELECT
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    'Walmart Tax',
    '1',
    ROUND(SUM(amount), 2),
    Fulfillment_Type,
    '',
    '',
    '',
    Settid,
    ''
FROM walmart_report
WHERE Transaction_Type = 'SALE'
  AND Amount_Type = 'Product tax'
  AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
GROUP BY Purchase_Order__

UNION ALL

-- 2) Product tax withheld â†’ Walmart TaxDiscount
SELECT
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    'Walmart TaxDiscount',
    '1',
    ROUND(SUM(amount), 2),
    Fulfillment_Type,
    '',
    '',
    '',
    Settid,
    ''
FROM walmart_report
WHERE Transaction_Type = 'SALE'
  AND Amount_Type = 'Product tax withheld'
  AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
GROUP BY Purchase_Order__

UNION ALL

-- 3) Commission on Product â†’ Walmart Commission
SELECT
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    'Walmart Commission',
    '1',
    ROUND(SUM(amount), 2),
    Fulfillment_Type,
    '',
    '',
    '',
    Settid,
    ''
FROM walmart_report
WHERE Transaction_Type = 'SALE'
  AND Amount_Type = 'Commission on Product'
  AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
GROUP BY Purchase_Order__

UNION ALL

-- 4) Extra Savings â†’ Walmart Extra Savings
SELECT
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    'Walmart Extra Savings',
    '1',
    ROUND(SUM(amount), 2),
    Fulfillment_Type,
    '',
    '',
    '',
    Settid,
    ''
FROM walmart_report
WHERE Transaction_Type = 'SALE'
  AND Amount_Type = 'Extra Savings'
  AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
GROUP BY Purchase_Order__

UNION ALL

-- 5) Other tax (Fees) â†’ Walmart Other tax (Fees)
SELECT
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    'Walmart Other tax (Fees)',
    '1',
    ROUND(SUM(amount), 2),
    Fulfillment_Type,
    '',
    '',
    '',
    Settid,
    ''
FROM walmart_report
WHERE Transaction_Type = 'SALE'
  AND Amount_Type = 'Other tax (Fees)'
  AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
GROUP BY Purchase_Order__

UNION ALL

-- 6) Promo Code â†’ Walmart Promotion fee
SELECT
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    'Walmart Promotion fee',
    '1',
    ROUND(SUM(amount), 2),
    Fulfillment_Type,
    '',
    '',
    '',
    Settid,
    ''
FROM walmart_report
WHERE Transaction_Type = 'SALE'
  AND Amount_Type = 'Promo Code'
  AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
GROUP BY Purchase_Order__

UNION ALL

-- 7) Total Walmart Funded Savings â†’ Walmart Total Walmart Funded Savings
SELECT
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    'Walmart Total Walmart Funded Savings',
    '1',
    ROUND(SUM(amount), 2),
    Fulfillment_Type,
    '',
    '',
    '',
    Settid,
    ''
FROM walmart_report
WHERE Transaction_Type = 'SALE'
  AND Amount_Type = 'Total Walmart Funded Savings'
  AND Purchase_Order__ IN (SELECT orderid FROM invoice_missing)
GROUP BY Purchase_Order__;

UPDATE toimportinv m JOIN sku s
ON m.`Partner Item Id`=s.MSKU
SET m.`Partner Item Id`=s.Item;

UPDATE toimportinv
SET 
    `customer` = CASE
        WHEN `Fulfillment Type` = 'Walmart-fulfilled(WFS)' 
            THEN 'CUST001:2 Walmart Parent : Walmart WFS'
        WHEN `Fulfillment Type` = 'Seller Fulfilled' 
            THEN 'CUST001:1 Walmart Parent : Walmart FBM'
    END,
    `Department` = CASE
        WHEN `Fulfillment Type` = 'Walmart-fulfilled(WFS)' 
            THEN 'Walmart : Walmart WFS'
        WHEN `Fulfillment Type` = 'Seller Fulfilled' 
            THEN 'Walmart'
    END,
    `Location` = CASE
        WHEN `Fulfillment Type` = 'Walmart-fulfilled(WFS)' 
            THEN 'Walmart WFS'
        WHEN `Fulfillment Type` = 'Seller Fulfilled' 
            THEN 'MAIN_WAREHOUSE'
    END
WHERE `Fulfillment Type` IN ('Walmart-fulfilled(WFS)', 'Seller Fulfilled');

SET @Random = FLOOR(RAND() * 9000000000) + 100000;
UPDATE toimportinv SET `External-ID`=CONCAT(`Purchase Order #`,@RANDOM);

SELECT * FROM toimportinv
ORDER BY `Purchase Order #`, `Transaction Posted Timestamp`;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `Invoice_fee` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE PROCEDURE `Invoice_fee`(IN Settid int)
BEGIN

TRUNCATE TABLE cash_refund;
TRUNCATE TABLE cash_sale;
TRUNCATE TABLE credit_memo;
TRUNCATE TABLE invoice;

INSERT INTO cash_refund
(orderid, internalid)
SELECT 
NetSuite_Connector_Storefront_Order_Number,
Internal_ID
FROM `ns-report`
WHERE TRIM(`Type`) = 'Cash Refund';

INSERT INTO cash_sale
(orderid, internalid)
SELECT 
NetSuite_Connector_Storefront_Order_Number,
Internal_ID
FROM `ns-report`
WHERE TRIM(`Type`) = 'Cash Sale';

INSERT INTO credit_memo
(orderid, internalid)
SELECT 
NetSuite_Connector_Storefront_Order_Number,
Internal_ID
FROM `ns-report`
WHERE TRIM(`Type`) = 'Credit Memo' AND `Status`='open';

INSERT INTO invoice
(orderid, internalid)
SELECT 
NetSuite_Connector_Storefront_Order_Number,
Internal_ID
FROM `ns-report`
WHERE TRIM(`Type`) = 'Invoice' AND `Status`='open';

TRUNCATE toimport;

insert into  toimport select `Purchase_Order__`,Transaction_Posted_Timestamp,'Walmart Commission','1',round(sum(amount),2),'Commission on Product','',Settid
from walmart_report WHERE  `Transaction_Type`='SALE'  AND `Amount_Type` IN ( 'Commission on Product') group by `Purchase_Order__`;

insert into  toimport select `Purchase_Order__`,Transaction_Posted_Timestamp,'Walmart Other tax (Fees)','1',round(sum(amount),2),'Other tax (Fees)','',Settid
from walmart_report WHERE  `Transaction_Type`='SALE'  AND `Amount_Type` IN ( 'Other tax (Fees)') group by `Purchase_Order__`;

insert into  toimport select `Purchase_Order__`,Transaction_Posted_Timestamp,'Walmart Total Walmart Funded Savings','1',round(sum(amount),2),'Total Walmart Funded Savings','',Settid
from walmart_report WHERE  `Transaction_Type`='SALE'  AND `Amount_Type` IN ( 'Total Walmart Funded Savings') group by `Purchase_Order__`;

insert into  toimport select `Purchase_Order__`,Transaction_Posted_Timestamp,'Walmart Promotion fee','1',round(sum(amount),2),'Promo Code','',Settid
from walmart_report WHERE  `Transaction_Type`='SALE'  AND `Amount_Type` IN ( 'Promo Code') group by `Purchase_Order__`;

insert into  toimport select `Purchase_Order__`,Transaction_Posted_Timestamp,'Walmart Tax','1',round(sum(amount),2),'Product tax','',Settid
from walmart_report WHERE  `Transaction_Type`='SALE'  AND `Amount_Type` IN ( 'Product tax') group by `Purchase_Order__`;

insert into  toimport select `Purchase_Order__`,Transaction_Posted_Timestamp,'Walmart TaxDiscount','1',round(sum(amount),2),'Product tax withheld','',Settid
from walmart_report WHERE  `Transaction_Type`='SALE'  AND `Amount_Type` IN ( 'Product tax withheld') group by `Purchase_Order__`;

insert into  toimport select `Purchase_Order__`,Transaction_Posted_Timestamp,'Walmart Extra Savings','1',round(sum(amount),2),'Extra Savings','',Settid
from walmart_report WHERE  `Transaction_Type`='SALE'  AND `Amount_Type` IN ( 'Extra Savings') group by `Purchase_Order__`;

UPDATE toimport t
JOIN invoice c
  ON t.orderid = c.orderid
SET t.internalid = c.internalid;

SELECT * FROM toimport
ORDER BY orderid ASC, `Partner Item Id` ASC;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `other` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE PROCEDURE `other`(
	IN `settid` INT
)
BEGIN
TRUNCATE toimportinv;
INSERT INTO toimportinv (
    `Transaction Posted Timestamp`,
    `Customer Order #`,
    `Purchase Order #`,
    `Partner Item Id`,
    `Ship Qty`,
    `Amount`,
    `Fulfillment Type`,
    `customer`,
    `Department`,
    `Location`,
    `Settlement-id`,
    `External-ID`
)

-- 1) WFS Fulfillment fee
SELECT
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    'WFS Fulfillment fee',
    '1',
    ROUND(SUM(amount),2),
    Fulfillment_Type,
    '',
    '',
    '',
    settid,
    ''
FROM walmart_report
WHERE Transaction_Type = 'Adjustment'
  AND Transaction_Description = 'WFS Fulfillment fee'
  AND Purchase_Order__ 
GROUP BY Purchase_Order__, Transaction_Posted_Timestamp
UNION ALL

-- 6) WFS Return Processing Fee
SELECT
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    'Walmart Return Shipping Charge',
    '1',
    ROUND(SUM(amount), 2),
    Fulfillment_Type,
    '',
    '',
    '',
    settid,
    ''
FROM walmart_report
WHERE Transaction_Type = 'Service Fee'
  AND Transaction_Description = 'Walmart Return Shipping Charge'
  AND Purchase_Order__ 
GROUP BY Purchase_Order__, Transaction_Posted_Timestamp

UNION ALL

-- 6) WFS Return Processing Fee
SELECT
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    'WFS Return Processing Fee',
    '1',
    ROUND(SUM(amount), 2),
    Fulfillment_Type,
    '',
    '',
    '',
    settid,
    ''
FROM walmart_report
WHERE Transaction_Type = 'Adjustment'
  AND Transaction_Description = 'WFS Return Processing Fee'
  AND Purchase_Order__ 
GROUP BY Purchase_Order__, Transaction_Posted_Timestamp

UNION ALL

-- 6) WFS Return Processing Fee
SELECT
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    'Walmart WFS Returned Item Disposal Fee',
    '1',
    ROUND(SUM(amount), 2),
    Fulfillment_Type,
    '',
    '',
    '',
    settid,
    ''
FROM walmart_report
WHERE Transaction_Type = 'Adjustment'
  AND Transaction_Description = 'WFS Returned Item Disposal Fee'
  AND Purchase_Order__ 
GROUP BY Purchase_Order__, Transaction_Posted_Timestamp


UNION ALL

-- 6) WFS Return Processing Fee
SELECT
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    'Walmart WFS Returned Item Removal Fee',
    '1',
    ROUND(SUM(amount), 2),
    Fulfillment_Type,
    '',
    '',
    '',
    settid,
    ''
FROM walmart_report
WHERE Transaction_Type = 'Adjustment'
  AND Transaction_Description = 'WFS Returned Item Removal Fee'
  AND Purchase_Order__ 
GROUP BY Purchase_Order__, Transaction_Posted_Timestamp;

TRUNCATE toimportinv_positive;
INSERT INTO toimportinv_positive (
    `Transaction Posted Timestamp`,
    `Customer Order #`,
    `Purchase Order #`,
    `Partner Item Id`,
    `Ship Qty`,
    `Amount`,
    `Fulfillment Type`,
    `customer`,
    `Department`,
    `Location`,
    `Settlement-id`,
    `External-ID`
)

-- 1) WFS Fulfillment fee
SELECT
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    'Walmart Business initiated discrete partner credit',
    '1',
    ROUND(SUM(amount), 2),
    Fulfillment_Type,
    '',
    '',
    '',
    settid,
    ''
FROM walmart_report
WHERE Transaction_Type = 'Adjustment'
  AND Transaction_Description = 'Business initiated discrete partner credit'
  AND Purchase_Order__ 
GROUP BY Purchase_Order__, Transaction_Posted_Timestamp;

TRUNCATE toimportinv_positive_nonitemlvl;
insert into toimportinv_positive_nonitemlvl 
select
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    Transaction_Description,
    '1',
    ROUND(SUM(amount), 2) AS TotalAmount,
    "Walmart-fulfilled(WFS)",
    '',
    '',
    '',
    settid,
    ''
FROM walmart_report
WHERE Partner_Item_Id IS NULL
  AND amount < 0
GROUP BY
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    Transaction_Description
ORDER BY
    Transaction_Posted_Timestamp,
    Transaction_Description;

UPDATE toimportinv
SET 
    `customer` = CASE
        WHEN `Fulfillment Type` = 'Walmart-fulfilled(WFS)' 
            THEN 'CUST001:2 Walmart Parent : Walmart WFS'
        WHEN `Fulfillment Type` = 'Seller Fulfilled' 
            THEN 'CUST001:1 Walmart Parent : Walmart FBM'
    END,
    `Department` = CASE
        WHEN `Fulfillment Type` = 'Walmart-fulfilled(WFS)' 
            THEN 'Walmart : Walmart WFS'
        WHEN `Fulfillment Type` = 'Seller Fulfilled' 
            THEN 'Walmart'
    END,
    `Location` = CASE
        WHEN `Fulfillment Type` = 'Walmart-fulfilled(WFS)' 
            THEN 'Walmart WFS Returns'
        WHEN `Fulfillment Type` = 'Seller Fulfilled' 
            THEN 'MAIN_WAREHOUSE_RETURNS'
    END
WHERE `Fulfillment Type` IN ('Walmart-fulfilled(WFS)', 'Seller Fulfilled');

UPDATE toimportinv_positive_nonitemlvl
SET 
    `customer` = CASE
        WHEN `Fulfillment Type` = 'Walmart-fulfilled(WFS)' 
            THEN 'CUST001:2 Walmart Parent : Walmart WFS'
        WHEN `Fulfillment Type` = 'Seller Fulfilled' 
            THEN 'CUST001:1 Walmart Parent : Walmart FBM'
    END,
    `Department` = CASE
        WHEN `Fulfillment Type` = 'Walmart-fulfilled(WFS)' 
            THEN 'Walmart : Walmart WFS'
        WHEN `Fulfillment Type` = 'Seller Fulfilled' 
            THEN 'Walmart'
    END,
    `Location` = CASE
        WHEN `Fulfillment Type` = 'Walmart-fulfilled(WFS)' 
            THEN 'Walmart WFS Returns'
        WHEN `Fulfillment Type` = 'Seller Fulfilled' 
            THEN 'MAIN_WAREHOUSE_RETURNS'
    END
WHERE `Fulfillment Type` IN ('Walmart-fulfilled(WFS)', 'Seller Fulfilled');


UPDATE toimportinv_positive
SET 
    `customer` = CASE
        WHEN `Fulfillment Type` = 'Walmart-fulfilled(WFS)' 
            THEN 'CUST001:2 Walmart Parent : Walmart WFS'
        WHEN `Fulfillment Type` = 'Seller Fulfilled' 
            THEN 'CUST001:1 Walmart Parent : Walmart FBM'
    END,
    `Department` = CASE
        WHEN `Fulfillment Type` = 'Walmart-fulfilled(WFS)' 
            THEN 'Walmart : Walmart WFS'
        WHEN `Fulfillment Type` = 'Seller Fulfilled' 
            THEN 'Walmart'
    END,
    `Location` = CASE
        WHEN `Fulfillment Type` = 'Walmart-fulfilled(WFS)' 
            THEN 'Walmart WFS'
        WHEN `Fulfillment Type` = 'Seller Fulfilled' 
            THEN 'MAIN_WAREHOUSE'
    END
WHERE `Fulfillment Type` IN ('Walmart-fulfilled(WFS)', 'Seller Fulfilled');

UPDATE toimportinv_positive_nonitemlvl t
JOIN ns_sku c
  ON t.`Partner Item Id` = c.wsku
SET t.`Partner Item Id` = c.nssku;

UPDATE toimportinv_positive_nonitemlvl set amount=-amount;

UPDATE toimportinv set amount=-amount;

TRUNCATE toimportinv_positive_nonitemlvlpos;
insert into toimportinv_positive_nonitemlvlpos 
select
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    Transaction_Description,
    '1',
    ROUND(SUM(amount), 2) AS TotalAmount,
    "Walmart-fulfilled(WFS)",
    '',
    '',
    '',
    settid,
    ''
FROM walmart_report
WHERE Partner_Item_Id IS NULL
  AND amount > 0
GROUP BY
    Transaction_Posted_Timestamp,
    Customer_Order__,
    Purchase_Order__,
    Transaction_Description
ORDER BY
    Transaction_Posted_Timestamp,
    Transaction_Description;
UPDATE toimportinv_positive_nonitemlvlpos t
JOIN ns_sku c
  ON t.`Partner Item Id` = c.wsku
SET t.`Partner Item Id` = c.nssku;

SET @Random = FLOOR(RAND() * 9000000000) + 100000;
UPDATE toimportinv SET `External-ID`=CONCAT(`Purchase Order #`,`Transaction Posted Timestamp`,@RANDOM);

UPDATE toimportinv_positive SET `External-ID`=CONCAT(`Transaction Posted Timestamp`,@RANDOM);

UPDATE toimportinv_positive_nonitemlvl SET `External-ID`=CONCAT(`Transaction Posted Timestamp`,@RANDOM);

UPDATE toimportinv_positive_nonitemlvlpos SET `External-ID`=CONCAT(`Transaction Posted Timestamp`,@RANDOM,"089");

SELECT * FROM toimportinv
ORDER BY `Purchase Order #`, `Transaction Posted Timestamp`;
SELECT * FROM toimportinv_positive
ORDER BY `Purchase Order #`, `Transaction Posted Timestamp`;
SELECT * FROM toimportinv_positive_nonitemlvl
ORDER BY `Purchase Order #`, `Transaction Posted Timestamp`;
SELECT * FROM toimportinv_positive_nonitemlvlpos
ORDER BY `Purchase Order #`, `Transaction Posted Timestamp`;


END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `Refund` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE PROCEDURE `Refund`(
	IN `settid` INT
)
BEGIN
TRUNCATE TABLE cash_refund;
TRUNCATE TABLE cash_sale;
TRUNCATE TABLE credit_memo;
TRUNCATE TABLE invoice;

INSERT INTO cash_refund
(orderid, internalid)
SELECT 
NetSuite_Connector_Storefront_Order_Number,
Internal_ID
FROM `ns-report`
WHERE TRIM(`Type`) = 'Cash Refund';

INSERT INTO cash_sale
(orderid, internalid)
SELECT 
NetSuite_Connector_Storefront_Order_Number,
Internal_ID
FROM `ns-report`
WHERE TRIM(`Type`) = 'Cash Sale';

INSERT INTO credit_memo
(orderid, internalid)
SELECT 
NetSuite_Connector_Storefront_Order_Number,
Internal_ID
FROM `ns-report`
WHERE TRIM(`Type`) = 'Credit Memo' AND `Status`='open';

INSERT INTO invoice
(orderid, internalid)
SELECT 
NetSuite_Connector_Storefront_Order_Number,
Internal_ID
FROM `ns-report`
WHERE TRIM(`Type`) = 'Invoice' AND `Status`='open';
TRUNCATE toimport;
SELECT * FROM toimport;
 
insert into  toimport select `Purchase_Order__`,Transaction_Posted_Timestamp,'Walmart Commission','1',round(sum(amount),2),'Commission on Product','',Settid
from walmart_report WHERE  `Transaction_Type`='refund'  AND `Amount_Type` IN ( 'Commission on Product') group by `Purchase_Order__`;

insert into  toimport select `Purchase_Order__`,Transaction_Posted_Timestamp,'Walmart Other tax (Fees)','1',round(sum(amount),2),'Other tax (Fees)','',Settid
from walmart_report WHERE  `Transaction_Type`='refund'  AND `Amount_Type` IN ( 'Other tax (Fees)') group by `Purchase_Order__`;

insert into  toimport select `Purchase_Order__`,Transaction_Posted_Timestamp,'Walmart Total Walmart Funded Savings','1',round(sum(amount),2),'Total Walmart Funded Savings','',Settid
from walmart_report WHERE  `Transaction_Type`='refund'  AND `Amount_Type` IN ( 'Total Walmart Funded Savings') group by `Purchase_Order__`;

insert into  toimport select `Purchase_Order__`,Transaction_Posted_Timestamp,'Walmart Promotion fee','1',round(sum(amount),2),'Promo Code','',Settid
from walmart_report WHERE  `Transaction_Type`='refund'  AND `Amount_Type` IN ( 'Promo Code') group by `Purchase_Order__`;

insert into  toimport select `Purchase_Order__`,Transaction_Posted_Timestamp,'Walmart Tax','1',round(sum(amount),2),'Product tax','',Settid
from walmart_report WHERE  `Transaction_Type`='refund'  AND `Amount_Type` IN ( 'Product tax') group by `Purchase_Order__`;

insert into  toimport select `Purchase_Order__`,Transaction_Posted_Timestamp,'Walmart TaxDiscount','1',round(sum(amount),2),'Product tax withheld','',Settid
from walmart_report WHERE  `Transaction_Type`='refund'  AND `Amount_Type` IN ( 'Product tax withheld') group by `Purchase_Order__`;

insert into  toimport select `Purchase_Order__`,Transaction_Posted_Timestamp,'Walmart Extra Savings','1',round(sum(amount),2),'Extra Savings','',Settid
from walmart_report WHERE  `Transaction_Type`='refund'  AND `Amount_Type` IN ( 'Extra Savings') group by `Purchase_Order__`;

insert into  toimport select `Purchase_Order__`,Transaction_Posted_Timestamp,'Walmart ExcessRefundAdjustment','1',round(sum(amount),2),'ExcessRefundAdjustment','',Settid
from walmart_report WHERE  `Transaction_Type`='refund'  AND `Amount_Type` IN ( 'ExcessRefundAdjustment') group by `Purchase_Order__`;

UPDATE toimport t
JOIN credit_memo c
  ON t.orderid = c.orderid
SET t.internalid = c.internalid;

UPDATE toimport SET amount=-amount;

SELECT * FROM toimport
ORDER BY orderid ASC, `Partner Item Id` ASC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `Ship` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE PROCEDURE `Ship`()
BEGIN
SELECT Internal_ID,`Type`,`Status`,Amount__Shipping_ FROM `ns-report` WHERE Amount__Shipping_ !='' AND Amount__Shipping_ !=0 AND`Type`='Credit Memo'GROUP BY Internal_ID ORDER BY `Type`;
SELECT Internal_ID,`Type`,`Status`,Amount__Shipping_ FROM `ns-report` WHERE Amount__Shipping_ !='' AND Amount__Shipping_ !=0 AND`Type`='invoice'GROUP BY Internal_ID ORDER BY `Type`;
SELECT Purchase_Order__ ,Fulfillment_Type FROM walmart_report WHERE Transaction_Type = 'Sale' GROUP BY Fulfillment_Type;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
-- ============================================================================
-- Optional External Order / Return Integration Tables
-- (Referenced by idchecks.php and Sett.php workflow helpers)
-- ============================================================================

DROP TABLE IF EXISTS `vend_orders_mcf`;
CREATE TABLE `vend_orders_mcf` (
  `Purchase Order #` varchar(100) NOT NULL,
  `customer_order_id` varchar(100) DEFAULT NULL,
  `order_date` datetime DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`Purchase Order #`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `walmart_return_orders`;
CREATE TABLE `walmart_return_orders` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `purchaseOrderId` varchar(100) NOT NULL,
  `returnOrderId` varchar(100) DEFAULT NULL,
  `processed` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_po` (`purchaseOrderId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `walmart_refund_orders`;
CREATE TABLE `walmart_refund_orders` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `purchaseOrderId` varchar(100) NOT NULL,
  `refundAmount` decimal(18,2) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_po` (`purchaseOrderId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
