# tech-instagram-influencer-analysis

# Tech Instagram Influencer Analysis

SQL and Power BI analysis of a tech Instagram influencer account (January to September 2023), built for the CodeBasics Virtual Internship.

**Goal:** find out which content brings the most reach and followers, so the Marketing Team can plan better content.

## Tools

- MySQL (MySQL Workbench) for all 10 SQL questions
- Power BI Desktop for the dashboard
- PowerPoint for the business presentation

## Dataset

Three tables in the `gdb0120` database:

| Table | What it holds |
|---|---|
| `dim_dates` | Calendar: month, weekday or weekend, week number |
| `fact_account` | Daily profile visits and new followers |
| `fact_content` | Per post: type, category, impressions, reach, shares, follows, likes, comments, saves |

Coverage: 273 days, 273 posts, 4 post types (Reel, Image, Video, Carousel), 6 categories.

## Key findings

- **Reels drive 61.6% of total reach** from only 26% of posts. Carousels give 0.7% of reach.
- **May and June brought 48% of all new followers** (67K and 77K). Both months had 14 Reels each, versus 3 to 8 in other months. This is a pattern in the data, not proof of cause.
- Even the weakest Reel (87,570 impressions) beats the best Video (73,321).
- **July likes:** Other Gadgets led with 26,519 likes. Smartwatch was lowest with 3,918.
- **Saves peaked in Q2** for five of six categories. Tech Tips had the highest Q2 saves (17,649).
- Weekend and weekday posts reach about the same on average (32.6K vs 31.7K), so format matters more than day.

## Recommendations

1. Make Reels the core format.
2. Keep the May and June Reel pace (about 14 a month).
3. Rework or reduce Carousels.
4. Back Tech Tips and Other Gadgets.
5. Next step: match the top follower days to the posts published around them.

## SQL questions covered

| # | Question | Technique |
|---|---|---|
| 1 | Unique post types | `COUNT(DISTINCT)` |
| 2 | Highest and lowest impressions per post type | `MAX`, `MIN`, `GROUP BY` |
| 3 | Weekend posts in March and April (exported to CSV) | `JOIN`, `WHERE` |
| 4 | Monthly profile visits and new followers | `JOIN`, `SUM` |
| 5 | July likes per category | CTE |
| 6 | Unique categories and count per month | `GROUP_CONCAT` |
| 7 | Reach percentage by post type | Window function |
| 8 | Quarter-wise comments and saves per category | `CASE` |
| 9 | Top 3 follower days per month | `ROW_NUMBER()` |
| 10 | Total shares by post type for a given week | Stored procedure |

## SQL output screenshots

Screenshots of the MySQL output for every question are in the [`sql_output_screenshots`](sql_output_screenshots) folder.

| # | Question | Screenshot |
|---|---|---|
| Setup | Tables in `gdb0120` | [00_show_tables.png](sql_output_screenshots/00_show_tables.png) |
| 1 | Unique post types | [Q1_unique_post_types.png](sql_output_screenshots/Q1_unique_post_types.png) |
| 2 | Highest and lowest impressions | [Q2_impressions_per_post_type.png](sql_output_screenshots/Q2_impressions_per_post_type.png) |
| 3 | Weekend posts, March and April | [Q3_weekend_posts_mar_apr.png](sql_output_screenshots/Q3_weekend_posts_mar_apr.png) |
| 4 | Monthly account statistics | [Q4_monthly_account_stats.png](sql_output_screenshots/Q4_monthly_account_stats.png) |
| 5 | July likes per category (CTE) | [Q5_july_likes_by_category.png](sql_output_screenshots/Q5_july_likes_by_category.png) |
| 6 | Categories per month | [Q6_categories_per_month.png](sql_output_screenshots/Q6_categories_per_month.png) |
| 7 | Reach percentage by post type | [Q7_reach_percentage.png](sql_output_screenshots/Q7_reach_percentage.png) |
| 8 | Quarter-wise comments and saves | [Query](sql_output_screenshots/Q8_part1_quarterly_comments_saves.png), [Result](sql_output_screenshots/Q8_part2_result.png) |
| 9 | Top 3 follower days per month | [Query](sql_output_screenshots/Q9_part1_top3_follower_days.png), [Jan to Jul](sql_output_screenshots/Q9_part2_result_jan_jul.png), [Jul to Sep](sql_output_screenshots/Q9_part3_result_jul_sep.png) |
| 10 | Stored procedure for weekly shares | [Procedure](sql_output_screenshots/Q10_part1_create_procedure.png), [Call for W5](sql_output_screenshots/Q10_part2_call_result_W5.png) |

## Power BI dashboard

The dashboard has KPI cards, followers by month, reach share by post type, July likes by category, saves by category and quarter, and a top 3 follower days table. Month and post type slicers filter the charts. The "Likes by Category" chart is fixed to July, as in question 5.

## Files

| File | Description |
|---|---|
| `Instagram_Analysis.sql` | All 10 SQL queries |
| `weekend_posts_mar_apr.csv` | Output of question 3 |
| `Instagram_Analysis_Presentation.pptx` | Business presentation |
| `instagram_analysis.pbix` | Power BI dashboard |
| `Instagram_Dashboard.pdf` | Dashboard export |
| `sql_output_screenshots/` | Screenshots of the output of every SQL query |

## How to run

1. Load `gdb0120.sql` (provided by CodeBasics) into MySQL Workbench.
2. Open `Instagram_Analysis.sql` and run the queries one by one.
3. For question 10, run the full `DELIMITER` block, then call `CALL get_shares_by_week('W5');`.

## Author

Priyanka Singh
[LinkedIn](https://linkedin.com/in/priyankasingh-data) | [GitHub](https://github.com/Ps3011github)


