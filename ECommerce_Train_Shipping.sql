create database ecommerce;
use ecommerce;
select * from Train;
-- Find total on-time vs delayed shipments and their percentages
SELECT 
    `Reached.on.Time_Y.N`,
    COUNT(*) AS shipment_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM Train), 2) AS percentage
FROM Train
GROUP BY `Reached.on.Time_Y.N`;

-- Compare on-time and delayed deliveries for each transport mode
SELECT 
    Mode_of_Shipment,
    SUM(CASE WHEN `Reached.on.Time_Y.N` = 0 THEN 1 ELSE 0 END) AS OnTime,
    SUM(CASE WHEN `Reached.on.Time_Y.N` = 1 THEN 1 ELSE 0 END) AS Delay,
    ROUND(SUM(CASE WHEN `Reached.on.Time_Y.N` = 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS OnTime_Percentage
FROM Train
GROUP BY Mode_of_Shipment;

-- Do male or female customers purchase heavier items?
SELECT 
    Gender,
    AVG(Weight_in_gms) AS Avg_Weight
FROM Train
GROUP BY Gender;

-- unique warehouse blocks
select distinct(warehouse_block) from Train;

-- Count how many shipments came from each warehouse block.
select warehouse_block,count(Mode_of_shipment) from Train group by warehouse_block;

-- average cost of all products
select avg(cost_of_the_product) as AVG_Cost_Product from Train;

-- minimum and maximum product cost
select max(cost_of_the_product) as Maximum_Product_Cost,min(cost_of_the_product) as Minimum_Product_Cost from Train;

-- Show the number of shipments grouped by product importance (low, medium, high).
select product_importance,count(mode_of_shipment) from Train group by product_importance;

-- Find the top 5 highest product costs.
select * from Train order by cost_of_the_product desc limit 5;

-- Show the total discount offered grouped by warehouse block. 
select warehouse_block,sum(Discount_offered) as Discount_Offered from Train group by warehouse_block order by warehouse_block;

-- Find shipments with product weight greater than 4000 grams.
select Mode_of_shipment from Train where weight_in_gms>4000;

-- Show the average discount given for each mode of shipment.
select mode_of_shipment,avg(discount_offered) as Discount_Offered from Train group by mode_of_shipment;

-- Show customer ratings grouped by mode of shipment.
SELECT 
    customer_rating,
    mode_of_shipment,
    COUNT(*) AS total_orders
FROM Train
GROUP BY customer_rating, mode_of_shipment order by customer_rating;

-- High Product Importance Shipments
create view High_ProductImportance as select * from Train where product_importance="high";
select * from High_ProductImportance;

-- summarizing count of shipments per Warehouse_block.
create view shipments_perWarehouseblock as select Warehouse_block,count(mode_of_shipment) as Shipment_Mode from Train group by Warehouse_block;
select * from shipments_perWarehouseblock;

-- stores summary of weights
create view summary_ofweights as select warehouse_block,max(weight_in_gms) as Max_Weight,min(weight_in_gms) as Min_Weight,avg(weight_in_gms) as Avg_Weight from Train group by warehouse_block;
select * from summary_ofweights;



