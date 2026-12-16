-- =====================================================================
-- 01_create_table.sql
-- Project : Manufacturing Defect & Production Analysis
-- =====================================================================

CREATE DATABASE IF NOT EXISTS manufacturing_defect;
USE manufacturing_defect;

CREATE TABLE production_data (
    id                   INT AUTO_INCREMENT PRIMARY KEY,  -- รหัสแถว (สร้างอัตโนมัติ)
    ProductionVolume     INT,             -- จำนวนที่ผลิต
    ProductionCost       DECIMAL(14,6),   -- ต้นทุนการผลิต
    SupplierQuality      DECIMAL(12,6),   -- คะแนนซัพพลายเออร์ (%)
    DeliveryDelay        INT,             -- วันที่ส่งล่าช้า
    DefectRate           DECIMAL(12,6),   -- ของเสียต่อ 1,000 หน่วย
    QualityScore         DECIMAL(12,6),   -- คะแนนคุณภาพรวม
    MaintenanceHours     INT,             -- ชม.ซ่อมบำรุงต่อสัปดาห์
    DowntimePercentage   DECIMAL(12,6),   -- % เวลาหยุดทำงาน
    InventoryTurnover    DECIMAL(12,6),   -- อัตราหมุนเวียนสินค้าคงคลัง
    StockoutRate         DECIMAL(12,6),   -- อัตราขาดแคลน
    WorkerProductivity   DECIMAL(12,6),   -- ผลิตภาพพนักงาน (%)
    SafetyIncidents      INT,             -- เหตุการณ์ความปลอดภัย
    EnergyConsumption    DECIMAL(14,6),   -- พลังงานที่ใช้ (kWh)
    EnergyEfficiency     DECIMAL(12,6),   -- ประสิทธิภาพพลังงาน
    AdditiveProcessTime  DECIMAL(12,6),   -- เวลากระบวนการ additive (ชม.)
    AdditiveMaterialCost DECIMAL(14,6),   -- ต้นทุนวัสดุ additive ต่อหน่วย
    DefectStatus         TINYINT          -- 0 = ต่ำ, 1 = สูง
);