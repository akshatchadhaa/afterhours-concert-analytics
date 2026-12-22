
# 🎟️ AFTERHOURS_ | Concert Analytics

**Akshat Chadha** · ![SQLite](https://img.shields.io/badge/SQLite-003B57?style=flat-square&logo=sqlite&logoColor=white) ![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=flat-square) ![DAX](https://img.shields.io/badge/DAX-6A5ACD?style=flat-square)

Mexico City sold more than twice as many concert tickets as Las Vegas. So how did Las Vegas finish **$53.44 million ahead** in gross ticket revenue?

That question led me to look beyond city rankings. Using Pollstar’s 2023 year-end data, I explored how touring schedules, venue capacity and individual bookings shaped the figures behind 518 shows.

| Concert reports | Shows | Tickets sold | Gross ticket revenue | Gross per ticket |
|---:|---:|---:|---:|---:|
| 271 | 518 | 22,575,093 | $3,329,094,389 | $147.47 |

<a name="contents"></a>

## 📑 Contents

- [What I wanted to find out](#what-i-wanted-to-find-out)
- [Who this is for](#who-this-is-for)
- [The data](#the-data)
- [Tools and skills](#tools-and-skills)
- [What I found](#what-i-found)
- [Try the dashboard](#try-the-dashboard)
- [Run the SQL yourself](#run-the-sql-yourself)
- [Limitations](#limitations)
- [Credits](#credits)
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

<a name="tools-and-skills"></a>

## 🛠️ Tools and skills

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
| 2 | [More cities didn’t mean more tickets](#artists-on-tour) | Q2–Q4 | Touring |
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

![Concert Markets](images/Screenshot_1.png)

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

**Key insight** — Coldplay reached fewer cities and sold more tickets. Comparing tickets per show helps explain how both results can hold at once.

![Artists on Tour](images/Screenshot_2.png)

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

![Venues and Sell-Through](images/Screenshot_3.png)

<a name="gross-per-ticket-and-sell-through"></a>

### 🎟️ Gross per ticket and sell-through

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

![Pricing Analysis](images/Screenshot_4.png)

<a name="concert-explorer"></a>

### 🔎 Concert Explorer

The **Explorer** page allows users to investigate individual
concert reports through interactive filters.

Users can filter by:

- Artist
- City
- Venue

Each record displays the number of shows, tickets sold,
gross revenue, revenue per ticket and reported sell-through.

**Business application**

A concert promoter can investigate historical bookings,
compare artist performance across venues and identify
individual reports behind aggregated market figures.

**Key insight** — Aggregate figures can conceal considerable
differences between individual bookings. The Explorer allows
users to investigate these differences directly.

![Concert Explorer](images/Screenshot_5.png)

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

![City Comparison](images/Screenshot_6.png)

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

![Revenue Concentration](images/Screenshot_7.png)

<a name="venue-revenue-per-show"></a>

### 📈 Venue revenue per show

The **Per Show** page divides total venue gross by total reported shows. Changing the minimum show count changes which venue leads.

| Minimum shows required | Leading venue | Reported shows | Gross per show |
|---:|---|---:|---:|
| 1 | AT&T Stadium | 1 | $13.85M |
| 3 | NRG Stadium | 3 | $13.83M |
| 5 | MetLife Stadium | 9 | $11.54M |

**Key insight** — AT&T Stadium’s lead rests on a single performance. The minimum-show filter helps readers see how much evidence sits behind each ranking.

![Revenue Concentration](images/Screenshot_8.png)

<a name="outliers-and-sensitivity"></a>

### 🔍 Outliers and sensitivity

The **Spread** page examines Mostro’s Rome report, which implies an unusually high $3,242.81 per ticket. I kept the record in the headline figures and calculated a second scenario without it.

| Measure | All reports | Excluding Rome report 216 |
|---|---:|---:|
| Reports | 271 | 270 |
| Average giving every report equal weight | $175.17 | $163.80 |
| Average giving every ticket equal weight | $147.47 | $147.15 |

**Key insight** — The flagged report shifts the simple average by more than $11. The overall ticket-weighted figure moves by just $0.32 because the report covers a small share of total tickets.

![Sensitivity Analysis](images/Screenshot_9.png)

<a name="try-the-dashboard"></a>

## 🎛️ Try the dashboard

The visual design takes inspiration from concert screens and pixel art. The nine pages use a common navigation bar, with an **Explorer** page for inspecting the individual records behind the charts.

1. Extract the Power BI project and keep the report and semantic model folders beside `Afterhours_V9.pbip`.
2. Open the project in Power BI Desktop and select **Home → Refresh**. Hold **Ctrl** while clicking the footer buttons in Desktop.
3. Start on **Markets**, compare Las Vegas and Mexico City in **City Pair**, then open **Gross Mix**. Set the minimum act count to two to exclude cities where the sole reported act automatically accounts for 100% of gross.
4. Open **Explorer**, select U2 and check the Sphere report behind the Las Vegas result.

<a name="run-the-sql-yourself"></a>

## 💻 Run the SQL yourself

Open `Afterhours.sqlite` or `pollstar_concerts.sqlite` in DB Browser for SQLite. Load `Afterhours_11_Questions.sql` under **Execute SQL**. Select an entire query, including any opening `WITH` clause, and run it.

<details>
<summary>Check the unfiltered dashboard totals in SQLite</summary>

```sql
SELECT
    COUNT(*) AS reports,
    SUM(show_count) AS shows,
    SUM(tickets_sold) AS tickets,
    SUM(gross_usd) AS gross_usd,
    ROUND(1.0 * SUM(gross_usd) / NULLIF(SUM(tickets_sold), 0), 2) AS gross_per_ticket
FROM concert_reports
WHERE event_type = 'Concert';
```

The results should match the opening table. Power BI uses an embedded snapshot. Editing the SQLite file does not update that snapshot.

</details>

*Version note — V9 includes a separate quartile comparison on Spread. Its report and bundled SQL label the Rome sensitivity check Q12. The 11-question SQL file and this write-up label it Q11.*

<a name="limitations"></a>

## ⚠️ Limitations

The rankings favour high-grossing events. Findings apply to this sample and cannot establish worldwide market shares. Gross ticket revenue does not account for costs or profit margins. The monthly trend assigns all shows in a report to its start month, even when a run crosses months.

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
Draggable item sidebar-section:chats was dropped over droppable area sidebar-section:chats
