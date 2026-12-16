create database Fifa;

USE Fifa;
GO
select * from Fifa;
--Business Question 1: Which clubs have the strongest player portfolios?
SELECT TOP 10
    Club,
    COUNT(*) AS Squad_Size,
    CAST(AVG(CAST(OVA AS DECIMAL(10,2))) AS DECIMAL(10,2))
        AS Average_Overall_Rating,
    CAST(AVG(CAST(POT AS DECIMAL(10,2))) AS DECIMAL(10,2))
        AS Average_Potential

FROM dbo.Fifa

WHERE Club IS NOT NULL
  AND Club <> 'No Club'

GROUP BY Club

HAVING COUNT(*) >= 15

ORDER BY
    Average_Overall_Rating DESC,
    Squad_Size DESC;


    --Business Question 2: Who are the most valuable players in the transfer market?
    --2A, Top 20 most valuable players
SELECT TOP 20
    ID,
    LongName,
    Age,
    Club,
    Best_Position,
    OVA AS Overall_Rating,
    POT AS Potential_Rating,
    Value_GSP AS Market_Value

FROM dbo.Fifa

WHERE Value_GSP IS NOT NULL
  AND Value_GSP > 0

ORDER BY Value_GSP DESC;


--2B, Which clubs have the highest total player market value?
SELECT TOP 10
    Club,
    COUNT(*) AS Total_Players,

    SUM(CAST(Value_GSP AS BIGINT))
        AS Total_Market_Value,

    AVG(CAST(Value_GSP AS DECIMAL(18,2)))
        AS Average_Market_Value

FROM dbo.Fifa

WHERE Club IS NOT NULL
  AND Club <> 'No Club'
  AND Value_GSP IS NOT NULL
  AND Value_GSP > 0

GROUP BY Club

ORDER BY
    Total_Market_Value DESC;


--2C, Which playing positions have the highest average market value?
SELECT
    Best_Position,
    COUNT(*) AS Total_Players,
    AVG(CAST(Value_GSP AS DECIMAL(18,2)))
        AS Average_Market_Value,
    MAX(Value_GSP) AS Highest_Market_Value

FROM dbo.Fifa

WHERE Best_Position IS NOT NULL
  AND Value_GSP IS NOT NULL
  AND Value_GSP > 0

GROUP BY Best_Position

ORDER BY Average_Market_Value DESC;


ORDER BY Total_Market_Value DESC;


--2D, What is the relationship between player ratings and market value?
SELECT
    OVA AS Overall_Rating,
    COUNT(*) AS Total_Players,
    AVG(CAST(Value_GSP AS DECIMAL(18,2)))
        AS Average_Market_Value

FROM dbo.Fifa

WHERE OVA IS NOT NULL
  AND Value_GSP IS NOT NULL
  AND Value_GSP > 0

GROUP BY OVA

ORDER BY OVA DESC;



--Business Question 3, Which young players offer the greatest development potential?
--3A, Top 20 young players by potential
SELECT TOP 20
    ID,
    LongName,
    Age,
    Nationality,
    Club,
    Best_Position,
    OVA AS Current_Rating,
    POT AS Potential_Rating,
    (POT - OVA) AS Development_Gap

FROM dbo.Fifa

WHERE Age <= 21
  AND OVA IS NOT NULL
  AND POT IS NOT NULL

ORDER BY
    POT DESC,
    OVA DESC,
    Development_Gap DESC;


    --3B, Players with the largest development gaps
    
SELECT TOP 20
    ID,
    LongName,
    Age,
    Nationality,
    Club,
    Best_Position,
    OVA AS Current_Rating,
    POT AS Potential_Rating,
    (POT - OVA) AS Development_Gap

FROM dbo.Fifa

WHERE Age <= 21
  AND POT > OVA

ORDER BY
    Development_Gap DESC,
    POT DESC;


    --3C, Which clubs have the strongest concentration of young talents?
    
WITH Club_Talent AS
(
    SELECT
        Club,
        COUNT(*) AS Total_Squad_Size,

        SUM(CASE
            WHEN Age <= 21 THEN 1
            ELSE 0
        END) AS Young_Players,

        AVG(CASE
            WHEN Age <= 21
            THEN CAST(POT AS DECIMAL(10,2))
        END) AS Average_Young_Player_Potential

    FROM dbo.Fifa

    WHERE Club IS NOT NULL
      AND Club <> 'No Club'

    GROUP BY Club

    HAVING COUNT(*) >= 15
)

