-- AFTERHOURS_ | Akshat Chadha | Pollstar 2023 year-end sample
-- SQLite | 11 business questions | Concert reports only
--
-- Open a database with the concert_reports table in DB Browser for SQLite, then open this file
-- in Execute SQL. Highlight ONE whole block from WITH or SELECT through the
-- final semicolon and run the selection. Every block works independently.
-- The repeated WITH sections define temporary results for that query alone.
-- No tables or views are created, changed or deleted.
--
-- One report may cover several shows. Gross is in USD. Gross per ticket
-- is revenue divided by tickets sold. It is not a listed ticket price.
-- The results describe the sample, not the entire concert industry.
-- Baseline for checking the report with filters cleared.
WITH concerts AS (
    SELECT * FROM concert_reports WHERE event_type = 'Concert'
)
SELECT COUNT(*) AS reports, SUM(show_count) AS shows, SUM(tickets_sold) AS tickets,
       SUM(gross_usd) AS gross_usd, ROUND(1.0*SUM(gross_usd)/SUM(tickets_sold),2) AS usd_per_ticket
FROM concerts;


-- ==========================================================================
-- 1. Which cities led on shows, tickets and gross revenue?
-- Rank the three metrics separately. Do not select a single artist for a whole city.
-- Page 01. RANK preserves ties. The report shows six rows per chart.
WITH concerts AS (
    SELECT * FROM concert_reports WHERE event_type = 'Concert'
),
city_totals AS (
    SELECT city, state_or_province, country, SUM(show_count) AS shows,
           SUM(tickets_sold) AS tickets, SUM(gross_usd) AS gross,
           SUM(gross_usd) * 1.0 / NULLIF(SUM(tickets_sold),0) AS usd_per_ticket
    FROM concerts GROUP BY city, state_or_province, country
)
SELECT *, RANK() OVER (ORDER BY shows DESC) AS show_rank,
       RANK() OVER (ORDER BY tickets DESC) AS ticket_rank,
       RANK() OVER (ORDER BY gross DESC) AS gross_rank
FROM city_totals ORDER BY gross_rank, city;

-- Page 06. Each metric uses the same two markets.
WITH concerts AS (
    SELECT * FROM concert_reports WHERE event_type = 'Concert'
),
city_totals AS (
    SELECT city, state_or_province, country, SUM(show_count) AS shows,
           SUM(tickets_sold) AS tickets, SUM(gross_usd) AS gross,
           SUM(gross_usd) * 1.0 / NULLIF(SUM(tickets_sold),0) AS usd_per_ticket
    FROM concerts GROUP BY city, state_or_province, country
)
SELECT city, shows, tickets, gross, ROUND(usd_per_ticket,2) AS usd_per_ticket
FROM city_totals WHERE city IN ('Mexico City','Las Vegas') ORDER BY gross DESC;

-- Page 01 trend. Assign every show in the report to its first month.
WITH concerts AS (
    SELECT * FROM concert_reports WHERE event_type = 'Concert'
)
SELECT SUBSTR(start_date,1,7) AS report_month, SUM(show_count) AS shows
FROM concerts GROUP BY report_month ORDER BY report_month;


-- ==========================================================================
-- 2. Who played the most shows? One row may cover several performances.
WITH concerts AS (
    SELECT * FROM concert_reports WHERE event_type = 'Concert'
),
artist_totals AS (
    SELECT artist, SUM(show_count) AS shows, SUM(tickets_sold) AS tickets,
           SUM(gross_usd) AS gross, COUNT(*) AS reports
    FROM concerts GROUP BY artist
)
SELECT * FROM artist_totals ORDER BY shows DESC, artist LIMIT 6;

WITH concerts AS (
    SELECT * FROM concert_reports WHERE event_type = 'Concert'
),
artist_totals AS (
    SELECT artist, SUM(show_count) AS shows, SUM(tickets_sold) AS tickets,
           SUM(gross_usd) AS gross, COUNT(*) AS reports
    FROM concerts GROUP BY artist
)
SELECT * FROM artist_totals ORDER BY tickets DESC, artist LIMIT 6;


-- ==========================================================================
-- 3. Who visited the most distinct cities?
-- Include province and country so cities with matching names stay separate.
WITH concerts AS (
    SELECT * FROM concert_reports WHERE event_type = 'Concert'
),
stops AS (
    SELECT DISTINCT artist, country, state_or_province, city FROM concerts
)
SELECT artist, COUNT(*) AS cities_visited
FROM stops GROUP BY artist ORDER BY cities_visited DESC, artist LIMIT 6;

