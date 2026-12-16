# FIFA-Player-Analytics
An end-to-end FIFA player analytics project using SQL Server and Power BI to explore player performance, club finances, market value, national talent, and popularity through interactive dashboards.


# FIFA PLAYER ANALYTICS
A Data Analytics, SQL and Power BI Business Intelligence Project
Project Author: Olalekan Olayinka Daniel
Project Category: Data Analytics | Business Intelligence | Sports Analytics
Tools: Microsoft Excel, SQL Server Management Studio (SSMS), Microsoft Power BI
Dataset: FIFA Player Dataset
Number of Player Records: 18,979
________________________________________
# Table of Contents
1.	Executive Summary
2.	Introduction
3.	Business Context and Problem Statement
4.	Project Aim and Objectives
5.	Dataset Overview
6.	Tools and Technologies
7.	Project Methodology
8.	Business Questions Investigated
9.	Key Performance Indicators
10.	Analysis and Findings
11.	Power BI Dashboard Development
12.	Key Business Insights
13.	Business Recommendations
14.	Challenges Encountered and Solutions
15.	Project Limitations
16.	Conclusion
17.	Skills Demonstrated
18.	Connect With Me
________________________________________
# 1. Executive Summary
Football generates a considerable amount of data, covering player performance, age, potential, market value, wages, playing positions, nationality and popularity. When properly analyzed, these records can provide useful information for player evaluation, scouting, recruitment and club-level comparisons.
This project focuses on analyzing FIFA player data to understand the characteristics of football players and identify patterns across different performance and financial indicators.
I worked with a dataset containing 18,979 player records and 75 columns. The project followed a complete data analytics workflow, beginning with data preparation in Microsoft Excel, followed by data validation and analytical querying in SQL Server Management Studio, and ending with the development of an interactive Power BI dashboard.
I developed ten major business questions covering player performance, club strength, market value, age, playing positions, development potential, nationality, value for money, club wage commitments and player popularity.
The Power BI dashboard was organized into four pages:
•	FIFA Executive Overview
•	Player Performance & Scouting
•	Club Financial & Market Intelligence
•	Global Talent & Player Popularity
The dashboard also incorporates four synchronized slicers: Nationality, Club, Age and Best Position. These allow users to explore the analysis across all four pages without losing the selected filters when navigating between them.
Beyond developing visualizations, the main objective was to understand what the data communicates and how the findings could support better football-related decisions.
# 2. Introduction
Data analytics has become increasingly relevant in professional football. Decisions that were once based largely on observation and individual judgement can now be supported by structured information about player performance, development potential, financial value and other measurable characteristics.
Clubs, scouts, analysts and recruitment teams need to evaluate players from different perspectives. A player's current overall rating, for example, may not tell the entire story. Age, potential, playing position, market value and wages can provide additional context when assessing a player.
This project gave me the opportunity to apply data analytics techniques to football-related information and explore how different indicators can be used together.
Rather than focusing on a single performance measure, I examined the dataset across several dimensions. I used Excel to prepare the data, SQL to investigate the business questions, and Power BI to communicate the findings through an interactive dashboard.
The project also allowed me to strengthen my practical experience in data preparation, SQL querying, analytical thinking, DAX and business intelligence reporting.
# 3. Business Context and Problem Statement
Player recruitment and squad management involve several considerations. A club may want to identify talented young players, compare the strength of its squad, understand its wage commitments or identify players whose current market values appear relatively low compared with their performance ratings.
Similarly, a scouting analyst may want to understand which nationalities have larger player populations, which positions have stronger average ratings, and where the greatest differences between current performance and potential exist.
These considerations formed the basis of this project.
The central problem was to transform a large collection of FIFA player records into organised information that could answer meaningful questions about player performance, financial indicators and popularity.
The analysis was designed around questions such as:
•	Which clubs have the strongest player portfolios?
•	Who are the most valuable players?
•	Which young players have the greatest development potential?
•	How does age relate to player performance and market value?
•	Which playing positions demonstrate stronger performance?
•	Which players offer relatively good value for money?
•	Which nationalities have the strongest representation and performance indicators?
•	How do technical and physical attributes differ?
•	Which clubs have the highest wage commitments?
•	Which players attract the most attention?
The project approaches these questions from a descriptive and exploratory analytics perspective. The intention is to identify patterns and comparisons rather than claim that the analysis can independently determine a player's future success.
# 4. Project Aim and Objectives
Project Aim
To analyze FIFA player data using Microsoft Excel, SQL Server and Power BI in order to investigate player performance, development potential, market value, club financial indicators and popularity, and present the findings through an interactive dashboard.
Specific Objectives
1.	Inspect and understand the structure of the FIFA dataset.
2.	Clean and prepare the data for analysis.
3.	Examine data quality and validate important fields.
4.	Analyze club squad strength using player ratings and potential.
5.	Identify players with high market values.
6.	Investigate young players and their development potential.
7.	Examine the relationship between age, performance and market value.
8.	Compare player performance across different positions.
9.	Investigate player value relative to market value and wages.
10.	Compare player representation and performance across nationalities.
11.	Examine technical, physical and other player attributes.
12.	analyze club wage commitments and financial indicators.
13.	Investigate player popularity using recorded hit counts.
14.	Develop an interactive Power BI dashboard.
15.	Present findings and recommendations in a clear and understandable manner.
# 5. Dataset Overview
The project uses a FIFA player dataset containing 18,979 records and 75 columns.
Each record represents a player and contains information relating to identity, nationality, age, club, playing position, performance ratings, technical attributes, physical attributes and financial indicators.
Some of the important fields include:

Column	Description
ID	Unique player identifier
Long Name	Player's full name
Nationality	Player's nationality
Age	Player's age
Club	Club associated with the player
Positions	Recorded playing positions
Best Position	Player's designated best position
OVA	Overall player rating
POT	Potential player rating
BOV	Best overall rating
Value (GSP)	Recorded player market value
Wage (GSP)	Recorded player wage
Hits	Recorded popularity indicator
PAC	Pace rating
SHO	Shooting rating
PAS	Passing rating
DRI	Dribbling rating
DEF	Defending rating
PHY	Physical rating

The dataset also contains individual technical and physical attributes such as Finishing, Dribbling, Short Passing, Acceleration, Stamina, Strength, Vision and Composure.
Dataset Profile
Data characteristic	Result
Total records	18,979
Total columns	75
Unique player IDs	18,979
Completely duplicated rows	0
Distinct clubs	682
Distinct nationalities	164
Distinct best-position categories	15
Minimum player age	16
Maximum player age	53
Minimum overall rating	47
Maximum overall rating	93
Minimum potential rating	47
Maximum potential rating	95


These figures describe the uploaded cleaned dataset and provide a starting point for understanding the scope of the analysis.
# 6. Tools and Technologies
Three major tools were used throughout the project.
## 6.1 Microsoft Excel
Excel was used for the initial inspection, cleaning and preparation of the dataset.
The purpose of this stage was to ensure that the player records were organised and suitable for subsequent analysis.
The prepared dataset was saved in CSV format for use in the SQL Server workflow.
## 6.2 SQL Server Management Studio (SSMS)
SQL Server Management Studio was used to store, query and analyse the player dataset.
I created a database named Fifa and worked with the dbo.Fifa table.
SQL was used to answer the ten business questions through filtering, grouping, aggregation, sorting, subqueries, Common Table Expressions (CTEs), window functions and calculated expressions.
It also provided an opportunity to validate the dataset and investigate player performance and financial indicators from different perspectives.
## 6.3 Microsoft Power BI
Power BI was used to develop the interactive dashboard.
I created DAX measures and calculated columns, designed KPI cards, selected appropriate charts and incorporated interactive slicers.
The dashboard was designed to make the analytical results easier to explore and interpret.
# 7. Project Methodology
The project followed a structured workflow, moving from data preparation to analysis and visual reporting.
## 7.1 Data Understanding and Initial Inspection
I began by examining the dataset to understand its structure, available columns and the types of information recorded.
This stage helped establish which fields were relevant to the business questions and how they could be used during the analysis.
## 7.2 Data Cleaning and Preparation
Microsoft Excel was used to prepare the dataset before importing it into SQL Server.
The final uploaded file was inspected programmatically to verify its dimensions, data types, missing values and duplicate records.
The inspection confirmed that the cleaned file contained 18,979 records across 75 columns, with 18,979 unique player IDs and no completely duplicated rows.
## 7.3 Data Quality Validation
After preparation, the dataset was examined for important data-quality considerations.
The final CSV contains missing values in two particularly relevant fields:
Field	Missing values	Percentage
Value (GSP)	9,431	49.69%
Hits	2,595	13.67%