SELECT
    Club,
    Total_Squad_Size,
    Young_Players,

    CAST(
        Young_Players * 100.0 / Total_Squad_Size
        AS DECIMAL(10,2)
    ) AS Young_Player_Percentage,

    Average_Young_Player_Potential

FROM Club_Talent

ORDER BY
    Young_Player_Percentage DESC,
    Young_Players DESC;

    --3D, Which positions offer the greatest development opportunities?
SELECT
    Best_Position,

    COUNT(*) AS Total_Young_Players,

    AVG(CAST(OVA AS DECIMAL(10,2)))
        AS Average_Current_Rating,

    AVG(CAST(POT AS DECIMAL(10,2)))
        AS Average_Potential,

    AVG(CAST(POT - OVA AS DECIMAL(10,2)))
        AS Average_Development_Gap,

    SUM(CASE
        WHEN POT >= 80 THEN 1
        ELSE 0
    END) AS High_Potential_Players

FROM dbo.Fifa

WHERE Age <= 21
  AND Best_Position IS NOT NULL
  AND OVA IS NOT NULL
  AND POT IS NOT NULL

GROUP BY Best_Position

ORDER BY
    Average_Potential DESC;



    --Business Question 4: How does player age influence performance and market value?
    --4A Which age groups have the highest average overall ratings?
SELECT
    CASE
        WHEN Age <= 20 THEN '16-20'
        WHEN Age <= 25 THEN '21-25'
        WHEN Age <= 30 THEN '26-30'
        WHEN Age <= 35 THEN '31-35'
        ELSE '36+'
    END AS Age_Group,

    COUNT(*) AS Total_Players,

    AVG(CAST(OVA AS DECIMAL(10,2)))
        AS Average_Overall_Rating,

    AVG(CAST(POT AS DECIMAL(10,2)))
        AS Average_Potential

FROM dbo.Fifa

WHERE Age IS NOT NULL
  AND OVA IS NOT NULL
  AND POT IS NOT NULL

GROUP BY
    CASE
        WHEN Age <= 20 THEN '16-20'
        WHEN Age <= 25 THEN '21-25'
        WHEN Age <= 30 THEN '26-30'
        WHEN Age <= 35 THEN '31-35'
        ELSE '36+'
    END

ORDER BY
    MIN(Age);


    --4B, At what age do players demonstrate their strongest performance?
    
SELECT
    Age,
    COUNT(*) AS Total_Players,

    AVG(CAST(OVA AS DECIMAL(10,2)))
        AS Average_Overall_Rating,

    MAX(OVA) AS Highest_Overall_Rating,

    AVG(CAST(POT AS DECIMAL(10,2)))
        AS Average_Potential

FROM dbo.Fifa

WHERE Age IS NOT NULL
  AND OVA IS NOT NULL
  AND POT IS NOT NULL

GROUP BY Age

HAVING COUNT(*) >= 10

ORDER BY
    Average_Overall_Rating DESC;


    --4C, How does player market value change with age?

SELECT
    CASE
        WHEN Age <= 20 THEN '16-20'
        WHEN Age <= 25 THEN '21-25'
        WHEN Age <= 30 THEN '26-30'
        WHEN Age <= 35 THEN '31-35'
        ELSE '36+'
    END AS Age_Group,

    COUNT(*) AS Total_Players,

    AVG(CAST(Value_GSP AS DECIMAL(18,2)))
        AS Average_Market_Value,

    MAX(Value_GSP) AS Highest_Market_Value,

    SUM(CAST(Value_GSP AS BIGINT))
        AS Total_Market_Value

FROM dbo.Fifa

WHERE Age IS NOT NULL
  AND Value_GSP IS NOT NULL
  AND Value_GSP > 0

GROUP BY
    CASE
        WHEN Age <= 20 THEN '16-20'
        WHEN Age <= 25 THEN '21-25'
        WHEN Age <= 30 THEN '26-30'
        WHEN Age <= 35 THEN '31-35'
        ELSE '36+'
    END

ORDER BY MIN(Age);



    --4D, How does player potential decline or change with age?    