-- Page 02 check. Did acts that visited more cities also sell more tickets?
-- Pearson correlation across all acts: 1 is a perfect match, 0 is no link.
WITH stops AS (
    SELECT artist, city, state_or_province, country, SUM(tickets_sold) AS tickets
    FROM concert_reports WHERE event_type = 'Concert'
    GROUP BY artist, city, state_or_province, country
),
acts AS (
    SELECT artist, COUNT(*) AS cities, SUM(tickets) AS tickets
    FROM stops GROUP BY artist
)
SELECT COUNT(*) AS acts,
       ROUND((AVG(1.0*cities*tickets) - AVG(cities)*AVG(tickets))
             / SQRT((AVG(1.0*cities*cities) - AVG(cities)*AVG(cities))
                  * (AVG(1.0*tickets*tickets) - AVG(tickets)*AVG(tickets))), 2) AS correlation
FROM acts;


-- ==========================================================================
-- 4. Where did each artist play most often? Who played in a selected city?
WITH concerts AS (
    SELECT * FROM concert_reports WHERE event_type = 'Concert'
),
artist_city AS (
    WITH stops AS (
        SELECT artist, city, state_or_province, country, SUM(show_count) AS shows,
               SUM(tickets_sold) AS tickets, COUNT(DISTINCT venue) AS venues
        FROM concerts GROUP BY artist, city, state_or_province, country
    )
    SELECT *, RANK() OVER (PARTITION BY artist ORDER BY shows DESC) AS stop_rank
    FROM stops
)
SELECT * FROM artist_city WHERE stop_rank = 1 ORDER BY shows DESC, tickets DESC;

-- Change London and its country to inspect another market.
WITH concerts AS (
    SELECT * FROM concert_reports WHERE event_type = 'Concert'
),
artist_city AS (
    WITH stops AS (
        SELECT artist, city, state_or_province, country, SUM(show_count) AS shows,
               SUM(tickets_sold) AS tickets, COUNT(DISTINCT venue) AS venues
        FROM concerts GROUP BY artist, city, state_or_province, country
    )
    SELECT *, RANK() OVER (PARTITION BY artist ORDER BY shows DESC) AS stop_rank
    FROM stops
)
SELECT * FROM artist_city WHERE city='London' AND country='United Kingdom'
ORDER BY shows DESC, tickets DESC;


-- ==========================================================================
-- 5. Which venues did each artist play and how well did those shows sell?
-- Keep commercial totals even when a report's percentage is unusable.
WITH concerts AS (
    SELECT * FROM concert_reports WHERE event_type = 'Concert'
),
artist_venue AS (
    SELECT artist, venue, city, state_or_province, country, SUM(show_count) AS shows,
           SUM(tickets_sold) AS tickets, SUM(gross_usd) AS gross,
           AVG(CASE WHEN reported_sell_through_pct BETWEEN 0 AND 100
                    THEN reported_sell_through_pct END) AS avg_sold_pct
    FROM concerts GROUP BY artist, venue, city, state_or_province, country
)
SELECT * FROM artist_venue ORDER BY artist, tickets DESC;

WITH concerts AS (
    SELECT * FROM concert_reports WHERE event_type = 'Concert'
),
artist_venue AS (
    SELECT artist, venue, city, state_or_province, country, SUM(show_count) AS shows,
           SUM(tickets_sold) AS tickets, SUM(gross_usd) AS gross,
           AVG(CASE WHEN reported_sell_through_pct BETWEEN 0 AND 100
                    THEN reported_sell_through_pct END) AS avg_sold_pct
    FROM concerts GROUP BY artist, venue, city, state_or_province, country
)
SELECT * FROM artist_venue WHERE artist='Coldplay' ORDER BY tickets DESC LIMIT 6;


-- ==========================================================================
-- 6. How did reported sell-through vary by venue and configured capacity?
-- 6a. Each valid report has equal weight, regardless of its number of shows.
WITH concerts AS (
    SELECT * FROM concert_reports WHERE event_type = 'Concert'
),
valid_sales AS (
    SELECT * FROM concerts WHERE reported_sell_through_pct BETWEEN 0 AND 100
)
SELECT venue, city, state_or_province, country, COUNT(*) AS valid_reports,
       SUM(show_count) AS valid_shows, ROUND(AVG(reported_sell_through_pct),2) AS avg_sold_pct
FROM valid_sales GROUP BY venue, city, state_or_province, country
ORDER BY valid_shows DESC, venue;

