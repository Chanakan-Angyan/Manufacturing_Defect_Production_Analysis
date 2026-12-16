-- =====================================================================
-- 02_validation.sql
-- Project : Manufacturing Defect & Production Analysis
-- =====================================================================

USE manufacturing_defect;

-- ---------------------------------------------------------------------
-- 1) Row count
-- ---------------------------------------------------------------------
SELECT COUNT(*) AS total_rows 
FROM production_data;

-- ---------------------------------------------------------------------
-- 2) NULL check for every column
-- ---------------------------------------------------------------------
SELECT
    SUM(ProductionVolume     IS NULL) AS null_volume,
    SUM(ProductionCost       IS NULL) AS null_cost,
    SUM(SupplierQuality      IS NULL) AS null_supplier,
    SUM(DeliveryDelay        IS NULL) AS null_delay,
    SUM(DefectRate           IS NULL) AS null_defect_rate,
    SUM(QualityScore         IS NULL) AS null_quality,
    SUM(MaintenanceHours     IS NULL) AS null_maint,
    SUM(DowntimePercentage   IS NULL) AS null_downtime,
    SUM(InventoryTurnover    IS NULL) AS null_inventory,
    SUM(StockoutRate         IS NULL) AS null_stockout,
    SUM(WorkerProductivity   IS NULL) AS null_productivity,
    SUM(SafetyIncidents      IS NULL) AS null_safety,
    SUM(EnergyConsumption    IS NULL) AS null_energy_use,
    SUM(EnergyEfficiency     IS NULL) AS null_energy_eff,
    SUM(AdditiveProcessTime  IS NULL) AS null_add_time,
    SUM(AdditiveMaterialCost IS NULL) AS null_add_cost,
    SUM(DefectStatus         IS NULL) AS null_status
FROM production_data;

-- ---------------------------------------------------------------------
-- 3) Duplicate rows
-- ---------------------------------------------------------------------
SELECT ProductionVolume, ProductionCost, DefectRate, QualityScore, COUNT(*) AS cnt
FROM production_data
GROUP BY ProductionVolume, ProductionCost, DefectRate, QualityScore
HAVING COUNT(*) > 1;

-- ---------------------------------------------------------------------
-- 4) Value ranges 
-- ---------------------------------------------------------------------
SELECT
    MIN(SupplierQuality)  AS min_supplier, MAX(SupplierQuality)  AS max_supplier,
    MIN(QualityScore)     AS min_quality,  MAX(QualityScore)     AS max_quality,
    MIN(MaintenanceHours) AS min_maint,    MAX(MaintenanceHours) AS max_maint,
    MIN(ProductionVolume) AS min_volume,   MAX(ProductionVolume) AS max_volume
FROM production_data;

-- ---------------------------------------------------------------------
-- 5) Negative values
-- ---------------------------------------------------------------------
SELECT COUNT(*) AS negative_rows
FROM production_data
WHERE ProductionVolume < 0 
	OR ProductionCost < 0 
    OR DefectRate < 0
	OR MaintenanceHours < 0 
	OR DowntimePercentage < 0;

-- ---------------------------------------------------------------------
-- 6) Target distribution
-- ---------------------------------------------------------------------
SELECT DefectStatus,
       COUNT(*) AS cnt,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM production_data), 1) AS pct
FROM production_data
GROUP BY DefectStatus;

-- ---------------------------------------------------------------------
-- 7) Cross-check averages with Python
-- ---------------------------------------------------------------------
SELECT
    ROUND(AVG(ProductionVolume), 2) AS avg_volume,
    ROUND(AVG(ProductionCost), 2)   AS avg_cost,
    ROUND(AVG(DefectRate), 2)       AS avg_defect,
    ROUND(AVG(QualityScore), 2)     AS avg_quality,
    ROUND(AVG(MaintenanceHours), 2) AS avg_maint
FROM production_data;