SELECT
    Age,

    COUNT(*) AS Total_Players,

    AVG(CAST(POT AS DECIMAL(10,2)))
        AS Average_Potential,

    AVG(CAST(OVA AS DECIMAL(10,2)))
        AS Average_Overall_Rating,

    AVG(CAST(POT - OVA AS DECIMAL(10,2)))
        AS Average_Development_Gap

FROM dbo.Fifa

WHERE Age IS NOT NULL
  AND OVA IS NOT NULL
  AND POT IS NOT NULL

GROUP BY Age

ORDER BY Age;


--Business Question 5: Which player positions have the strongest performance ratings?
--5A, Overall performance by player position
SELECT
    Best_Position,
    COUNT(*) AS Total_Players,
    AVG(CAST(OVA AS DECIMAL(10,2))) AS Average_Overall_Rating,
    MAX(OVA) AS Highest_Overall_Rating,
    AVG(CAST(POT AS DECIMAL(10,2))) AS Average_Potential
FROM dbo.Fifa
WHERE Best_Position IS NOT NULL
  AND OVA IS NOT NULL
  AND POT IS NOT NULL
GROUP BY Best_Position
ORDER BY Average_Overall_Rating DESC;


--5B, Which positions have the highest concentration of elite players?
SELECT
    Best_Position,
    COUNT(*) AS Total_Players,
    SUM(CASE WHEN OVA >= 80 THEN 1 ELSE 0 END)
        AS Elite_Players,
    CAST(
        SUM(CASE WHEN OVA >= 80 THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS Elite_Player_Percentage,
    MAX(OVA) AS Highest_Overall_Rating
FROM dbo.Fifa
WHERE Best_Position IS NOT NULL
  AND OVA IS NOT NULL
GROUP BY Best_Position
ORDER BY Elite_Player_Percentage DESC;


--5C, Which positions have the greatest potential for future development?

SELECT
    Best_Position,
    COUNT(*) AS Total_Players,
    AVG(CAST(OVA AS DECIMAL(10,2))) AS Average_Overall_Rating,
    AVG(CAST(POT AS DECIMAL(10,2))) AS Average_Potential,
    AVG(CAST(POT - OVA AS DECIMAL(10,2)))
        AS Average_Development_Gap
FROM dbo.Fifa
WHERE Best_Position IS NOT NULL
  AND OVA IS NOT NULL
  AND POT IS NOT NULL
GROUP BY Best_Position
ORDER BY Average_Development_Gap DESC;


--Business Question 6: Which players offer the best value for money?
--6A, Identify the best-performing players relative to market value
SELECT TOP 30
    ID,
    LongName,
    Age,
    Nationality,
    Club,
    Best_Position,
    OVA AS Overall_Rating,
    Value_GSP AS Market_Value,
    CAST(
        Value_GSP / NULLIF(CAST(OVA AS DECIMAL(18,2)), 0)
        AS DECIMAL(18,2)
    ) AS Market_Value_Per_Rating_Point
FROM dbo.Fifa
WHERE OVA IS NOT NULL
  AND Value_GSP IS NOT NULL
  AND Value_GSP > 0
ORDER BY Market_Value_Per_Rating_Point ASC;


--6B, Identify high-rated players with relatively low market values
SELECT TOP 30
    ID,
    LongName,
    Age,
    Nationality,
    Club,
    Best_Position,
    OVA AS Overall_Rating,
    POT AS Potential_Rating,
    Value_GSP AS Market_Value
FROM dbo.Fifa
WHERE OVA >= 75
  AND Value_GSP > 0
ORDER BY Value_GSP ASC, OVA DESC;


--6C, Which players provide the best performance relative to wages?
SELECT TOP 30
    ID,
    LongName,
    Age,
    Club,
    Best_Position,
    OVA AS Overall_Rating,
    Wage_GSP AS Weekly_Wage,
    CAST(
        Wage_GSP / NULLIF(CAST(OVA AS DECIMAL(18,2)), 0)
        AS DECIMAL(18,2)
    ) AS Wage_Per_Rating_Point
FROM dbo.Fifa
WHERE OVA IS NOT NULL
  AND Wage_GSP IS NOT NULL
  AND Wage_GSP > 0
ORDER BY Wage_Per_Rating_Point ASC;

--6D, Which clubs obtain the best average player performance relative to their wage commitments?
SELECT
    Club,
    COUNT(*) AS Squad_Size,
    AVG(CAST(OVA AS DECIMAL(10,2))) AS Average_Overall_Rating,
    AVG(CAST(Wage_GSP AS DECIMAL(18,2))) AS Average_Weekly_Wage,
    CAST(
        AVG(CAST(Wage_GSP AS DECIMAL(18,2)))
        / NULLIF(AVG(CAST(OVA AS DECIMAL(10,2))), 0)
        AS DECIMAL(18,2)
    ) AS Average_Wage_Per_Rating_Point
FROM dbo.Fifa
WHERE Club IS NOT NULL
  AND Club <> 'No Club'
  AND OVA IS NOT NULL
  AND Wage_GSP IS NOT NULL
  AND Wage_GSP > 0
GROUP BY Club
HAVING COUNT(*) >= 15
ORDER BY Average_Wage_Per_Rating_Point ASC;


--Business Question 7: Which nationalities produce the strongest football talent?
--7A, Which nationalities have the highest number of players?
SELECT TOP 20
    Nationality,
    COUNT(*) AS Total_Players,
    AVG(CAST(OVA AS DECIMAL(10,2))) AS Average_Overall_Rating,
    AVG(CAST(POT AS DECIMAL(10,2))) AS Average_Potential
FROM dbo.Fifa
WHERE Nationality IS NOT NULL
GROUP BY Nationality
HAVING COUNT(*) >= 30
ORDER BY Total_Players DESC;


--7B, Which nationalities have the highest average player ratings?
SELECT TOP 20
    Nationality,
    COUNT(*) AS Total_Players,
    AVG(CAST(OVA AS DECIMAL(10,2))) AS Average_Overall_Rating,
    MAX(OVA) AS Highest_Overall_Rating,
    AVG(CAST(POT AS DECIMAL(10,2))) AS Average_Potential
FROM dbo.Fifa
WHERE Nationality IS NOT NULL
  AND OVA IS NOT NULL
  AND POT IS NOT NULL
GROUP BY Nationality
HAVING COUNT(*) >= 30
ORDER BY Average_Overall_Rating DESC;

--7C, Which nationalities have the highest concentration of elite players?
SELECT TOP 20
    Nationality,
    COUNT(*) AS Total_Players,
    SUM(CASE WHEN OVA >= 80 THEN 1 ELSE 0 END)
        AS Elite_Players,
    CAST(
        SUM(CASE WHEN OVA >= 80 THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS Elite_Player_Percentage
FROM dbo.Fifa
WHERE Nationality IS NOT NULL
  AND OVA IS NOT NULL
GROUP BY Nationality
HAVING COUNT(*) >= 30
ORDER BY Elite_Player_Percentage DESC;

--7D, Which nationalities have the greatest future development potential?
SELECT TOP 20
    Nationality,
    COUNT(*) AS Total_Players,
    AVG(CAST(OVA AS DECIMAL(10,2))) AS Average_Overall_Rating,
    AVG(CAST(POT AS DECIMAL(10,2))) AS Average_Potential,
    AVG(CAST(POT - OVA AS DECIMAL(10,2)))
        AS Average_Development_Gap
FROM dbo.Fifa
WHERE Nationality IS NOT NULL
  AND OVA IS NOT NULL
  AND POT IS NOT NULL
GROUP BY Nationality
HAVING COUNT(*) >= 30
ORDER BY Average_Development_Gap DESC;


--Business Question 8: How competitive are players across technical and physical
--8A, Which player attributes have the highest average ratings?
SELECT
    COUNT(*) AS Total_Players,
    AVG(CAST(Attacking AS DECIMAL(10,2))) AS Average_Attacking,
    AVG(CAST(Skill AS DECIMAL(10,2))) AS Average_Skill,
    AVG(CAST(Movement AS DECIMAL(10,2))) AS Average_Movement,
    AVG(CAST(Power AS DECIMAL(10,2))) AS Average_Power,
    AVG(CAST(Mentality AS DECIMAL(10,2))) AS Average_Mentality,
    AVG(CAST(Defending AS DECIMAL(10,2))) AS Average_Defending,
    AVG(CAST(Goalkeeping AS DECIMAL(10,2))) AS Average_Goalkeeping
FROM dbo.Fifa;

--8B, Which individual technical and physical attributes are strongest?

SELECT
    AVG(CAST(Crossing AS DECIMAL(10,2))) AS Average_Crossing,
    AVG(CAST(Finishing AS DECIMAL(10,2))) AS Average_Finishing,
    AVG(CAST(Short_Passing AS DECIMAL(10,2))) AS Average_Short_Passing,
    AVG(CAST(Dribbling AS DECIMAL(10,2))) AS Average_Dribbling,
    AVG(CAST(Acceleration AS DECIMAL(10,2))) AS Average_Acceleration,
    AVG(CAST(Sprint_Speed AS DECIMAL(10,2))) AS Average_Sprint_Speed,
    AVG(CAST(Stamina AS DECIMAL(10,2))) AS Average_Stamina,
    AVG(CAST(Strength AS DECIMAL(10,2))) AS Average_Strength,
    AVG(CAST(Interceptions AS DECIMAL(10,2))) AS Average_Interceptions,
    AVG(CAST(Standing_Tackle AS DECIMAL(10,2))) AS Average_Standing_Tackle
FROM dbo.Fifa;

--8C, Which player positions have the strongest technical and physical profiles?

SELECT
    Best_Position,
    COUNT(*) AS Total_Players,
    AVG(CAST(Attacking AS DECIMAL(10,2))) AS Average_Attacking,
    AVG(CAST(Skill AS DECIMAL(10,2))) AS Average_Skill,
    AVG(CAST(Movement AS DECIMAL(10,2))) AS Average_Movement,
    AVG(CAST(Power AS DECIMAL(10,2))) AS Average_Power,
    AVG(CAST(Mentality AS DECIMAL(10,2))) AS Average_Mentality,
    AVG(CAST(Defending AS DECIMAL(10,2))) AS Average_Defending
FROM dbo.Fifa
WHERE Best_Position IS NOT NULL
GROUP BY Best_Position
ORDER BY Average_Skill DESC;


--8D, Which players have the strongest overall attribute profiles?

SELECT TOP 30
    ID,
    LongName,
    Age,
    Nationality,
    Club,
    Best_Position,
    OVA AS Overall_Rating,
    Attacking,
    Skill,
    Movement,
    Power,
    Mentality,
    Defending,
    Goalkeeping,
    Total_Stats
FROM dbo.Fifa
WHERE Total_Stats IS NOT NULL
ORDER BY Total_Stats DESC, OVA DESC;


--Business Question 9: Which clubs have the highest wage commitments and financial
--9A, Which clubs have the highest total weekly wage expenditure?
SELECT TOP 20
    Club,
    COUNT(*) AS Squad_Size,
    SUM(CAST(Wage_GSP AS BIGINT)) AS Total_Weekly_Wages,
    AVG(CAST(Wage_GSP AS DECIMAL(18,2))) AS Average_Weekly_Wage,
    MAX(Wage_GSP) AS Highest_Individual_Wage
FROM dbo.Fifa
WHERE Club IS NOT NULL
  AND Club <> 'No Club'
  AND Wage_GSP IS NOT NULL
GROUP BY Club
ORDER BY Total_Weekly_Wages DESC;

--9B, Which clubs pay the highest average weekly wages?
SELECT TOP 20
    Club,
    COUNT(*) AS Squad_Size,
    AVG(CAST(Wage_GSP AS DECIMAL(18,2))) AS Average_Weekly_Wage,
    MAX(Wage_GSP) AS Highest_Individual_Wage,
    MIN(Wage_GSP) AS Lowest_Individual_Wage
FROM dbo.Fifa
WHERE Club IS NOT NULL
  AND Club <> 'No Club'
  AND Wage_GSP IS NOT NULL
GROUP BY Club
HAVING COUNT(*) >= 15
ORDER BY Average_Weekly_Wage DESC;

--9C, Which clubs have the greatest market value relative to their wage commitments?
SELECT TOP 20
    Club,
    COUNT(*) AS Squad_Size,
    SUM(CAST(Value_GSP AS BIGINT)) AS Total_Market_Value,
    SUM(CAST(Wage_GSP AS BIGINT)) AS Total_Weekly_Wages,
    CAST(
        SUM(CAST(Value_GSP AS DECIMAL(18,2)))
        / NULLIF(SUM(CAST(Wage_GSP AS DECIMAL(18,2))), 0)
        AS DECIMAL(18,2)
    ) AS Market_Value_To_Weekly_Wage_Ratio
FROM dbo.Fifa
WHERE Club IS NOT NULL
  AND Club <> 'No Club'
  AND Value_GSP IS NOT NULL
  AND Wage_GSP IS NOT NULL
  AND Wage_GSP > 0
GROUP BY Club
HAVING COUNT(*) >= 15
ORDER BY Market_Value_To_Weekly_Wage_Ratio DESC;


--9D, Which players earn the highest weekly wages?
SELECT TOP 30
    ID,
    LongName,
    Age,
    Nationality,
    Club,
    Best_Position,
    OVA AS Overall_Rating,
    POT AS Potential_Rating,
    Wage_GSP AS Weekly_Wage,
    Value_GSP AS Market_Value
FROM dbo.Fifa
WHERE Wage_GSP IS NOT NULL
  AND Wage_GSP > 0
ORDER BY Wage_GSP DESC;


--Business Question 10: Which players attract the most attention, and what drives their popularity?
--10A, Who are the most popular players?

USE Fifa;
GO

SELECT TOP 30
    ID,
    LongName,
    Age,
    Nationality,
    Club,
    Best_Position,
    OVA AS Overall_Rating,
    POT AS Potential_Rating,
    Value_GSP AS Market_Value,
    Hits
FROM dbo.Fifa
WHERE Hits IS NOT NULL
ORDER BY Hits DESC;


--10B, Is player popularity associated with overall performance?
SELECT
    CASE
        WHEN Hits >= 1000 THEN 'Very High Popularity'
        WHEN Hits >= 500 THEN 'High Popularity'
        WHEN Hits >= 100 THEN 'Moderate Popularity'
        ELSE 'Low Popularity'
    END AS Popularity_Category,
    COUNT(*) AS Total_Players,
    AVG(CAST(Hits AS DECIMAL(18,2))) AS Average_Hits,
    AVG(CAST(OVA AS DECIMAL(10,2))) AS Average_Overall_Rating,
    AVG(CAST(POT AS DECIMAL(10,2))) AS Average_Potential
FROM dbo.Fifa
WHERE Hits IS NOT NULL
  AND OVA IS NOT NULL
  AND POT IS NOT NULL
GROUP BY
    CASE
        WHEN Hits >= 1000 THEN 'Very High Popularity'
        WHEN Hits >= 500 THEN 'High Popularity'
        WHEN Hits >= 100 THEN 'Moderate Popularity'
        ELSE 'Low Popularity'
    END
ORDER BY Average_Hits DESC;


--10C, Which clubs have the highest player popularity?
SELECT TOP 20
    Club,
    COUNT(*) AS Squad_Size,
    SUM(CAST(Hits AS BIGINT)) AS Total_Player_Hits,
    AVG(CAST(Hits AS DECIMAL(18,2))) AS Average_Player_Hits,
    MAX(Hits) AS Highest_Player_Hits
FROM dbo.Fifa
WHERE Club IS NOT NULL
  AND Club <> 'No Club'
  AND Hits IS NOT NULL
GROUP BY Club
HAVING COUNT(*) >= 15
ORDER BY Total_Player_Hits DESC;

--10D, Is popularity associated with player market value?
SELECT
    CASE
        WHEN Hits >= 1000 THEN 'Very High Popularity'
        WHEN Hits >= 500 THEN 'High Popularity'
        WHEN Hits >= 100 THEN 'Moderate Popularity'
        ELSE 'Low Popularity'
    END AS Popularity_Category,
    COUNT(*) AS Total_Players,
    AVG(CAST(Hits AS DECIMAL(18,2))) AS Average_Hits,
    AVG(CAST(Value_GSP AS DECIMAL(18,2))) AS Average_Market_Value,
    AVG(CAST(OVA AS DECIMAL(10,2))) AS Average_Overall_Rating
FROM dbo.Fifa
WHERE Hits IS NOT NULL
  AND Value_GSP IS NOT NULL
  AND OVA IS NOT NULL
GROUP BY
    CASE
        WHEN Hits >= 1000 THEN 'Very High Popularity'
        WHEN Hits >= 500 THEN 'High Popularity'
        WHEN Hits >= 100 THEN 'Moderate Popularity'
        ELSE 'Low Popularity'
    END
ORDER BY Average_Market_Value DESC;
