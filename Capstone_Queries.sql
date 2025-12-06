--Total Quarterly Sales
-- SELECT
-- 	quarter,
-- 	SUM(grosssales) as revenue,
-- 	SUM(numprodboughttogether) as units_sold
-- FROM 
-- 	salesbyorder
-- GROUP BY quarter
-- ORDER BY quarter ASC

--Top Discounts

-- SELECT
-- 	d.discountid as discount_id,
-- 	d.discountclass  as discount_class,
-- 	d.discounttitle as discount_title,
-- 	COUNT(sbo.discountid) as discount_count
-- FROM
-- 	salesbyorder as sbo
-- JOIN 
-- 	discounts as d on sbo.discountid = d.discountid
-- GROUP BY discount_id
-- ORDER BY discount_count DESC
-- LIMIT 5

--Sales by Location

-- SELECT
-- 	pos.poslocationname as pos_location,
-- 	SUM(sbo.grosssales) as total_sales,
-- 	SUM(sbo.numprodboughttogether) as units_sold
-- FROM
-- 	salesbyorder as sbo
-- JOIN 
-- 	pos as pos on sbo.poslocationid = pos.poslocationid
-- GROUP BY pos_location

--Total Revenue
-- SELECT SUM(grosssales) FROM salesbyorder

--Total Orders
-- SELECT COUNT(DISTINCT saleid) FROM salesbyorder

--Top Performing Products
-- SELECT 
-- 	p.producttitleatsale as product_name,
-- 	SUM(sbp.grosssales) as total_sales
-- FROM
-- 	salesbyproduct as sbp
-- JOIN products as p on sbp.productid = p.productid
-- GROUP BY product_name
-- ORDER BY total_sales DESC
-- LIMIT 6

--Top Speckled (by units sold)
-- SELECT
-- 	p.producttitleatsale as product_name,
-- 	SUM(sbp.numprodboughttogether) as units_sold
-- FROM salesbyproduct as sbp
-- JOIN products as p ON sbp.productid = p.productid
-- WHERE producttitleatsale LIKE '%Speckled%'
-- GROUP BY product_name
-- ORDER BY units_sold DESC
-- LIMIT 10;

--Top Pure Solids (by units sold)
-- SELECT
-- 	p.producttitleatsale as product_name,
-- 	SUM(sbp.numprodboughttogether) as units_sold
-- FROM salesbyproduct as sbp
-- JOIN products as p ON sbp.productid = p.productid
-- WHERE producttitleatsale LIKE '%PURE Solids%'
-- GROUP BY product_name
-- ORDER BY units_sold DESC
-- LIMIT 10;



