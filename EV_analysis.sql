-- View all records
SELECT *
FROM ev_market_2026;

-- Total number of records
SELECT COUNT(*) AS total_records
FROM ev_market_2026;

-- Number of unique brands
SELECT COUNT(DISTINCT brand) AS total_brands
FROM ev_market_2026;

-- Number of unique models
SELECT COUNT(DISTINCT model) AS total_models
FROM ev_market_2026;

-- Number of unique variants
SELECT COUNT(DISTINCT variant) AS total_variants
FROM ev_market_2026;

-- List available brands
SELECT DISTINCT brand
FROM ev_market_2026
ORDER BY brand;

-- List available body types
SELECT DISTINCT body_type
FROM ev_market_2026
ORDER BY body_type;

-- List available countries
SELECT DISTINCT country_of_origin
FROM ev_market_2026
ORDER BY country_of_origin;

-- List available market segments
SELECT DISTINCT market_segment
FROM ev_market_2026
ORDER BY market_segment;

-- 3. HIGHEST AND LOWEST VALUES


-- 10 highest EV prices
SELECT brand, model, price_usd, market_segment
FROM ev_market_2026
ORDER BY price_usd DESC
LIMIT 10;

-- 10 lowest EV prices
SELECT brand, model, price_usd, market_segment
FROM ev_market_2026
ORDER BY price_usd ASC
LIMIT 10;

-- 10 highest annual sales
SELECT brand, model, annual_sales_units
FROM ev_market_2026
ORDER BY annual_sales_units DESC
LIMIT 10;

-- 10 lowest annual sales
SELECT brand, model, annual_sales_units
FROM ev_market_2026
ORDER BY annual_sales_units ASC
LIMIT 10;

-- 10 EVs with the longest driving range
SELECT model, brand, range_miles
FROM ev_market_2026
ORDER BY range_miles DESC
LIMIT 10;

-- EVs with the highest price and their sales and battery capacity
SELECT brand, price_usd, annual_sales_units,
       battery_capacity_kwh, market_segment
FROM ev_market_2026
ORDER BY price_usd DESC
LIMIT 10;

-- EVs with the lowest price
SELECT brand, price_usd, annual_sales_units,
       battery_capacity_kwh, market_segment
FROM ev_market_2026
ORDER BY price_usd ASC
LIMIT 10;

-- 4. ANALYSIS BY YEAR


-- Average sales for each year
SELECT
    year,
    AVG(annual_sales_units) AS average_annual_sales
FROM ev_market_2026
GROUP BY year
ORDER BY year;

-- Total sales for each year
SELECT
    year,
    SUM(annual_sales_units) AS total_annual_sales
FROM ev_market_2026
GROUP BY year
ORDER BY year;

-- 5. BRAND-WISE ANALYSIS


-- Average customer rating for each brand
SELECT
    brand,
    AVG(customer_rating) AS average_customer_rating
FROM ev_market_2026
GROUP BY brand
ORDER BY average_customer_rating DESC;

-- Average safety rating for each brand
SELECT
    brand,
    AVG(safety_rating) AS average_safety_rating
FROM ev_market_2026
GROUP BY brand
ORDER BY average_safety_rating DESC;

-- Average price for each brand
SELECT
    brand,
    AVG(price_usd) AS average_price
FROM ev_market_2026
GROUP BY brand
ORDER BY average_price DESC;

-- Total sales for each brand
SELECT
    brand,
    SUM(annual_sales_units) AS total_sales
FROM ev_market_2026
GROUP BY brand
ORDER BY total_sales DESC;

-- Highest-selling model of each brand.
-- A brand can return more than one row if there is a tie.
SELECT
    e.brand,
    e.model,
    e.annual_sales_units
FROM ev_market_2026 e
INNER JOIN (
    SELECT brand, MAX(annual_sales_units) AS highest_sales
    FROM ev_market_2026
    GROUP BY brand
) b
    ON e.brand = b.brand
   AND e.annual_sales_units = b.highest_sales
ORDER BY e.brand;

-- 6. VARIANT-WISE ANALYSIS


-- Average safety and customer rating for each variant
SELECT
    variant,
    AVG(safety_rating) AS average_safety_rating,
    AVG(customer_rating) AS average_customer_rating
FROM ev_market_2026
GROUP BY variant
ORDER BY variant;

-- Number of EVs available in each variant
SELECT
    variant,
    COUNT(*) AS total_evs
FROM ev_market_2026
GROUP BY variant
ORDER BY total_evs DESC;

-- 7. MARKET SEGMENT ANALYSIS


-- Average safety and customer rating by market segment
SELECT
    market_segment,
    AVG(safety_rating) AS average_safety_rating,
    AVG(customer_rating) AS average_customer_rating
FROM ev_market_2026
GROUP BY market_segment
ORDER BY market_segment;