These missing values are important when interpreting market value and popularity results. They should not automatically be treated as zero because a missing value is not necessarily equivalent to a player having no market value or popularity.
The analysis therefore needs to be interpreted according to the fields available for each calculation.
## 7.4 SQL Analysis
The prepared dataset was imported into SQL Server for further investigation.
I developed ten business-question categories and several supporting queries under each category.
The analysis involved:
•	SELECT statements and filtering.
•	GROUP BY and aggregate functions.
•	HAVING conditions.
•	ORDER BY and TOP.
•	CASE expressions.
•	Subqueries and CTEs.
•	Window functions.
•	Calculated ratios and percentage comparisons.
These techniques were used to investigate different aspects of player performance and club characteristics.
## 7.5 Power BI Dashboard Development
After completing the SQL analysis, I developed a four-page Power BI dashboard.
The dashboard combines key performance indicators with charts that allow users to compare players, clubs, positions and nationalities.
Four synchronized slicers were incorporated:
•	Nationality
•	Club
•	Age
•	Best Position
I tested the slicer synchronization across the four pages to confirm that selecting a filter on one page also updates the other pages.
# 8. Business Questions Investigated
The project was organized around ten major business questions.
Business Question 1: Which clubs have the strongest player portfolios?
This analysis examined club squad strength by comparing squad size, average overall rating and average potential.
The objective was to identify clubs with relatively strong player portfolios rather than relying on squad size alone.
Business Question 2: Who are the most valuable players in the transfer market?
This section investigated player market values, the clubs with the highest combined player market values, differences between playing positions and the relationship between overall ratings and market values.
Business Question 3: Which young players offer the greatest development potential?
The analysis focused on younger players and examined their potential ratings and development gaps.
Development gap was calculated as:
Development Gap = Potential Rating - Overall Rating
This provides a simple way to identify players whose recorded potential is higher than their current overall rating.
Business Question 4: How does age influence player performance and market value?
This analysis examined differences across age groups, including player ratings, potential and market value.
The objective was to understand how player age relates to the indicators available in the dataset.
Business Question 5: Which playing positions demonstrate the strongest performance?
This section compares players across their best position categories.
The analysis considered player counts, average overall ratings, elite-player representation and development gaps.
One of the important findings from the position analysis was that attacking midfielders (CAM) recorded the highest average development gap among the position examples reviewed.
Business Question 6: Which players offer the best value for money?
This analysis compares player ratings with market values and wages.
One of the calculated indicators was:
Market Value per Rating Point = Market Value / Overall Rating
A lower ratio indicates a relatively lower recorded market value for each overall-rating point.
This is a screening measure, not proof that a player is undervalued or represents a profitable transfer.
Business Question 7: Which nationalities produce the strongest football talent?
The nationality analysis investigated:
•	Number of players by nationality.
•	Average overall rating.
•	Elite-player percentage.
•	Average potential and development gap.
A minimum player-count threshold was used in relevant comparisons to reduce the influence of nationalities represented by very small groups.
For the elite-player analysis, an elite player was defined as someone with an overall rating of at least 80.
Business Question 8: How do players compare in technical and physical attributes?
This section examined player attributes, including attacking, skill, movement, power, mentality, defending and goalkeeping.
The purpose was to understand how different player groups and positions compare across these characteristics.
Business Question 9: Which clubs have the highest wage commitments and financial indicators?
This analysis investigated:
•	Total weekly wage expenditure by club.
•	Average weekly wages.
•	Market value relative to weekly wage commitments.
•	Players with the highest individual wages.
The intention was to examine financial differences between clubs and understand how player wages compare with their market values.
Business Question 10: Which players attract the most attention, and what relates to their popularity?
The popularity analysis used the dataset's Hits field as an indicator of recorded player attention.
The investigation considered the most popular players, popularity categories, club-level popularity and comparisons between popularity, overall ratings, potential and market value.
The popularity indicator should be understood as a dataset-specific measure rather than a complete measurement of a player's public reputation.
# 9. Key Performance Indicators
The Power BI dashboard includes several indicators designed to provide an overview of the dataset.
KPI	Description
Total Players	Number of player records
Average Overall Rating	Average OVA across players
Average Potential	Average POT across players
Average Player Age	Average age of players
Total Market Value	Sum of recorded player market values
Total Clubs	Number of distinct clubs
Average Player Value	Average recorded market value
Average Weekly Wage	Average recorded wage
Total Nationalities	Number of distinct nationalities
Total Elite Players	Players with OVA of at least 80
Highly Popular Players	Players with at least 1,000 recorded hits
Average Player Hits	Average recorded player hits

