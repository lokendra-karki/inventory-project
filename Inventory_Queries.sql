-- Inventory Health Project: SQL queries (public sample dataset, 990 products)

-- 1. Row count (finding: 990 products)
SELECT COUNT(*) FROM inventory;

-- 2. Low-stock items by category (finding: Fruits & Vegetables has the most low-stock items, 150 of 332)
SELECT Category,
       COUNT(*) AS total_products,
       SUM(CASE WHEN Low_Stock = 'Yes' THEN 1 ELSE 0 END) AS low_stock_items
FROM inventory
GROUP BY Category
ORDER BY low_stock_items DESC;

-- 3. Low-stock rate by category (finding: Grains & Pulses 52.5% and Oils & Fats 51.9% are highest; overall rate is about 47%)
SELECT Category,
       COUNT(*) AS total_products,
       SUM(CASE WHEN Low_Stock = 'Yes' THEN 1 ELSE 0 END) AS low_stock_items,
       ROUND(100.0 * SUM(CASE WHEN Low_Stock = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS low_stock_pct
FROM inventory
GROUP BY Category
ORDER BY low_stock_pct DESC;

-- 4. Low stock by status (finding: 140 Active and 158 Backordered products are at or below reorder level)
SELECT Status,
       COUNT(*) AS total_products,
       SUM(CASE WHEN Low_Stock = 'Yes' THEN 1 ELSE 0 END) AS low_stock_items
FROM inventory
GROUP BY Status
ORDER BY low_stock_items DESC;

-- 5. Top 10 shortages among Active products (finding: Basmati Rice and Haddock are 76 units below reorder level)
SELECT Product_Name,
       Category,
       Stock_Quantity,
       Reorder_Level,
       Reorder_Level - Stock_Quantity AS shortage
FROM inventory
WHERE Low_Stock = 'Yes' AND Status = 'Active'
ORDER BY shortage DESC
LIMIT 10;