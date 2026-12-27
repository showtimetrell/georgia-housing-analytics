# georgia-housing-analytics

Where does housing value actually live in Georgia? A pricing analysis of 13,804 
listings across 149 counties to find premium markets, undervalued zip codes, and 
the property attributes that actually drive price per square foot.

---

# The Business Question

County-level housing averages hide massive internal variation. This project 
breaks that apart — identifying which zip codes are genuinely undervalued 
relative to their own county market, what property attributes actually move 
price per square foot, and how market conditions shifted across Georgia from 
2014 to 2021.

---

# Data Pipeline

Built a three-layer PostgreSQL star schema:

| Table | Role | Rows 
| `raw_listings` | Staging — source CSV loaded as-is | 13,804 |
| `sales_facts` | Cleaned fact table — derived fields, filtered rows | 12,546 |
| `dim_location` | Location dimension — 987 unique zip/city/county combos | 987 |

`sales_facts` connects to `dim_location` via a foreign key on `location_id`.

Data quality fix (found during analysis):  
One listing (30038-14485210) had `square_feet = 1`, a data-entry error
producing a price per sqft of $205,000. It inflated DeKalb County's average
about 4x, from $214 to $844 (single-family homes, averaging each zip code
first, then the county). Added a 'square_feet >= 200' floor across all pricing analyses 
to exclude similar corruptions. Documented and defensible.



# Findings

# Finding 1 — Bargain Zip Codes
Which zip codes trade below their own county's average price per square foot?

Used a two-CTE query with a window function (`AVG() OVER (PARTITION BY county)`) 
to stamp each zip's row with its county average — then calculated the gap without 
collapsing the data.

<img width="926" height="520" alt="image" src="https://github.com/user-attachments/assets/9a5fe6ed-1abd-42da-8a0d-78a568fa8f73" />


Takeaway: DeKalb and Fulton counties contain the most zip codes priced 
$75–125/sqft below their county average. DeKalb's discount is notably 
consistent across 6 zip codes ($121–137/sqft vs. a county average of $213.64), 
suggesting a real geographic pattern — likely southeast DeKalb — rather than 
isolated outliers. Fulton's bargain zips (30213, 30291) sit in South Fulton, 
a distinct sub-market hidden inside the same county average as Buckhead.



# Finding 2 — County Leaderboard (in progress)
Which counties command premium prices, and how large is the spread?



# Finding 3 — Does Age Cost You? *(in progress)*
How does property age affect price per square foot across bedroom bands?



# Finding 4 — Market Over Time *(in progress)*
How did listing volume and median price shift month to month, 2014–2021?



# Finding 5 — The Size Sweet Spot *(in progress)*
*Which home-size band gives the most house per dollar in Georgia?*



# Finding 6 — What Features Pay? *(in progress)*
*Do pools, garages, or new construction actually move the price?*



# Technical Approach

- PostgreSQL — star schema design, data cleaning, all analysis queries
- SQL techniques used: CTEs (chained), window functions ('AVG OVER', 
  'RANK OVER', 'LAG OVER'), conditional aggregation, 'DATE_TRUNC', 
  'PERCENTILE_CONT' for true medians
- Power BI — interactive dashboard (in progress)
- Python / pandas — exploratory analysis (planned Phase 2)



# About

Built as a flagship portfolio project during Summer 2026.  
Author: Dacian Williams · www.linkedin.com/in/dacian-williams-6a796b331