The principal overview measures returned:
Indicator	Result
Total Players	18,979
Average Overall Rating	65.72
Average Potential	71.14
Average Player Age	25.19

Total Market Value	Approximately 50 billion in displayed dataset units
The market-value figure should be interpreted with the dataset's GSP field definition and the missing-value limitation in mind.
# 10. Analysis and Findings
The analysis considered player performance, age, market value, club comparisons, positions, nationality and popularity.
## 10.1 Player Performance and Potential
The dataset's average overall rating was 65.72, while average potential was 71.14.
This indicates that the average recorded potential rating was higher than the average current overall rating.
The difference provides a useful starting point for exploring player development potential, although potential ratings should not be interpreted as guaranteed future performance.
## 10.2 Playing Position Analysis
The position analysis showed that player representation varies considerably across positions.
Some of the position counts identified in the SQL analysis were:
Position	Number of Players
CB	3,686
ST	2,680
CAM	2,299
GK	2,075
CM	1,047
The development-gap comparison also identified differences between positions.
The highest average development gaps among the reported leading positions were:
Position	Average Development Gap
Position	Average Development Gap
CAM	7.62
RM	6.36
LWB	5.83
This suggests that attacking midfielders had a larger average difference between their potential and overall ratings than the other positions listed.
## 10.3 Young Player Development
The young-player analysis focused on players aged 21 and below in the original SQL business question, while the Power BI scouting analysis also used an age threshold of 23 or below.
The distinction was retained because the two analyses served different purposes.
The development-gap calculation helped identify players whose potential ratings exceeded their current ratings.
## 10.4 Market Value and Player Evaluation
Market value was examined at player, club and position levels.
The analysis also introduced a market-value-per-rating-point indicator to compare recorded market values against overall ratings.
Because almost half of the records have missing market values, market-value findings should be interpreted using only the available records rather than assuming that every player has a complete financial valuation.
## 10.5 Nationality and Player Representation
The nationality analysis covered 164 distinct nationalities.
It examined the number of players represented by each nationality, average overall ratings, potential ratings and elite-player percentages.
The use of a minimum player-count threshold helped make comparisons more meaningful by reducing the effect of very small nationality groups.
## 10.6 Club Financial Analysis
Club financial analysis considered total market value, average player value and average weekly wages.
The objective was to compare clubs from both squad-value and wage perspectives.
These indicators provide descriptive information about the financial characteristics of the recorded squads. They do not independently establish whether a club is financially efficient or profitable.
## 10.7 Player Popularity
The popularity analysis used player hits to identify players with higher recorded attention.
The Power BI dashboard presents the leading players by this indicator and allows users to explore popularity alongside other player characteristics.
Since 2,595 records have missing hits values, popularity comparisons are based on the available observations.
# 11. Power BI Dashboard Development
One of the major deliverables of this project was the development of a four-page interactive Power BI dashboard.
The pages were designed to address different analytical perspectives while maintaining a consistent visual identity.
# 11.1 Page 1 – FIFA Executive Overview
This page provides a general summary of the player dataset.
It presents the main performance indicators, including total players, average overall rating, average potential, average age and total market value.
The visualizations provide an overview of player distribution across positions and age groups.
 