-- 6b. At 100% means the source marked the report as 100%.
WITH concerts AS (
    SELECT *,
           1.0 * gross_usd / NULLIF(tickets_sold, 0) AS gross_per_ticket,
           CASE WHEN reported_capacity >= 60000 THEN '60k+'
                WHEN reported_capacity >= 40000 THEN '40k–59,999'
                WHEN reported_capacity >= 20000 THEN '20k–39,999'
                WHEN reported_capacity > 0 THEN 'Under 20k' END AS capacity_band
    FROM concert_reports
    WHERE event_type = 'Concert'
),
valid_sales AS (
    SELECT * FROM concerts WHERE reported_sell_through_pct BETWEEN 0 AND 100
)
SELECT capacity_band, COUNT(*) AS valid_reports, SUM(show_count) AS valid_shows,
       SUM(reported_sell_through_pct=100) AS at_100,
       ROUND(100.0*SUM(reported_sell_through_pct=100)/COUNT(*),1) AS full_share_pct,
       ROUND(AVG(reported_sell_through_pct),2) AS avg_sold_pct
FROM valid_sales WHERE capacity_band IS NOT NULL
GROUP BY capacity_band ORDER BY MIN(reported_capacity);


-- ==========================================================================
-- 7. Within similar capacities, did higher gross per ticket coincide with higher sell-through?
-- NTILE splits sorted reports in half within each band. The lower half gets any extra row.
WITH concerts AS (
    SELECT *,
           1.0 * gross_usd / NULLIF(tickets_sold, 0) AS gross_per_ticket,
           CASE WHEN reported_capacity >= 60000 THEN '60k+'
                WHEN reported_capacity >= 40000 THEN '40k–59,999'
                WHEN reported_capacity >= 20000 THEN '20k–39,999'
                WHEN reported_capacity > 0 THEN 'Under 20k' END AS capacity_band
    FROM concert_reports
    WHERE event_type = 'Concert'
),
valid_sales AS (
    SELECT * FROM concerts WHERE reported_sell_through_pct BETWEEN 0 AND 100
),
price_halves AS (
    SELECT *, NTILE(2) OVER (
        PARTITION BY capacity_band ORDER BY gross_per_ticket, pollstar_rank
    ) AS price_half
    FROM valid_sales WHERE capacity_band IS NOT NULL AND gross_per_ticket IS NOT NULL
),
halves AS (
    SELECT capacity_band, MIN(reported_capacity) AS band_start,
           COUNT(CASE WHEN price_half=1 THEN 1 END) AS lower_n,
           COUNT(CASE WHEN price_half=2 THEN 1 END) AS higher_n,
           MIN(CASE WHEN price_half=1 THEN gross_per_ticket END) AS lower_min,
           MAX(CASE WHEN price_half=1 THEN gross_per_ticket END) AS lower_max,
           MIN(CASE WHEN price_half=2 THEN gross_per_ticket END) AS higher_min,
           MAX(CASE WHEN price_half=2 THEN gross_per_ticket END) AS higher_max,
           AVG(CASE WHEN price_half=1 THEN reported_sell_through_pct END) AS lower_avg,
           AVG(CASE WHEN price_half=2 THEN reported_sell_through_pct END) AS higher_avg
    FROM price_halves GROUP BY capacity_band
)
SELECT capacity_band, lower_n, higher_n, ROUND(lower_min,2) AS lower_min_usd,
       ROUND(lower_max,2) AS lower_max_usd, ROUND(higher_min,2) AS higher_min_usd,
       ROUND(higher_max,2) AS higher_max_usd, ROUND(lower_avg,2) AS lower_pct,
       ROUND(higher_avg,2) AS higher_pct, ROUND(higher_avg-lower_avg,2) AS gap_pp
FROM halves ORDER BY band_start;


-- ==========================================================================
-- 8. What percentage of reported gross came from the ten highest-grossing acts?
-- Keep joint bills together. Alphabetical order breaks ties.
WITH concerts AS (
    SELECT * FROM concert_reports WHERE event_type = 'Concert'
),
artist_revenue AS (
    WITH totals AS (
        SELECT artist, SUM(show_count) AS shows, SUM(gross_usd) AS gross
        FROM concerts GROUP BY artist
    )
    SELECT ROW_NUMBER() OVER (ORDER BY gross DESC, artist) AS revenue_rank,
           artist, shows, gross,
           100.0 * gross / NULLIF(SUM(gross) OVER (), 0) AS share_pct
    FROM totals
)
SELECT revenue_rank, artist, shows, gross, ROUND(share_pct, 2) AS share_pct
FROM artist_revenue WHERE revenue_rank <= 10 ORDER BY revenue_rank;

