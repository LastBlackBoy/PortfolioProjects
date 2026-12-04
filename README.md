# Data Analytics Portfolio – Eniayo Ibirogba

**Eniayo Ibirogba** · Research & Data Analyst
[LinkedIn](https://www.linkedin.com/in/eniayo-ibirogba) · [Published policy briefs](https://gga.org/author/eniayo-ibirogba/)

This repository collects four analysis projects built with **SQL Server** and **Power BI**. Each one starts from a public or sample dataset, cleans and models the data, and turns it into an interactive report that answers a specific question. Screenshots are shown below; the `.pbix` files open in Power BI Desktop (Windows).

I am a research and data analyst with 7+ years of experience in policy research, workforce and operational data, and evidence-based reporting. I have an MSc in Political Science and a Post-Graduate Diploma in Big Data Analytics.

---

## Projects

| Project | Question | Tools |
|---|---|---|
| [Conflicts in Nigeria](#conflicts-in-nigeria) | Where and when is conflict in Nigeria rising, and who is affected? | Power BI, DAX |
| [COVID-19 Data Exploration](#covid-19-data-exploration) | How did COVID-19 cases, deaths and vaccinations differ across countries and Africa? | SQL Server, Power BI |
| [Road Accidents Analysis](#road-accidents-analysis) | Under what conditions and where do road casualties concentrate? | Power BI, DAX |
| [Splendor Hotel Group Analytics](#splendor-hotel-group-sgh-analytics) | Which booking channels, customer types and markets drive revenue and cancellations? | Power BI, DAX |

---

## Conflicts in Nigeria

**File:** `Conflicts in Nigeria.pbix`
**Data:** [HDX HAPI – Nigeria conflict events](https://data.humdata.org/dataset/d23583a9-1946-47cf-b516-2023b35a02b4), monthly counts by local government area, based on ACLED data (Jan 1997 – Nov 2026)

**Question:** Where and when is conflict in Nigeria rising, and how much of it targets civilians?

![Conflicts in Nigeria – Executive Summary](images/conflicts-executive-summary.png)

![Conflicts in Nigeria – Rising & Falling Trends](images/conflicts-trends.png)

**What I built**
- A seven-page report: Executive Summary, National Trend, Rising & Falling Trends, Civilian Impact, Hotspots, and a Local Government drill-through.
- A Power Query pipeline that cleans the HDX conflict-event CSV, plus a state and local-government location table for mapping built from [nigeria-geojson-data](https://github.com/temikeezy/nigeria-geojson-data) (`full.json`).
- Measures for events, fatalities, fatalities per event, share of events targeting civilians, and year-on-year growth.
- Maps of events by state and local government area; users can right-click a state to drill through to its local governments.

**Data note:** In this dataset, civilian-targeting events are a subset of political violence events. Totals count political violence and demonstrations only, so civilian-targeting events are not counted twice.

**Findings** (2026 covers January–November only)
- Political violence events more than quadrupled, from 1,634 in 2019 to 6,906 in 2025. 2026 has already matched that level (6,891 events by November).
- 2025 was the deadliest year on record, with 15,771 fatalities. That passed the previous peak of 2014 and 2015 (about 11,000 a year), when the insurgency in the North-East was at its height.
- Since 2021, the North-West has recorded the most political violence events of any zone, and it had the most fatalities in 2021, 2024 and 2025.
- Borno was the deadliest state from 2021 to 2025 (14,672 fatalities), followed by Zamfara and Niger.
- Civilians were targeted in more than half of all political violence events in every year since 2018.

**Why it matters:** Conflict in Nigeria has spread beyond the North-East, so planning based on the older pattern would miss where violence is now growing fastest.

---

## COVID-19 Data Exploration

**Files:** `Covid Portfolio Query Script.sql`, `Covid.pbix`
**Data:** [Our World in Data COVID-19 dataset](https://ourworldindata.org/coronavirus) (Jan 2020 – Aug 2023)

**Question:** How did COVID-19 cases, deaths and vaccinations differ across countries, with a focus on Africa?

![COVID-19 – Global overview](images/covid-global.png)

![COVID-19 – Africa overview](images/covid-africa.png)

**What I built**
- **SQL script:** a cleaned, country-level base view (removing aggregate rows such as "World" and fixing data types), a daily-trends view and a country-summary view, followed by analysis queries for case fatality rates, infection and death rates per capita, and rolling vaccination totals using window functions and a CTE. The script runs top to bottom and can be re-run safely.
- **Power BI report:** global and Africa pages with case, death and death-rate cards, maps, top-10 country rankings, weekly trends and monthly tables, filtered by continent, year and month. Duplicate rows from the source table are removed in Power Query, and cumulative totals respond to the date filters.

**Findings**
- The U.S. recorded 103M confirmed cases, about four times the U.K.'s 24.7M. Per person, though, the U.K. was higher: 37% of its population had a confirmed case, compared with 31% in the U.S. Deaths per 100,000 people were almost the same (339 in the U.K., 333 in the U.S.).
- South Africa recorded the most cases in Africa (4.1M), more than three times the next-highest country, Morocco (1.3M).
- Nigeria, Africa's most populous country, recorded only 267K cases, about 0.1% of its population. This is more likely to reflect limited testing than low spread.

**Why it matters:** Raw totals mostly reflect population size and testing capacity. Per-capita comparisons give a fairer picture of which countries were hit hardest.

---

## Road Accidents Analysis

**File:** `Road Accidents.pbix`
**Data:** UK road accident open data (2021–2022, 307,973 accidents, 417,883 casualties)

**Question:** When, where and under what conditions do road casualties happen?

![Road Accidents – Dashboard](images/road-accidents.png)

**What I built**
- KPI cards for total accidents and for fatal, serious and slight casualties, with year-on-year comparison.
- Breakdowns by road type, road surface, weather, lighting conditions, and urban vs rural area.
- A monthly trend line and a district-level map.

**Findings**
- Casualties fell 12% from 2021 (222,146) to 2022 (195,737).
- Most casualties happened on urban roads (61%), but rural roads were far deadlier: 3.0% of rural casualties were fatal, compared with 0.9% in urban areas.
- Single-carriageway roads accounted for 74% of casualties.
- Casualties peaked in October and November.

**Why it matters:** Showing which conditions and districts account for the most casualties helps target road safety measures where they will have the most effect.

---

## Splendor Hotel Group (SGH) Analytics

**File:** `SGH Hotel.pbix`
**Data:** Hotel booking dataset for a city hotel and a resort hotel (119,390 bookings, July 2015 – August 2017)

**Question:** Which booking channels, customer types and markets drive revenue, and where are cancellations costing the most?

![Splendor Hotel Group – Revenue](images/sgh-hotel.png)

![Splendor Hotel Group – Bookings and Cancellations](images/sgh-bookings.png)

**What I built**
- A four-page report: Revenue, Booking and Cancellation, and two operations pages comparing Direct v Corporate and Online v Offline channels.
- Measures for revenue earned, revenue lost to cancellations, potential revenue, cancellation rate and average length of stay.
- Time-intelligence DAX measures for year-to-date revenue and for month-over-month and year-over-year growth rates.

**Data note:** Each booking's value sits in one column only. Completed stays and cancelled bookings with a non-refundable deposit count as revenue; other cancellations count as revenue lost. Revenue earned plus revenue lost gives potential revenue.

**Findings**
- 44,224 of 119,390 bookings were cancelled, a 37% cancellation rate.
- The hotels earned 29.6M (26.0M from completed stays and 3.6M from kept non-refundable deposits) and lost a further 13.1M to cancellations, out of a potential 42.7M.
- Online travel agents brought in the most revenue (17.3M, 58% of the total), but also had the highest cancellation rate (43%) and the largest losses (10.8M).
- Transient customers accounted for the largest revenue loss from cancellations (11.5M).
- Guests from Portugal generated 31% of revenue, and the top ten countries together generated 83%.

**Why it matters:** Knowing which channel and customer type drive cancellations shows where a deposit or cancellation policy would protect the most revenue.
---

## Bonus: Riverbend (community simulation game)

**Folder:** `riverbend/`

A village simulation set in an African river valley, written in plain HTML, CSS and JavaScript. Twelve settlers arrive in a lush land full of mango, baobab, plantain and oil palm trees, antelope, guinea fowl and elephants. There is enough for everyone, and the village agrees to share all things: food goes into a communal granary and is shared equally, and everyone's labour produces the materials for new huts, farms, wells, schools and clinics.

Each month the model updates population (births, deaths, people moving in and out), food, materials, wildlife, the forest and wellbeing. The land renews itself: herds breed and new trees sprout near old ones. The village assembly decides how much to take from the land, and sometimes faces choices such as selling timber, fencing off private land or sharing with neighbours in need. A **land health** measure compares the forest and herds with how the founders found them, and every 20 years the elders judge what has been left for the next generation. A live chart tracks population against land health.

**How to play:** download `riverbend/index.html` and open it in any browser. Pick a building from the bar under the map and click open grass. Use the buttons at the top to pause or speed up time.

---

## Bonus: Data Dash (browser game)

**Folder:** `data-dash/`

A small arcade game I built with plain HTML, CSS and JavaScript. Move the collector to catch clean data points and insights, and dodge errors like `NULL`, `#N/A` and `#DIV/0!`. The game speeds up every 15 seconds, and catching 10 in a row doubles your points.

**How to play:** download `data-dash/index.html` and open it in any browser. Controls: mouse, touch, or ← → / A D. Press P to pause.

---

## Tools

| Area | Tools |
|---|---|
| Data analysis | SQL Server (views, CTEs, window functions), Excel |
| Modelling & visualization | Power BI, DAX, Power Query (M), star schema |
| Automation | Power Automate |

---

## How to open the files

1. Download the `.pbix` files and open them in **Power BI Desktop** (Windows, version 2.128 or later recommended).
2. To reproduce the COVID analysis, import the Our World in Data CSVs into SQL Server as `CovidDeaths` and `CovidVaccinations` in a database named `PortfolioProject`, then run `Covid Portfolio Query Script.sql`.

---

## Repository structure

```
PortfolioProjects/
├── README.md
├── Conflicts in Nigeria.pbix
├── Covid.pbix
├── Covid Portfolio Query Script.sql
├── Road Accidents.pbix
├── SGH Hotel.pbix
├── riverbend/
│   └── index.html           # Riverbend community simulation game
├── data-dash/
│   └── index.html           # Data Dash browser game
└── images/                  # dashboard screenshots used in this README
    ├── conflicts-executive-summary.png
    ├── conflicts-trends.png
    ├── covid-global.png
    ├── covid-africa.png
    ├── road-accidents.png
    ├── sgh-hotel.png
    └── sgh-bookings.png
```