## 11.2 Page 2 – Player Performance & Scouting
This page focuses on player-level performance and scouting indicators.
It includes comparisons of average overall ratings and potential across positions, an analysis of younger players, and a value-for-money comparison.
The purpose is to make it easier to explore player performance and identify potential scouting candidates.
 

## 11.3 Page 3 – Club Financial & Market Intelligence
This page examines club-level financial indicators.
It presents total clubs, total market value, average player value and average weekly wages.
The charts compare clubs according to their combined player market values, average wages, average player market values and the relationship between club market value and average weekly wages.

 



## 11.4 Page 4 – Global Talent & Player Popularity
This page focuses on nationality comparisons and player popularity.
It includes nationality-level player counts, average overall ratings, elite-player percentages and the most popular players.
It provides another perspective on how player representation and performance indicators vary across the dataset.
 



## 11.5 Interactive Filtering
Four slicers were incorporated into the dashboard:
•	Nationality
•	Club
•	Age
•	Best Position
The slicers were synchronized across all four pages.
This means that users can select a nationality, club, age range or position and explore the corresponding results throughout the dashboard.
I also tested the synchronisation to confirm that the selected filters update the other pages correctly.
# 12. Key Business Insights
The analysis provides several useful observations.
1.	Player potential exceeds average current ratings: The average potential rating of 71.14 is higher than the average overall rating of 65.72.
2.	Player representation differs by position: Centre-backs, strikers, attacking midfielders and goalkeepers are among the most represented positions in the dataset.
3.	Development gaps vary across positions: CAM, RM and LWB recorded notable average development gaps in the position comparison.
4.	Club comparisons require more than squad size: Looking at average ratings and potential alongside squad size provides a more informative picture of squad strength.
5.	Market value and wages provide different perspectives: A player's recorded market value and wage can be compared with performance ratings to support further evaluation.
6.	Nationality comparisons require sufficient representation: Applying a minimum player-count threshold helps reduce misleading comparisons involving very small groups.
7.	Popularity is not the same as performance: Player hits can provide an indication of attention, but they should not be treated as a direct measure of football ability.
# 13. Business Recommendations
Based on the analytical framework and findings, the following recommendations are worth considering.
## 13.1 Use Multiple Indicators During Player Recruitment
Recruitment decisions should not rely on overall ratings alone. Age, potential, position, market value and wage commitments should also be considered.
## 13.2 Investigate Players with Larger Development Gaps
Players with relatively large differences between potential and overall ratings may warrant further scouting attention.
However, additional performance information and direct scouting assessments would be needed before making recruitment decisions.
## 13.3 Compare Club Portfolios Using Several Measures
Clubs should be compared using squad size, average ratings, potential and market value rather than a single indicator.
This provides a broader picture of the characteristics of their player portfolios.
## 13.4 Consider Value and Wage Indicators Together
Market-value-per-rating-point and wage-per-rating-point measures can serve as preliminary screening tools.
They should be combined with factors such as player age, contract length, position, availability and performance consistency.
## 13.5 Interpret Nationality Rankings Carefully
Nationalities with very small player populations should not automatically be ranked alongside larger groups without considering sample size.
## 13.6 Treat Popularity as a Separate Analytical Dimension
Popularity indicators can be useful when examining player attention and engagement but should not replace performance-based evaluation.
# 14. Challenges Encountered and Solutions
Working through this project involved several practical challenges across Excel, SQL Server and Power BI.
SQL Query Errors
Some SQL queries required corrections during development, particularly when working with aggregate calculations, subqueries and data types.
For example, one of the financial calculations produced an arithmetic overflow error when converting an expression to an integer.
The calculation was reviewed and adjusted to use an appropriate numeric data type.
SQL Query Structure
Some analytical questions required more than a straightforward SELECT statement.
I worked with CTEs, subqueries, aggregate expressions and window functions to organize the calculations and make the queries more manageable.
Power BI Measure Development
Some DAX measures required additional attention to avoid circular dependencies and ensure that calculations were performed in the correct table context.
The measures were reviewed and recreated where necessary.
Data Visualization and Formatting
Dashboard development involved decisions about chart selection, labels, number formatting, layout and readability.
I refined the dashboard through multiple stages to improve how the information was presented.
Cross-Page Filtering
I incorporated four slicers and synchronized them across all four dashboard pages.
I then tested the filtering behavior to confirm that selections made on one page affected the other pages as intended.
These challenges reinforced an important part of practical data analytics: completing a project involves testing, troubleshooting and refining the work, not simply writing queries or creating charts.
# 15. Project Limitations
Although the project provides useful analytical observations, some limitations should be considered.
Missing market values: Approximately 49.69% of the records have missing values in the Value (GSP) column. This limits the number of players available for complete market-value comparisons.
Missing popularity records: Approximately 13.67% of records have missing values in the Hits column. Popularity analysis therefore relies on available observations.
Potential ratings are estimates: The potential rating is a recorded dataset indicator. It should not be interpreted as a guarantee of future development.
Limited financial context: Market value and wage figures do not provide a complete picture of club financial performance. Other information, including transfer costs, operating expenses and revenue, would be required for a broader financial assessment.
Descriptive analysis: The project identifies patterns and associations but does not establish causal relationships between player age, nationality, performance, popularity or market value.
Dataset scope: The findings reflect the records and definitions contained in the supplied FIFA dataset. They should not automatically be treated as a description of current real-world football conditions.
# 16. Conclusion
This FIFA Player Analytics project provided an opportunity to work through a complete data analytics and business intelligence workflow using a football-related dataset.
I started with data preparation in Microsoft Excel, moved into SQL Server Management Studio for data validation and analysis, and completed the project by developing an interactive four-page Power BI dashboard.
The analysis covered ten business-question categories, including club strength, player market value, development potential, age, playing positions, value for money, nationality, technical and physical attributes, wage commitments and popularity.
One of the most important lessons from the project was the value of examining information from different perspectives. A player's overall rating alone does not provide a complete picture. Potential, age, position, financial indicators and other characteristics can add useful context.
The project also strengthened my ability to work with larger datasets, structure SQL queries, develop DAX measures, troubleshoot analytical problems and communicate findings through visualizations.
More importantly, it demonstrated how different analytical tools can work together to transform raw player records into information that is easier to understand and explore.
This project forms part of my continued development in data analytics, business intelligence and data-driven decision-making.
# 17. Skills Demonstrated
Microsoft Excel
•	Data inspection and cleaning.
•	Data preparation and organization.
•	Spreadsheet management.
•	Data quality checks.
SQL Server Management Studio
•	Database and table management.
•	Data querying and filtering.
•	Aggregate functions and GROUP BY.
•	Subqueries and Common Table Expressions.
•	Window functions.
•	CASE expressions.
•	Data validation.
•	Analytical calculations and comparisons.
Microsoft Power BI
•	Data modelling and report development.
•	DAX measures.
•	Calculated columns.
•	KPI cards.
•	Bar and column charts.
•	Scatter charts.
•	Interactive slicers.
•	Cross-page slicer synchronization.
•	Dashboard layout and formatting.
Analytical and Business Skills
•	Exploratory data analysis.
•	Sports analytics.
•	Player performance evaluation.
•	Comparative analysis.
•	Financial indicator analysis.
•	Business interpretation.
•	Analytical problem-solving.
•	Communicating findings through visualizations.
Only include files that are actually present in the repository. The cleaned dataset supplied for this report is currently in CSV format.
## 18. Connect With Me

**Olalekan Olayinka Daniel** 
Data Analytics | Mathematics | Business Intelligence
- **GitHub:** [oladola-dev](https://github.com/oladola-dev/FIFA-Player-Analytics)
- **LinkedIn:** [Olalekan Olayinka Daniel](https://linkedin.com/in/olalekan-olayinka-206135194)