WITH concerts AS (
    SELECT * FROM concert_reports WHERE event_type = 'Concert'
),
artist_revenue AS (
    WITH totals AS (
        SELECT artist, SUM(show_count) AS shows, SUM(gross_usd) AS gross
        FROM concerts GROUP BY artist
    )
    SELECT ROW_NUMBER() OVER (ORDER BY gross DESC, artist) AS revenue_rank,
           artist, shows, gross,
           100.0 * gross / NULLIF(SUM(gross) OVER (), 0) AS share_pct
    FROM totals
)
SELECT SUM(gross) AS top_10_gross, ROUND(SUM(share_pct), 2) AS top_10_share_pct
FROM artist_revenue WHERE revenue_rank <= 10;


-- ==========================================================================
-- 9. Which venues earned the most per show? Total gross divided by total shows
-- accounts for reports with multiple nights. The second ranking tests a three-show cutoff.
WITH concerts AS (
    SELECT * FROM concert_reports WHERE event_type = 'Concert'
),
venue_yield AS (
    SELECT venue, city, state_or_province, country, COUNT(*) AS reports,
           SUM(show_count) AS shows, SUM(gross_usd) AS gross,
           1.0 * SUM(gross_usd) / NULLIF(SUM(show_count), 0) AS gross_per_show
    FROM concerts
    GROUP BY venue, city, state_or_province, country
)
SELECT * FROM venue_yield ORDER BY gross_per_show DESC, venue LIMIT 10;

-- Compare the ranking after requiring at least three shows per venue.
SELECT venue, city, state_or_province, country, SUM(show_count) AS shows,
       SUM(gross_usd) AS gross,
       ROUND(1.0 * SUM(gross_usd) / NULLIF(SUM(show_count), 0), 2) AS gross_per_show
FROM concert_reports
WHERE event_type = 'Concert'
GROUP BY venue, city, state_or_province, country
HAVING SUM(show_count) >= 3
ORDER BY gross_per_show DESC, venue
LIMIT 10;

-- Page 08. Reproduce every minimum-show option, including ties at the top.
WITH concerts AS (
    SELECT * FROM concert_reports WHERE event_type = 'Concert'
),
venue_yield AS (
    SELECT venue, city, state_or_province, country, COUNT(*) AS reports,
           SUM(show_count) AS shows, SUM(gross_usd) AS gross,
           1.0 * SUM(gross_usd) / NULLIF(SUM(show_count), 0) AS gross_per_show
    FROM concerts
    GROUP BY venue, city, state_or_province, country
),
cutoffs(min_shows) AS (VALUES (1),(2),(3),(5),(10)),
rankings AS (
    SELECT min_shows, venue, city, shows, gross_per_show,
           COUNT(*) OVER (PARTITION BY min_shows) AS qualifying_venues,
           RANK() OVER (PARTITION BY min_shows ORDER BY gross_per_show DESC) AS place
    FROM cutoffs JOIN venue_yield ON shows >= min_shows
)
SELECT * FROM rankings WHERE place=1 ORDER BY min_shows;


-- ==========================================================================
-- 10. What share of each city's reported revenue came from its largest act?
-- A single act in the sample gives 100% by construction. See acts before comparing cities.
WITH concerts AS (
    SELECT * FROM concert_reports WHERE event_type = 'Concert'
),
city_dependence AS (
    WITH bills AS (
        SELECT country, state_or_province, city, artist, SUM(gross_usd) AS act_gross
        FROM concerts GROUP BY country, state_or_province, city, artist
    ), ranked AS (
        SELECT *, COUNT(*) OVER market AS acts, SUM(act_gross) OVER market AS city_gross,
               ROW_NUMBER() OVER (market ORDER BY act_gross DESC, artist) AS position
        FROM bills
        WINDOW market AS (PARTITION BY country, state_or_province, city)
    )
    SELECT city, state_or_province, country, acts, artist AS leading_act, act_gross, city_gross,
           100.0 * act_gross / NULLIF(city_gross, 0) AS lead_share_pct
    FROM ranked WHERE position = 1
)
SELECT * FROM city_dependence ORDER BY city_gross DESC;

