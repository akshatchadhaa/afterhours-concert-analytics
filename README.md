# 🎟️ AFTERHOURS_ | Concert Analytics

**Akshat Chadha** · ![SQLite](https://img.shields.io/badge/SQLite-003B57?style=flat-square&logo=sqlite&logoColor=white) ![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=flat-square) ![DAX](https://img.shields.io/badge/DAX-6A5ACD?style=flat-square)

Mexico City sold more than twice as many concert tickets as Las Vegas. So how did Las Vegas finish **$53.44 million ahead** in gross ticket revenue?

That question led me to look beyond city rankings. Using Pollstar’s 2023 year-end data, I explored how touring schedules, venue capacity and individual bookings shaped the figures behind 518 shows.

| Concert reports | Shows | Tickets sold | Gross ticket revenue | Gross per ticket |
|---:|---:|---:|---:|---:|
| 271 | 518 | 22,575,093 | $3,329,094,389 | $147.47 |

[SQL queries](sql/Afterhours_11_Questions.sql) · [Power BI project (ZIP)](powerbi/Afterhours.zip) · [119 DAX measures](DAX.md)

### 🎬 Dashboard walkthrough

[**▶ Watch the full walkthrough (2:30)**](demonstration-workthrough-video/Afterhours.mp4) · [Download MP4 (9 MB)](https://github.com/akshatchadhaa/afterhours-concert-analytics/raw/refs/heads/main/demonstration-workthrough-video/Afterhours.mp4)

For the Las Vegas and Mexico City comparison, start at **2:01**. At **2:04**, Gross Mix shows how much each market relied on its leading act.

<details>
<summary>All nine pages and timestamps</summary>

| Time | Dashboard page |
|---|---|
| 0:00 | Markets |
| 0:42 | Touring |
| 1:28 | Venues |
| 1:44 | Pricing |
| 1:58 | Explorer |
| 2:01 | City Pair |
| 2:04 | Gross Mix |
| 2:21 | Per Show |
| 2:25 | Spread |

</details>

<a name="contents"></a>

## 📑 Contents

- [What I wanted to find out](#what-i-wanted-to-find-out)
- [Who this is for](#who-this-is-for)
- [The data](#the-data)
- [Tools and skills](#tools-and-skills)
- [What I found](#what-i-found)
  - [Concert Explorer](#concert-explorer)
  - [City Pair](#city-pair)
- [Try the dashboard](#try-the-dashboard)
- [Run the SQL yourself](#run-the-sql-yourself)
- [Limitations](#limitations)
- [Analysis Performed](#analysis-performed)
- [Key Insights](#key-insights)
- [Tools Used](#tools-used)

<a name="what-i-wanted-to-find-out"></a>

## 🎯 What I wanted to find out

- Which cities led on shows, ticket sales and revenue? Did the same city win every time?
- Did artists who toured more cities also sell more tickets?
- Which venues performed well after accounting for capacity and the number of shows?
- How much did the results change when I took out one act or one unusual report?

<a name="who-this-is-for"></a>

## 💼 Who this is for

I built this report with concert promoters in mind.

| If you’re deciding | This helps you check |
|---|---|
| **Where to tour** | Which cities sold the most tickets and how much of each city’s gross came from one act |
| **Which venue to book** | Whether a venue still leads on gross per show when you require several performances |
| **How to price** | How sell-through varied among shows with similar capacities but different gross revenue per ticket |

<a name="the-data"></a>

## 📂 The data

The source is an extract of **Pollstar’s 2023 year-end rankings**. Report dates run from 18 November 2022 to 14 November 2023.

- **Concerts only.** Of 300 reports, 271 covered concerts. I excluded 23 festivals and six other events to keep attendance comparisons consistent.
- **One report can cover several shows.** U2’s 17 nights at Sphere appear in a single row, so I summed `show_count` to count performances.
- **Location matters.** I grouped each city with its state or province and country. I counted acts billed together as one act.
- **Three reports showed sell-through above 100%.** I excluded those percentages from sell-through comparisons and kept the ticket sales and revenue in the commercial totals.
- **Gross per ticket equals total gross in USD divided by tickets sold.** This average can differ from the price of any individual seat.
- **City definition.** Cities follow the names in the source data. Neighbouring cities, such as Inglewood and Los Angeles, are ranked separately.
- **Source credit.** Data from Pollstar's 2023 year-end rankings, used here for a personal, non-commercial project.

### Data cleaning workflow

| Step | Reports remaining |
|---|---:|
| Original extract | 300 |
| Exclude 23 festivals | 277 |
| Exclude six other non-concert events | 271 |
| Retain all concert reports for revenue and ticket analysis | 271 |
| Exclude three invalid sell-through percentages for sell-through analysis only | 268 |

The flagged Rome report remains in the main dataset; it is excluded only in the separate sensitivity scenario.

<a name="tools-and-skills"></a>

## 🛠️ Tools and skills

I developed the questions and visual direction, worked through the SQL analysis and built parts of the report. I used AI assistance for SQL, DAX, Power BI implementation, visual assets and documentation.

| Tool or method | What I used it for |
|---|---|
| **SQLite** | CTEs, conditional aggregation, window functions and ranking |
| **Power BI and DAX** | Measures, filters, page navigation and interactive comparisons |
| **Analysis** | Weighted averages, revenue concentration and sensitivity checks |

<a name="what-i-found"></a>

## 📊 What I found

| # | Finding | SQL | Dashboard page |
|---:|---|---|---|
| 1 | [Three cities, three different winners](#concert-markets) | Q1 | Markets, City Pair |
| 2 | [More cities usually meant more tickets, but not always](#artists-on-tour) | Q2–Q4 | Touring |
| 3 | [Are bigger venues harder to fill?](#venues-and-sell-through) | Q5–Q6 | Venues |
| 4 | [Did pricier shows sell worse?](#gross-per-ticket-and-sell-through) | Q7 | Pricing |
| 5 | [U2 accounted for two-thirds of Las Vegas gross](#revenue-concentration) | Q8, Q10 | Gross Mix |
| 6 | [The top venue depends on where you set the bar](#venue-revenue-per-show) | Q9 | Per Show |
| 7 | [One report, $3,242.81 a ticket](#outliers-and-sensitivity) | Q11 | Spread |

<a name="concert-markets"></a>

### 🌍 Concert markets

The **Markets** page ranks cities separately on three measures. The **City Pair** page shows the same measures side by side.

| City | Shows | Tickets sold | Gross revenue |
|---|---:|---:|---:|
| London | **29** | 1,130,719 | $148.19M |
| Mexico City | 21 | **1,287,039** | $112.80M |
| Las Vegas | 24 | 553,425 | **$166.25M** |

**Interpretation**

Mexico City sold 2.33 times as many tickets as Las Vegas. Las Vegas generated $300.40 per ticket compared with Mexico City’s $87.65, a difference large enough to reverse the revenue ranking.

**Key insight** — London led on activity, Mexico City on ticket sales and Las Vegas on gross revenue. A promoter’s shortlist depends on which measure matters for the booking.

![Concert Markets](screenshots/Screenshot_1.png)

<a name="artists-on-tour"></a>

### 🎤 Artists on tour

The **Touring** page compares how often artists performed, how many cities they visited and how many tickets they sold.

| Act | Shows | Distinct cities | Tickets sold | Tickets per show |
|---|---:|---:|---:|---:|
| Beyoncé | 53 | 36 | 2,650,073 | 50,001 |
| Coldplay | 50 | 17 | 2,856,189 | 57,124 |
| Harry Styles | 41 | 20 | 2,220,347 | 54,155 |

**Interpretation**

Beyoncé played the most shows and visited the most cities. Coldplay averaged about 7,123 more tickets per show and sold 206,116 more tickets across three fewer performances.

The city breakdown also reveals repeat bookings. Elton John played nine shows in London, while U2 played 17 in Las Vegas.

**Key insight** — Across all 56 acts, those that played more cities generally sold more tickets (correlation 0.91). Coldplay is an exception: it visited 19 fewer cities than Beyoncé but sold more tickets, because it sold more per show.

![Artists on Tour](screenshots/Screenshot_2.png)

<a name="venues-and-sell-through"></a>

### 🏟️ Venues and sell-through

The **Venues** page lets readers choose an artist and inspect individual bookings. Coldplay’s six São Paulo shows sold 439,651 tickets at 100% reported sell-through.

| Reported capacity per show | Valid reports | Shows | Mean sell-through |
|---|---:|---:|---:|
| Under 20,000 | 37 | 119 | 99.14% |
| 20,000–39,999 | 31 | 60 | 99.10% |
| 40,000–59,999 | 142 | 227 | 99.30% |
| 60,000+ | 58 | 106 | 96.86% |

**Interpretation**

Each report has equal weight. The largest capacity band had the lowest average. Four of its 58 reports recorded less than 80% sell-through. Temporarily excluding those four raised the average to 99.37%.

**Key insight** — A handful of bookings explain much of the difference. Those reports warrant closer inspection before drawing conclusions about large venues.

![Venues and Sell-Through](screenshots/Screenshot_3.png)

<a name="gross-per-ticket-and-sell-through"></a>

### 🎟️ Pricing — Gross per ticket and sell-through

Within each capacity band, I sorted reports by gross per ticket and split them into two groups using `NTILE(2)`. The table compares average reported sell-through.

| Capacity | Lower half | Higher half | Gap in percentage points |
|---|---:|---:|---:|
| Under 20,000 | 98.89% | 99.39% | +0.49 |
| 20,000–39,999 | 99.00% | 99.20% | +0.20 |
| 40,000–59,999 | 98.79% | 99.80% | +1.01 |
| 60,000+ | 96.14% | 97.59% | +1.45 |

*Gaps use unrounded averages. When a band has an odd number of reports, the lower half receives the extra report.*

**Interpretation**

The higher half averaged slightly higher sell-through across all four bands. However, 220 of 268 valid reports already showed 100% sell-through, leaving little variation to explain.

**Key insight** — These results alone cannot tell a promoter whether raising ticket prices would increase sales. Artist demand, seat mix and location may influence both measures.

![Pricing Analysis](screenshots/Screenshot_4.png)

<a name="concert-explorer"></a>

### 🔎 Concert Explorer

Filter by **artist**, **city** or **venue** to trace a headline result back to its source. Each row shows the booking dates, shows, tickets sold, gross, gross per ticket and reported sell-through.

**Try it** — Select U2 and Las Vegas. The Sphere row covers 17 shows and $109.75 million in gross revenue. Counting rows would make that residency look like a single performance.

![Concert Explorer](screenshots/Screenshot_5.png)

<a name="city-pair"></a>

### 🌐 City Pair — Las Vegas vs Mexico City

Despite selling significantly fewer tickets, Las Vegas
generated more gross revenue than Mexico City.

| Metric | Las Vegas | Mexico City |
|---|---:|---:|
| Total shows | 24 | 21 |
| Tickets sold | 553,425 | 1,287,039 |
| Gross revenue | $166.25M | $112.80M |
| Gross per ticket | $300.40 | $87.65 |

**Interpretation**

Mexico City sold approximately 2.33 times as many tickets.
However, Las Vegas generated 3.43 times as much revenue
per ticket, resulting in $53.44 million more gross revenue.

**Key insight** — Ticket volume alone is insufficient to
evaluate the commercial performance of a concert market.
Revenue per ticket provides another important dimension
when comparing markets.

![City Comparison](screenshots/Screenshot_6.png)

<a name="revenue-concentration"></a>

### 💰 Revenue concentration

The **Gross Mix** page shows how much revenue came from the highest-grossing acts across the sample and within each market.

The top ten acts accounted for **66.83% of reported gross**. Beyoncé alone accounted for 16.90%.

| Market | Reported acts | Leading act | Share of city gross | Gross from remaining acts |
|---|---:|---|---:|---:|
| Las Vegas | 6 | U2 | 66.02% | $56.50M |
| Mexico City | 9 | Daddy Yankee | 21.06% | $89.05M |

**Interpretation**

U2’s run at Sphere generated $109.75 million. Remove the leading booking from each city’s totals and Mexico City moves ahead. This calculation describes the remaining reports. It cannot predict what either city would have earned with a different lineup.

**Key insight** — The Las Vegas average depends heavily on one residency. A promoter considering another act should check comparable bookings before using $300.40 per ticket as a forecast.

![Revenue Concentration](screenshots/Screenshot_7.png)

<a name="venue-revenue-per-show"></a>

### 📈 Venue revenue per show

The **Per Show** page divides total venue gross by total reported shows. Changing the minimum show count changes which venue leads.

| Minimum shows required | Leading venue | Reported shows | Gross per show |
|---:|---|---:|---:|
| 1 | AT&T Stadium | 1 | $13.85M |
| 3 | NRG Stadium | 3 | $13.83M |
| 5 | MetLife Stadium | 9 | $11.54M |

**Key insight** — AT&T Stadium’s lead rests on a single performance. The minimum-show filter helps readers see how much evidence sits behind each ranking.

![Venue revenue per show](screenshots/Screenshot_8.png)

<a name="outliers-and-sensitivity"></a>

### 🔍 Outliers and sensitivity

The **Spread** page examines Mostro’s Rome report, which implies an unusually high $3,242.81 per ticket. I kept the record in the headline figures and calculated a second scenario without it.

| Measure | All reports | Excluding Rome report 216 |
|---|---:|---:|
| Reports | 271 | 270 |
| Average giving every report equal weight | $175.17 | $163.80 |
| Average giving every ticket equal weight | $147.47 | $147.15 |

**Key insight** — The flagged report shifts the simple average by more than $11. The overall ticket-weighted figure moves by just $0.32 because the report covers a small share of total tickets.

![Sensitivity Analysis](screenshots/Screenshot_9.png)

<a name="try-the-dashboard"></a>

## 🎛️ Try the dashboard

The visual design takes inspiration from concert screens and pixel art. The nine pages use a common navigation bar, with an **Explorer** page for inspecting the individual records behind the charts.

1. Download [Afterhours.zip](powerbi/Afterhours.zip) and extract the entire archive. Keep both project folders beside `Afterhours.pbip`.
2. Open the project in Power BI Desktop and select **Home → Refresh**. Hold **Ctrl** while clicking the footer buttons in Desktop.
3. Start on **Markets**, compare Las Vegas and Mexico City in **City Pair**, then open **Gross Mix**. Set the minimum act count to two to exclude cities where the sole reported act automatically accounts for 100% of gross.
4. Open **Explorer**, select U2 and check the Sphere report behind the Las Vegas result.

<a name="run-the-sql-yourself"></a>

## 💻 Run the SQL yourself

The SQL examples use a local SQLite database with a `concert_reports` table. The standalone database is omitted from this repository. If you have the original extract, open it in DB Browser for SQLite. In **Execute SQL**, open [Afterhours_11_Questions.sql](sql/Afterhours_11_Questions.sql). Select one complete statement from its opening `WITH` or `SELECT` through the semicolon. All 27 statements run independently.

The Power BI project includes its own snapshot of the 271 concert reports and opens independently of SQLite. See [DAX.md](DAX.md) for the measures used in the report.

The Spread page shows quartiles separately. Its Rome sensitivity panel is labelled Q12. The same analysis is Q11 below.

<details>
<summary><strong>Check the dashboard totals</strong></summary>

```sql
-- AFTERHOURS_  |  Akshat Chadha  |  Pollstar 2023 year-end sample
-- SQLite  |  11 business questions  |  Concert reports only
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
```

</details>

<details>
<summary><strong>Q1 · Which cities led on shows, tickets and gross?</strong></summary>

```sql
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
```

</details>

<details>
<summary><strong>Q2 · Which acts played the most shows and sold the most tickets?</strong></summary>

```sql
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
```

</details>

<details>
<summary><strong>Q3 · Who visited the most distinct cities?</strong></summary>

```sql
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
```

</details>

<details>
<summary><strong>Q4 · Where did artists play most often, and who played in London?</strong></summary>

```sql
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
```

</details>

<details>
<summary><strong>Q5 · Which venues did each artist play, and how well did they sell?</strong></summary>

```sql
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
```

</details>

<details>
<summary><strong>Q6 · How did sell-through vary by venue and capacity?</strong></summary>

```sql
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
```

</details>

<details>
<summary><strong>Q7 · How did gross per ticket relate to sell-through?</strong></summary>

```sql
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
```

</details>

<details>
<summary><strong>Q8 · What share of gross came from the top ten acts?</strong></summary>

```sql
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
```

</details>

<details>
<summary><strong>Q9 · Which venues led on gross per show?</strong></summary>

```sql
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
```

</details>

<details>
<summary><strong>Q10 · How much of each city’s gross came from one act?</strong></summary>

```sql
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
```

</details>

<details>
<summary><strong>Q11 · How sensitive were the results to unusual reports?</strong></summary>

```sql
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
```

</details>

<a name="limitations"></a>

## ⚠️ Limitations

The rankings favour high-grossing events. Findings apply to this sample and cannot establish worldwide market shares. Gross ticket revenue does not account for costs or profit margins. The monthly trend assigns all shows in a report to its start month, even when a run crosses months.

Taylor Swift's Eras Tour does not appear in this dataset. Its North American promoter did not officially report box office figures to Pollstar. The smallest report here grossed about $6.1 million, so smaller concerts are not represented.

<a name="analysis-performed"></a>

## 📋 Analysis Performed

- Filtered concert reports and checked sell-through percentages for invalid values.
- Ranked cities and artists by shows, tickets sold and gross revenue.
- Compared touring reach, repeat bookings and tickets per show.
- Compared sell-through across venues and capacity bands.
- Measured how much revenue came from the top ten acts and each city’s leading act.
- Tested how minimum show counts and an unusually high gross per ticket affected the results.

<a name="key-insights"></a>

## 💡 Key Insights

- London led with **29 shows**, Mexico City with **1.29 million tickets** and Las Vegas with **$166.25 million in gross revenue**.
- Coldplay sold **206,116 more tickets** than Beyoncé across three fewer shows.
- The top ten acts generated **66.83%** of the sample’s gross revenue. In Las Vegas, U2 alone accounted for **66.02%** of city gross.
- Within each capacity band, the half with higher gross per ticket averaged **0.20 to 1.45 percentage points** higher sell-through. The comparison cannot establish whether changing prices would affect demand.
- Excluding the flagged Rome report reduced the ticket-weighted average by just **$0.32**, from $147.47 to $147.15.

<a name="tools-used"></a>

## 🧰 Tools Used

- ![SQLite](https://img.shields.io/badge/SQLite-003B57?style=for-the-badge&logo=sqlite&logoColor=white) SQL queries, rankings and sensitivity checks
- ![DB Browser for SQLite](https://img.shields.io/badge/DB_Browser_for_SQLite-60468C?style=for-the-badge) Data inspection and query execution
- ![Power BI Desktop](https://img.shields.io/badge/Power_BI_Desktop-F2C811?style=for-the-badge) Interactive reports, filters and page navigation
- ![Power Query](https://img.shields.io/badge/Power_Query-217346?style=for-the-badge) Data import and transformation
- ![DAX](https://img.shields.io/badge/DAX-923568?style=for-the-badge) Measures that update with report selections
