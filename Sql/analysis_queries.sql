

SELECT *
FROM ad_events;


SELECT COUNT(*) AS Total_Impressions
FROM ad_events
WHERE event_type = 'Impression';


SELECT COUNT(*) AS Total_Clicks
FROM ad_events
WHERE event_type = 'Click';

SELECT COUNT(*) AS Total_Clicks
FROM ad_events
WHERE event_type = 'Click';

SELECT COUNT(*) AS Total_Purchases
FROM ad_events
WHERE event_type = 'Purchase';

SELECT
    a.ad_platform,
    COUNT(CASE WHEN e.event_type = 'Impression' THEN 1 END) AS Impressions,
    COUNT(CASE WHEN e.event_type = 'Click' THEN 1 END) AS Clicks,
    COUNT(CASE WHEN e.event_type = 'Purchase' THEN 1 END) AS Purchases
FROM ad_events e
JOIN ads a ON e.ad_id = a.ad_id
GROUP BY a.ad_platform;


SELECT
    u.user_gender,
    COUNT(CASE WHEN e.event_type = 'Click' THEN 1 END) AS Clicks,
    COUNT(CASE WHEN e.event_type = 'Purchase' THEN 1 END) AS Purchases
FROM ad_events e
JOIN users u ON e.user_id = u.user_id
GROUP BY u.user_gender;


SELECT
    u.age_group,
    COUNT(CASE WHEN e.event_type = 'Impression' THEN 1 END) AS Impressions,
    COUNT(CASE WHEN e.event_type = 'Click' THEN 1 END) AS Clicks,
    COUNT(CASE WHEN e.event_type = 'Purchase' THEN 1 END) AS Purchases
FROM ad_events e
JOIN users u ON e.user_id = u.user_id
GROUP BY u.age_group
ORDER BY u.age_group;

SELECT
    u.country,
    COUNT(CASE WHEN e.event_type = 'Impression' THEN 1 END) AS Impressions,
    COUNT(CASE WHEN e.event_type = 'Click' THEN 1 END) AS Clicks,
    COUNT(CASE WHEN e.event_type = 'Purchase' THEN 1 END) AS Purchases
FROM ad_events e
JOIN users u ON e.user_id = u.user_id
GROUP BY u.country
ORDER BY Impressions DESC;


SELECT
    c.name AS Campaign_Name,
    c.total_budget,
    COUNT(CASE WHEN e.event_type = 'Impression' THEN 1 END) AS Impressions,
    COUNT(CASE WHEN e.event_type = 'Click' THEN 1 END) AS Clicks,
    COUNT(CASE WHEN e.event_type = 'Purchase' THEN 1 END) AS Purchases
FROM ad_events e
JOIN ads a ON e.ad_id = a.ad_id
JOIN campaigns c ON a.campaign_id = c.campaign_id
GROUP BY c.campaign_id, c.name, c.total_budget
ORDER BY Impressions DESC;

SELECT
    COUNT(CASE WHEN event_type = 'Click' THEN 1 END) AS Total_Clicks,
    COUNT(CASE WHEN event_type = 'Impression' THEN 1 END) AS Total_Impressions,
    ROUND(
        100.0 * COUNT(CASE WHEN event_type = 'Click' THEN 1 END) /
        NULLIF(COUNT(CASE WHEN event_type = 'Impression' THEN 1 END), 0),
        2
    ) AS CTR
FROM ad_events;

SELECT
    event_type,
    COUNT(*) AS Total_Events
FROM ad_events
WHERE event_type IN ('Like', 'Comment', 'Share')
GROUP BY event_type;