WITH concerts AS (
    SELECT * FROM concert_reports WHERE event_type = 'Concert'
),
city_dependence AS (
    WITH bills AS (
        SELECT country, state_or_province, city, artist, SUM(gross_usd) AS act_gross
        FROM concerts GROUP BY country, state_or_province, city, artist
    ), ranked AS (
        SELECT *, COUNT(*) OVER market AS acts, SUM(act_gross) OVER market AS city_gross,
               ROW_NUMBER() OVER (market ORDER BY act_gross DESC, artist) AS position
        FROM bills
        WINDOW market AS (PARTITION BY country, state_or_province, city)
    )
    SELECT city, state_or_province, country, acts, artist AS leading_act, act_gross, city_gross,
           100.0 * act_gross / NULLIF(city_gross, 0) AS lead_share_pct
    FROM ranked WHERE position = 1
)
SELECT * FROM city_dependence WHERE acts > 1 ORDER BY lead_share_pct DESC LIMIT 10;

-- Page 07. Set the cutoff to 1, 2, 3 or 5. The artist ranking remains independent.
WITH concerts AS (
    SELECT * FROM concert_reports WHERE event_type = 'Concert'
),
city_dependence AS (
    WITH bills AS (
        SELECT country, state_or_province, city, artist, SUM(gross_usd) AS act_gross
        FROM concerts GROUP BY country, state_or_province, city, artist
    ), ranked AS (
        SELECT *, COUNT(*) OVER market AS acts, SUM(act_gross) OVER market AS city_gross,
               ROW_NUMBER() OVER (market ORDER BY act_gross DESC, artist) AS position
        FROM bills
        WINDOW market AS (PARTITION BY country, state_or_province, city)
    )
    SELECT city, state_or_province, country, acts, artist AS leading_act, act_gross, city_gross,
           100.0 * act_gross / NULLIF(city_gross, 0) AS lead_share_pct
    FROM ranked WHERE position = 1
),
settings(min_acts) AS (VALUES (2))
SELECT city, country, acts, leading_act, city_gross, ROUND(lead_share_pct,2) AS lead_pct,
       COUNT(*) OVER () AS cities_included
FROM city_dependence JOIN settings ON acts>=min_acts ORDER BY city_gross DESC;


-- ==========================================================================
-- 11. How sensitive are the findings to unusual reports?
-- Compare the full sample with a scenario excluding only the flagged Mostro report in Rome.
-- The original report stays in the database and the main analysis.
WITH concerts AS (
    SELECT *,
           1.0 * gross_usd / NULLIF(tickets_sold, 0) AS gross_per_ticket,
           CASE WHEN reported_capacity >= 60000 THEN '60k+'
                WHEN reported_capacity >= 40000 THEN '40k–59,999'
                WHEN reported_capacity >= 20000 THEN '20k–39,999'
                WHEN reported_capacity > 0 THEN 'Under 20k' END AS capacity_band
    FROM concert_reports
    WHERE event_type = 'Concert'
),
sensitivity AS (
    WITH scenarios AS (
        SELECT 'All reports' AS scenario, * FROM concerts
        UNION ALL
        SELECT 'Without Rome flag', * FROM concerts
        WHERE NOT (pollstar_rank = 216 AND artist = 'Mostro' AND city = 'Rome')
    )
    SELECT scenario, capacity_band, COUNT(*) AS reports, AVG(gross_per_ticket) AS report_mean,
           SUM(gross_usd) * 1.0 / NULLIF(SUM(tickets_sold), 0) AS weighted_per_ticket,
           MAX(gross_per_ticket) AS maximum
    FROM scenarios GROUP BY scenario, capacity_band
    UNION ALL
    SELECT scenario, 'All bands', COUNT(*), AVG(gross_per_ticket),
           SUM(gross_usd) * 1.0 / NULLIF(SUM(tickets_sold), 0), MAX(gross_per_ticket)
    FROM scenarios GROUP BY scenario
)
SELECT scenario, reports, ROUND(report_mean, 2) AS average_per_report,
       ROUND(weighted_per_ticket, 2) AS weighted_gross_per_ticket,
       ROUND(maximum, 2) AS maximum_gross_per_ticket
FROM sensitivity
WHERE capacity_band = 'All bands'
ORDER BY scenario;

