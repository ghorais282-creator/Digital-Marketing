CREATE DATABASE market;
USE market;
SELECT * FROM market.marketing;
SELECT 
	DISTINCT campaign_name,
     campaign_id
 FROM market.marketing;
 SELECT 
    DISTINCT campaign_id,
    campaign_name
 FROM market.marketing;
 
-- Overall ROMI

SELECT 100*(SUM(revenue)-SUM(mark_spent))/SUM(mark_spent) AS Overall_ROMI
FROM market.marketing;

-- ROMI by campaigns

SELECT 
	campaign_name,
    campaign_id,
    100*(SUM(revenue)-SUM(mark_spent))/SUM(mark_spent) AS ROMI
FROM market.marketing
GROUP BY campaign_name,campaign_id
ORDER BY ROMI DESC;

-- Date in which max spend

SELECT DATE(c_date) AS 'Date', mark_spent FROM market.marketing ORDER BY mark_spent DESC LIMIT 1;

-- Date in which max revenue

SELECT DATE(c_date) AS 'Date', mark_spent,revenue FROM market.marketing ORDER BY revenue DESC LIMIT 1;

-- When Conversion rates are high and lolw

SELECT 
	DATE(c_date) AS 'Date',
    IFNULL(100*leads/clicks,0) AS Conversion_rate_1,
    IFNULL(100*orders/leads,0) AS Conversion_rate_2
FROM market.marketing
ORDER BY Conversion_rate_1 DESC,Conversion_rate_2 DESC
LIMIT 1 ;
SELECT 
	DATE(c_date) AS 'Date',
    IFNULL(100*leads/clicks,0) AS Conversion_rate_1,
    IFNULL(100*orders/leads,0) AS Conversion_rate_2
FROM market.marketing
ORDER BY Conversion_rate_2 DESC,Conversion_rate_1 DESC
LIMIT 1 ;
SELECT 
	DATE(c_date) AS 'Date',
    IFNULL(100*leads/clicks,0) AS Conversion_rate_1,
    IFNULL(100*orders/leads,0) AS Conversion_rate_2
FROM market.marketing
ORDER BY Conversion_rate_1 ,Conversion_rate_2 
LIMIT 1 ;
SELECT 
	DATE(c_date) AS 'Date',
    IFNULL(100*leads/clicks,0) AS Conversion_rate_1,
    IFNULL(100*orders/leads,0) AS Conversion_rate_2
FROM market.marketing
ORDER BY Conversion_rate_2 ,Conversion_rate_1 
LIMIT 1 ;

-- Average order value
SELECT
	DATE(c_date),
    IFNULL(ROUND(revenue/orders,2),0) AS AOV 
FROM market.marketing;


-- When buyers are more active

SELECT 
	DATE(c_date) AS 'Date',
    SUM(orders) AS total_orders
FROM market.marketing
GROUP BY c_date
ORDER BY SUM(orders) DESC;

-- campaign's ROI , ROA, CTR, Conversion rate 1, Conversion rate 2, AOV, CTR, CPC, CPL, CAC
SELECT 
    campaign_name,
    SUM(revenue) AS T_revenue,
    SUM(mark_spent) AS T_spent,
    100*(SUM(revenue)-SUM(mark_spent))/SUM(mark_spent) AS ROI,
    100*(SUM(revenue)/SUM(mark_spent)) AS ROA,
    100*(SUM(clicks)/SUM(impressions)) AS CTR,
    100*(SUM(leads)/SUM(clicks)) AS Con_1,
    100*(SUM(orders)/SUM(leads)) AS Con_2,
    SUM(revenue)/SUM(orders) AS AOV,
    SUM(mark_spent)/SUM(clicks) AS CPC,
    SUM(mark_spent)/SUM(leads) AS CPL,
    SUM(mark_spent)/SUM(orders) AS CAC
FROM market.marketing
GROUP BY campaign_name
ORDER BY T_revenue DESC;
SELECT 
	DATE(c_date),
    DAYNAME(c_date)
FROM market.marketing;

SELECT
	id AS Id,
    DATE(c_date) AS 'Date',
    campaign_name AS CampaignName,
    campaign_id AS CampaignId,
    category AS Category,
    impressions AS Impressions,
    mark_spent AS Cost,
    clicks AS Clicks,
    leads AS Leads,
    orders AS Orders,
    revenue AS Revenue
FROM market.marketing