-- Average price in each market segment
SELECT
    market_segment,
    AVG(price_usd) AS average_price
FROM ev_market_2026
GROUP BY market_segment
ORDER BY average_price DESC;

-- Number of EVs in each market segment
SELECT
    market_segment,
    COUNT(*) AS total_evs
FROM ev_market_2026
GROUP BY market_segment
ORDER BY total_evs DESC;

-- Average annual sales by market segment
SELECT
    market_segment,
    AVG(annual_sales_units) AS average_sales
FROM ev_market_2026
GROUP BY market_segment
ORDER BY average_sales DESC;

-- 8. DRIVE TYPE ANALYSIS


-- Count of EVs by drive type
SELECT
    drive_type,
    COUNT(*) AS total_evs
FROM ev_market_2026
GROUP BY drive_type
ORDER BY total_evs DESC;

-- Drive type and market segment combination
SELECT
    drive_type,
    market_segment,
    COUNT(*) AS total_evs
FROM ev_market_2026
GROUP BY drive_type, market_segment
ORDER BY drive_type, total_evs DESC;

-- Average price by drive type
SELECT
    drive_type,
    AVG(price_usd) AS average_price
FROM ev_market_2026
GROUP BY drive_type
ORDER BY average_price DESC;

-- 9. CUSTOMER RATING AND WARRANTY


-- Average warranty period for each customer rating
SELECT
    customer_rating,
    AVG(warranty_years) AS average_warranty
FROM ev_market_2026
GROUP BY customer_rating
ORDER BY customer_rating;

-- Customer ratings grouped into simple rating categories
SELECT
    CASE
        WHEN customer_rating <= 1 THEN '0-1'
        WHEN customer_rating <= 2 THEN '1-2'
        WHEN customer_rating <= 3 THEN '2-3'
        WHEN customer_rating <= 4 THEN '3-4'
        ELSE '4-5'
    END AS customer_rating_category,
    COUNT(*) AS total_evs
FROM ev_market_2026
GROUP BY
    CASE
        WHEN customer_rating <= 1 THEN '0-1'
        WHEN customer_rating <= 2 THEN '1-2'
        WHEN customer_rating <= 3 THEN '2-3'
        WHEN customer_rating <= 4 THEN '3-4'
        ELSE '4-5'
    END
ORDER BY customer_rating_category;

-- 10. SALES RANGE ANALYSIS


-- Group annual sales into the same ranges used in the notebook
SELECT
    CASE
        WHEN annual_sales_units <= 10000 THEN '0-10000'
        WHEN annual_sales_units <= 20000 THEN '10001-20000'
        WHEN annual_sales_units <= 30000 THEN '20001-30000'
        WHEN annual_sales_units <= 40000 THEN '30001-40000'
        ELSE '40001-50000+'
    END AS sales_category,
    market_segment,
    COUNT(*) AS total_evs
FROM ev_market_2026
GROUP BY
    CASE
        WHEN annual_sales_units <= 10000 THEN '0-10000'
        WHEN annual_sales_units <= 20000 THEN '10001-20000'
        WHEN annual_sales_units <= 30000 THEN '20001-30000'
        WHEN annual_sales_units <= 40000 THEN '30001-40000'
        ELSE '40001-50000+'
    END,
    market_segment
ORDER BY sales_category, market_segment;

-- Average sales for each market segment
SELECT
    market_segment,
    AVG(annual_sales_units) AS average_sales
FROM ev_market_2026
GROUP BY market_segment
ORDER BY average_sales DESC;

-- 11. PRICE AND RANGE ANALYSIS

-- Group EV prices into categories and compare average driving range
SELECT
    CASE
        WHEN price_usd <= 50000 THEN '0-50000'
        WHEN price_usd <= 100000 THEN '50001-100000'
        WHEN price_usd <= 150000 THEN '100001-150000'
        WHEN price_usd <= 200000 THEN '150001-200000'
        WHEN price_usd <= 250000 THEN '200001-250000'
        ELSE '250001-300000+'
    END AS price_category,
    AVG(range_miles) AS average_range
FROM ev_market_2026
GROUP BY
    CASE
        WHEN price_usd <= 50000 THEN '0-50000'
        WHEN price_usd <= 100000 THEN '50001-100000'
        WHEN price_usd <= 150000 THEN '100001-150000'
        WHEN price_usd <= 200000 THEN '150001-200000'
        WHEN price_usd <= 250000 THEN '200001-250000'
        ELSE '250001-300000+'
    END
ORDER BY MIN(price_usd);

-- Average range for each market segment
SELECT
    market_segment,
    AVG(range_miles) AS average_range
FROM ev_market_2026
GROUP BY market_segment
ORDER BY average_range DESC;

-- 12. CHARGING SPEED ANALYSIS