-- Compare the full sample with the smallest capacity band.
WITH concerts AS (
    SELECT *,
           1.0 * gross_usd / NULLIF(tickets_sold, 0) AS gross_per_ticket,
           CASE WHEN reported_capacity >= 60000 THEN '60k+'
                WHEN reported_capacity >= 40000 THEN '40k–59,999'
                WHEN reported_capacity >= 20000 THEN '20k–39,999'
                WHEN reported_capacity > 0 THEN 'Under 20k' END AS capacity_band
    FROM concert_reports
    WHERE event_type = 'Concert'
),
sensitivity AS (
    WITH scenarios AS (
        SELECT 'All reports' AS scenario, * FROM concerts
        UNION ALL
        SELECT 'Without Rome flag', * FROM concerts
        WHERE NOT (pollstar_rank = 216 AND artist = 'Mostro' AND city = 'Rome')
    )
    SELECT scenario, capacity_band, COUNT(*) AS reports, AVG(gross_per_ticket) AS report_mean,
           SUM(gross_usd) * 1.0 / NULLIF(SUM(tickets_sold), 0) AS weighted_per_ticket,
           MAX(gross_per_ticket) AS maximum
    FROM scenarios GROUP BY scenario, capacity_band
    UNION ALL
    SELECT scenario, 'All bands', COUNT(*), AVG(gross_per_ticket),
           SUM(gross_usd) * 1.0 / NULLIF(SUM(tickets_sold), 0), MAX(gross_per_ticket)
    FROM scenarios GROUP BY scenario
)
SELECT * FROM sensitivity WHERE capacity_band IN ('All bands','Under 20k')
ORDER BY capacity_band, scenario;

-- Separate sensitivity check for the 60k+ sell-through finding. 80% is a scenario cutoff.
WITH concerts AS (
    SELECT *,
           1.0 * gross_usd / NULLIF(tickets_sold, 0) AS gross_per_ticket,
           CASE WHEN reported_capacity >= 60000 THEN '60k+'
                WHEN reported_capacity >= 40000 THEN '40k–59,999'
                WHEN reported_capacity >= 20000 THEN '20k–39,999'
                WHEN reported_capacity > 0 THEN 'Under 20k' END AS capacity_band
    FROM concert_reports
    WHERE event_type = 'Concert'
)
SELECT COUNT(*) AS valid_reports, ROUND(AVG(reported_sell_through_pct),2) AS baseline_pct,
       SUM(reported_sell_through_pct < 80) AS low_reports,
       ROUND(AVG(CASE WHEN reported_sell_through_pct >= 80 THEN reported_sell_through_pct END),2) AS without_low_pct
FROM concerts
WHERE capacity_band = '60k+' AND reported_sell_through_pct BETWEEN 0 AND 100;

-- Page 09. Display baseline and sensitivity scenario together, for any band.
WITH concerts AS (
    SELECT *,
           1.0 * gross_usd / NULLIF(tickets_sold, 0) AS gross_per_ticket,
           CASE WHEN reported_capacity >= 60000 THEN '60k+'
                WHEN reported_capacity >= 40000 THEN '40k–59,999'
                WHEN reported_capacity >= 20000 THEN '20k–39,999'
                WHEN reported_capacity > 0 THEN 'Under 20k' END AS capacity_band
    FROM concert_reports
    WHERE event_type = 'Concert'
),
sensitivity AS (
    WITH scenarios AS (
        SELECT 'All reports' AS scenario, * FROM concerts
        UNION ALL
        SELECT 'Without Rome flag', * FROM concerts
        WHERE NOT (pollstar_rank = 216 AND artist = 'Mostro' AND city = 'Rome')
    )
    SELECT scenario, capacity_band, COUNT(*) AS reports, AVG(gross_per_ticket) AS report_mean,
           SUM(gross_usd) * 1.0 / NULLIF(SUM(tickets_sold), 0) AS weighted_per_ticket,
           MAX(gross_per_ticket) AS maximum
    FROM scenarios GROUP BY scenario, capacity_band
    UNION ALL
    SELECT scenario, 'All bands', COUNT(*), AVG(gross_per_ticket),
           SUM(gross_usd) * 1.0 / NULLIF(SUM(tickets_sold), 0), MAX(gross_per_ticket)
    FROM scenarios GROUP BY scenario
)
SELECT a.capacity_band, ROUND(a.report_mean,2) AS report_mean,
       ROUND(b.report_mean,2) AS mean_excl, ROUND(a.weighted_per_ticket,2) AS per_ticket,
       ROUND(b.weighted_per_ticket,2) AS ticket_excl,
       ROUND(a.weighted_per_ticket-b.weighted_per_ticket,2) AS difference_usd
FROM sensitivity AS a JOIN sensitivity AS b USING (capacity_band)
WHERE a.scenario='All reports' AND b.scenario='Without Rome flag'
ORDER BY a.capacity_band;

