-- =====================================================================
-- 03_analysis.sql
-- Project : Manufacturing Defect & Production Analysis
-- =====================================================================

USE manufacturing_defect;

-- ---------------------------------------------------------------------
-- 1) Overall KPIs
-- ---------------------------------------------------------------------
SELECT
    COUNT(*)                                AS total_records,
    ROUND(AVG(DefectStatus) * 100, 1)       AS high_defect_pct,
    ROUND(AVG(DefectRate), 2)               AS avg_defect_rate,
    ROUND(AVG(QualityScore), 2)             AS avg_quality_score,
    ROUND(AVG(ProductionCost / ProductionVolume), 2) AS avg_cost_per_unit
FROM production_data;

-- ---------------------------------------------------------------------
-- 2) Average of key metrics: High vs Low defect group
-- ---------------------------------------------------------------------
SELECT
    CASE WHEN DefectStatus = 1 THEN 'High' ELSE 'Low' END AS defect_group,
    ROUND(AVG(MaintenanceHours), 2) AS avg_maint_hours,
    ROUND(AVG(DefectRate), 2)       AS avg_defect_rate,
    ROUND(AVG(QualityScore), 2)     AS avg_quality,
    ROUND(AVG(ProductionVolume), 2) AS avg_volume
FROM production_data
GROUP BY DefectStatus;

-- ---------------------------------------------------------------------
-- 3) High-defect % by maintenance group
-- ---------------------------------------------------------------------
SELECT
    CASE WHEN MaintenanceHours >= 11 THEN '>=11 hrs' ELSE '<11 hrs' END AS maint_group,
    COUNT(*)                          AS records,
    ROUND(AVG(DefectStatus) * 100, 1) AS high_defect_pct
FROM production_data
GROUP BY maint_group;

-- ---------------------------------------------------------------------
-- 4) High-defect % by production volume group
-- ---------------------------------------------------------------------
SELECT
    CASE WHEN ProductionVolume <= 300 THEN '1-Low'
         WHEN ProductionVolume <= 600 THEN '2-Medium'
         ELSE '3-High' END            AS volume_group,
    COUNT(*)                          AS records,
    ROUND(AVG(DefectStatus) * 100, 1) AS high_defect_pct
FROM production_data
GROUP BY volume_group
ORDER BY volume_group;

-- ---------------------------------------------------------------------
-- 5) Maintenance x Volume
-- ---------------------------------------------------------------------
SELECT
    CASE WHEN MaintenanceHours >= 11 THEN '>=11 hrs' ELSE '<11 hrs' END AS maint_group,
    ROUND(AVG(CASE WHEN ProductionVolume <= 300 THEN DefectStatus END) * 100, 1)             AS low_volume,
    ROUND(AVG(CASE WHEN ProductionVolume BETWEEN 301 AND 600 THEN DefectStatus END) * 100, 1) AS medium_volume,
    ROUND(AVG(CASE WHEN ProductionVolume > 600 THEN DefectStatus END) * 100, 1)              AS high_volume
FROM production_data
GROUP BY maint_group;

-- ---------------------------------------------------------------------
-- 6) Find the threshold automatically
-- ---------------------------------------------------------------------
WITH by_hour AS (
    SELECT MaintenanceHours AS hours,
           ROUND(AVG(DefectStatus) * 100, 1) AS defect_pct
    FROM production_data
    GROUP BY MaintenanceHours
),
change_data AS (
    SELECT hours,
           defect_pct,
           LAG(defect_pct) OVER (ORDER BY hours) AS prev_pct,
           ROUND(defect_pct - LAG(defect_pct) OVER (ORDER BY hours), 1) AS jump
    FROM by_hour
)
SELECT * FROM change_data
ORDER BY jump DESC
LIMIT 3; 

-- ---------------------------------------------------------------------
-- 7) Share of records in each maintenance group
-- ---------------------------------------------------------------------
WITH base AS (
    SELECT CASE WHEN MaintenanceHours >= 11 THEN '>=11 hrs' ELSE '<11 hrs' END AS maint_group,
           DefectStatus
    FROM production_data
)
SELECT maint_group,
       COUNT(*)                                            AS records,
       ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1)  AS share_pct,  -- OVER () = รวมทุกกลุ่ม
       ROUND(AVG(DefectStatus) * 100, 1)                   AS high_defect_pct
FROM base
GROUP BY maint_group;