-- Charging speed categories and customer ratings
SELECT
    CASE
        WHEN charging_speed_kw <= 50 THEN '0-50'
        WHEN charging_speed_kw <= 100 THEN '51-100'
        WHEN charging_speed_kw <= 150 THEN '101-150'
        WHEN charging_speed_kw <= 200 THEN '151-200'
        WHEN charging_speed_kw <= 250 THEN '201-250'
        WHEN charging_speed_kw <= 300 THEN '251-300'
        ELSE '301-350'
    END AS charging_speed_category,
    AVG(customer_rating) AS average_customer_rating,
    COUNT(*) AS total_evs
FROM ev_market_2026
GROUP BY
    CASE
        WHEN charging_speed_kw <= 50 THEN '0-50'
        WHEN charging_speed_kw <= 100 THEN '51-100'
        WHEN charging_speed_kw <= 150 THEN '101-150'
        WHEN charging_speed_kw <= 200 THEN '151-200'
        WHEN charging_speed_kw <= 250 THEN '201-250'
        WHEN charging_speed_kw <= 300 THEN '251-300'
        ELSE '301-350'
    END
ORDER BY MIN(charging_speed_kw);

-- 13. MODEL AND BRAND ANALYSIS

-- Number of models available under each brand
SELECT
    brand,
    COUNT(DISTINCT model) AS total_models
FROM ev_market_2026
GROUP BY brand
ORDER BY total_models DESC;

-- Number of models for each brand and model combination
SELECT
    brand,
    model,
    COUNT(*) AS total_records
FROM ev_market_2026
GROUP BY brand, model
ORDER BY brand, model;

-- 14. COUNTRY-WISE ANALYSIS

-- Total annual sales by country of origin
SELECT
    country_of_origin,
    SUM(annual_sales_units) AS total_sales
FROM ev_market_2026
GROUP BY country_of_origin
ORDER BY total_sales DESC;

-- Highest-selling brand/model for vehicles originating in the US
SELECT brand, model, country_of_origin, annual_sales_units
FROM ev_market_2026
WHERE country_of_origin = 'US'
ORDER BY annual_sales_units DESC
LIMIT 1;

-- Highest-selling brand/model for vehicles originating in Japan
SELECT brand, model, country_of_origin, annual_sales_units
FROM ev_market_2026
WHERE country_of_origin = 'Japan'
ORDER BY annual_sales_units DESC
LIMIT 1;

-- Highest-selling brand/model for vehicles originating in China
SELECT brand, model, country_of_origin, annual_sales_units
FROM ev_market_2026
WHERE country_of_origin = 'China'
ORDER BY annual_sales_units DESC
LIMIT 1;

-- Highest-selling brand/model for vehicles originating in South Korea
SELECT brand, model, country_of_origin, annual_sales_units
FROM ev_market_2026
WHERE country_of_origin = 'South Korea'
ORDER BY annual_sales_units DESC
LIMIT 1;

-- Highest customer-rated EV in each country
-- Ties are included if multiple EVs have the same highest rating.
SELECT
    e.country_of_origin,
    e.brand,
    e.model,
    e.customer_rating
FROM ev_market_2026 e
INNER JOIN (
    SELECT
        country_of_origin,
        MAX(customer_rating) AS highest_rating
    FROM ev_market_2026
    GROUP BY country_of_origin
) c
    ON e.country_of_origin = c.country_of_origin
   AND e.customer_rating = c.highest_rating
ORDER BY e.country_of_origin;

-- 15. BODY TYPE ANALYSIS

-- Number of unique brands in each body type
SELECT
    body_type,
    COUNT(DISTINCT brand) AS total_brands
FROM ev_market_2026
GROUP BY body_type
ORDER BY total_brands DESC;

-- Total sales by body type
SELECT
    body_type,
    SUM(annual_sales_units) AS total_sales
FROM ev_market_2026
GROUP BY body_type
ORDER BY total_sales DESC;

-- Number of EV records in each body type
SELECT
    body_type,
    COUNT(autopilot_level) AS total_evs
FROM ev_market_2026
GROUP BY body_type
ORDER BY total_evs DESC;

-- Average price and autopilot level by body type
SELECT
    body_type,
    AVG(price_usd) AS average_price,
    AVG(autopilot_level) AS average_autopilot_level
FROM ev_market_2026
GROUP BY body_type
ORDER BY body_type;

-- 16. AUTOPILOT ANALYSIS

-- Average price for each autopilot level
SELECT
    autopilot_level,
    AVG(price_usd) AS average_price
FROM ev_market_2026
GROUP BY autopilot_level
ORDER BY autopilot_level;

-- Average customer rating for each autopilot level
SELECT
    autopilot_level,
    AVG(customer_rating) AS average_customer_rating
FROM ev_market_2026
GROUP BY autopilot_level
ORDER BY autopilot_level;