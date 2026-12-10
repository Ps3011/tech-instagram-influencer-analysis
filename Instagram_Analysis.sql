USE gdb0120;
SHOW TABLES;

-- Q1: Unique post types in fact_content
SELECT COUNT(DISTINCT post_type) AS unique_post_types
FROM fact_content;

-- Q2: Highest and lowest impressions per post type
SELECT
    post_type,
    MAX(impressions) AS highest_impressions,
    MIN(impressions) AS lowest_impressions
FROM fact_content
GROUP BY post_type
ORDER BY highest_impressions DESC;

-- Q3: Weekend posts in March and April
SELECT fc.*
FROM fact_content fc
JOIN dim_dates dd ON fc.date = dd.date
WHERE dd.weekday_or_weekend = 'Weekend'
  AND dd.month_name IN ('March', 'April')
ORDER BY fc.date;

-- Q4: Monthly account statistics
SELECT
    dd.month_name,
    SUM(fa.profile_visits) AS total_profile_visits,
    SUM(fa.new_followers) AS total_new_followers
FROM fact_account fa
JOIN dim_dates dd ON fa.date = dd.date
GROUP BY dd.month_name
ORDER BY MIN(fa.date);

-- Q5: Total likes per post category in July (using CTE)
WITH july_likes AS (
    SELECT
        fc.post_category,
        SUM(fc.likes) AS total_likes
    FROM fact_content fc
    JOIN dim_dates dd ON fc.date = dd.date
    WHERE dd.month_name = 'July'
    GROUP BY fc.post_category
)
SELECT post_category, total_likes
FROM july_likes
ORDER BY total_likes DESC;

-- Q6: Unique post categories and count per month
SELECT
    dd.month_name,
    GROUP_CONCAT(DISTINCT fc.post_category ORDER BY fc.post_category) AS post_category_names,
    COUNT(DISTINCT fc.post_category) AS post_category_count
FROM fact_content fc
JOIN dim_dates dd ON fc.date = dd.date
GROUP BY dd.month_name
ORDER BY MIN(fc.date);

-- Q7: Reach percentage by post type
SELECT
    post_type,
    SUM(reach) AS total_reach,
    ROUND(SUM(reach) * 100.0 / SUM(SUM(reach)) OVER (), 2) AS reach_percentage
FROM fact_content
GROUP BY post_type
ORDER BY total_reach DESC;

-- Q8: Quarter-wise comments and saves per post category
SELECT
    fc.post_category,
    CASE
        WHEN dd.month_name IN ('January', 'February', 'March') THEN 'Q1'
        WHEN dd.month_name IN ('April', 'May', 'June') THEN 'Q2'
        WHEN dd.month_name IN ('July', 'August', 'September') THEN 'Q3'
    END AS quarter,
    SUM(fc.comments) AS total_comments,
    SUM(fc.saves) AS total_saves
FROM fact_content fc
JOIN dim_dates dd ON fc.date = dd.date
GROUP BY fc.post_category, quarter
ORDER BY fc.post_category, quarter;

-- Q9: Top 3 dates per month by new followers
WITH ranked_dates AS (
    SELECT
        dd.month_name AS month,
        fa.date AS date,
        fa.new_followers AS new_followers,
        ROW_NUMBER() OVER (
            PARTITION BY dd.month_name
            ORDER BY fa.new_followers DESC
        ) AS rn
    FROM fact_account fa
    JOIN dim_dates dd ON fa.date = dd.date
)
SELECT month, date, new_followers
FROM ranked_dates
WHERE rn <= 3
ORDER BY MONTH(date), new_followers DESC;

-- Q10: Stored procedure for total shares by post type for a given week
USE gdb0120;

DROP PROCEDURE IF EXISTS get_shares_by_week;

DELIMITER //

CREATE PROCEDURE get_shares_by_week(IN p_week_no VARCHAR(10))
BEGIN
    SELECT
        fc.post_type,
        SUM(fc.shares) AS total_shares
    FROM fact_content fc
    JOIN dim_dates dd ON fc.date = dd.date
    WHERE dd.week_no = p_week_no
    GROUP BY fc.post_type
    ORDER BY total_shares DESC;
END //

DELIMITER ;

CALL get_shares_by_week('W5');