-- 1. Create database and uses it 
CREATE DATABASE IF NOT EXISTS india_legacy_businesses;
USE india_legacy_businesses;

-- Drop child table first to respect Foreign Key constraints on re-runs
DROP TABLE IF EXISTS indian_businesses;
DROP TABLE IF EXISTS sectors;
DROP TABLE IF EXISTS states;

-- 2. Create Three Tables (sectors,states,indain_businesses)
CREATE TABLE sectors (
    sector_code VARCHAR(10) PRIMARY KEY,
    sector_name VARCHAR(60) NOT NULL,
    industry_group VARCHAR(50) NOT NULL
);

CREATE TABLE states (
    state_code CHAR(2) PRIMARY KEY,
    state_name VARCHAR(40) NOT NULL,
    zone VARCHAR(20) NOT NULL
);

CREATE TABLE indian_businesses (
    business_id INT PRIMARY KEY,
    business_name VARCHAR(80) NOT NULL UNIQUE,
    year_founded INT NOT NULL CHECK (year_founded BETWEEN 1700 AND 2026),
    sector_code VARCHAR(10) NOT NULL,
    state_code CHAR(2) NOT NULL,
    ownership_type VARCHAR(30) NOT NULL,
    is_listed VARCHAR(5) NOT NULL CHECK (is_listed IN ('Yes', 'No')),
    CONSTRAINT fk_sector FOREIGN KEY (sector_code) REFERENCES sectors(sector_code),
    CONSTRAINT fk_state FOREIGN KEY (state_code) REFERENCES states(state_code)
);


-- 3. Insert Data into sectors
INSERT INTO sectors (sector_code, sector_name, industry_group) VALUES
    ('SEC01', 'Banking & Finance', 'Financial Services'),
    ('SEC02', 'Manufacturing & Engineering', 'Industrial & Manufacturing'),
    ('SEC03', 'FMCG & Food', 'Consumer & Retail'),
    ('SEC04', 'Textiles & Apparel', 'Industrial & Manufacturing'),
    ('SEC05', 'Pharmaceuticals & Healthcare', 'Healthcare & Chemicals'),
    ('SEC06', 'Conglomerate', 'Diversified'),
    ('SEC07', 'Media & Publishing', 'Services & Infrastructure'),
    ('SEC08', 'Energy & Utilities', 'Services & Infrastructure'),
    ('SEC09', 'Retail & Jewellery', 'Consumer & Retail'),
    ('SEC10', 'Hospitality & Tourism', 'Services & Infrastructure'),
    ('SEC11', 'Tea & Plantations', 'Agriculture & Resources'),
    ('SEC12', 'Defence & Shipbuilding', 'Industrial & Manufacturing'),
    ('SEC13', 'Automotive & Transport', 'Industrial & Manufacturing'),
    ('SEC14', 'Chemicals & Paints', 'Healthcare & Chemicals'),
    ('SEC15', 'Mining & Metals', 'Agriculture & Resources');

-- 4. Insert data into states
INSERT INTO states (state_code, state_name, zone) VALUES
    ('MH', 'Maharashtra', 'West'),
    ('GJ', 'Gujarat', 'West'),
    ('GA', 'Goa', 'West'),
    ('TN', 'Tamil Nadu', 'South'),
    ('KA', 'Karnataka', 'South'),
    ('KL', 'Kerala', 'South'),
    ('TS', 'Telangana', 'South'),
    ('WB', 'West Bengal', 'East'),
    ('JH', 'Jharkhand', 'East'),
    ('OD', 'Odisha', 'East'),
    ('BR', 'Bihar', 'East'),
    ('DL', 'Delhi', 'North'),
    ('UP', 'Uttar Pradesh', 'North'),
    ('RJ', 'Rajasthan', 'North'),
    ('PB', 'Punjab', 'North'),
    ('HP', 'Himachal Pradesh', 'North'),
    ('UK', 'Uttarakhand', 'North'),
    ('JK', 'Jammu & Kashmir', 'North'),
    ('MP', 'Madhya Pradesh', 'Central'),
    ('AS', 'Assam', 'North-East');

-- 5. Insert data into indian_businesses
INSERT INTO indian_businesses (business_id, business_name, year_founded, sector_code, state_code, ownership_type, is_listed) VALUES
    (1, 'Wadia Group', 1736, 'SEC06', 'MH', 'Private Conglomerate', 'No'),
    (2, 'Forbes & Company', 1767, 'SEC02', 'MH', 'Private', 'Yes'),
    (3, 'State Bank of India', 1806, 'SEC01', 'MH', 'PSU', 'Yes'),
    (4, 'P. N. Gadgil Jewellers', 1832, 'SEC09', 'MH', 'Private', 'Yes'),
    (5, 'The Times Group (BCCL)', 1838, 'SEC07', 'MH', 'Private', 'No'),
    (6, 'Aditya Birla Group', 1857, 'SEC06', 'MH', 'Private Conglomerate', 'No'),
    (7, 'Greaves Cotton', 1859, 'SEC02', 'MH', 'Private', 'Yes'),
    (8, 'Bombay Burmah Trading Corp', 1863, 'SEC11', 'MH', 'Private', 'Yes'),
    (9, 'Tribhovandas Bhimji Zaveri', 1864, 'SEC09', 'MH', 'Private', 'Yes'),
    (10, 'Shapoorji Pallonji Group', 1865, 'SEC06', 'MH', 'Private Conglomerate', 'No'),
    (11, 'Tata Group', 1868, 'SEC06', 'MH', 'Private Conglomerate', 'No'),
    (12, 'Bombay Stock Exchange (BSE)', 1875, 'SEC01', 'MH', 'Private', 'Yes'),
    (13, 'CG Power & Industrial Solutions', 1878, 'SEC02', 'MH', 'Private', 'Yes'),
    (14, 'Bombay Dyeing', 1879, 'SEC04', 'MH', 'Private', 'Yes'),
    (15, 'Thomas Cook India', 1881, 'SEC10', 'MH', 'Private', 'Yes'),
    (16, 'Kirloskar Brothers', 1888, 'SEC02', 'MH', 'Private', 'Yes'),
    (17, 'Godrej & Boyce', 1897, 'SEC02', 'MH', 'Private', 'No'),
    (18, 'Indian Hotels Company (Taj)', 1902, 'SEC10', 'MH', 'Private', 'Yes'),
    (19, 'Bank of India', 1906, 'SEC01', 'MH', 'PSU', 'Yes'),
    (20, 'Cosmos Co-operative Bank', 1906, 'SEC01', 'MH', 'Cooperative', 'No'),
    (21, 'Central Bank of India', 1911, 'SEC01', 'MH', 'PSU', 'Yes'),
    (22, 'Union Bank of India', 1919, 'SEC01', 'MH', 'PSU', 'Yes'),
    (23, 'Kansai Nerolac Paints', 1920, 'SEC14', 'MH', 'Private', 'Yes'),
    (24, 'Raymond Limited', 1925, 'SEC04', 'MH', 'Private', 'Yes'),
    (25, 'Cipla', 1935, 'SEC05', 'MH', 'Private', 'Yes'),
    (26, 'Larsen & Toubro (L&T)', 1938, 'SEC02', 'MH', 'Private', 'Yes'),
    (27, 'Bajaj Auto', 1945, 'SEC13', 'MH', 'Private', 'Yes'),
    (28, 'Mahindra & Mahindra', 1945, 'SEC13', 'MH', 'Private', 'Yes'),
    (29, 'Alembic Pharmaceuticals', 1907, 'SEC05', 'GJ', 'Private', 'Yes'),
    (30, 'Vadilal Industries', 1907, 'SEC03', 'GJ', 'Private', 'Yes'),
    (31, 'Bank of Baroda', 1908, 'SEC01', 'GJ', 'PSU', 'Yes'),
    (32, 'Wagh Bakri Tea Group', 1915, 'SEC11', 'GJ', 'Private', 'No'),
    (33, 'Arvind Limited', 1931, 'SEC04', 'GJ', 'Private', 'Yes'),
    (34, 'Amul (GCMMF)', 1946, 'SEC03', 'GJ', 'Cooperative', 'No'),
    (35, 'Zydus Lifesciences', 1952, 'SEC05', 'GJ', 'Private', 'Yes'),
    (36, 'Goa Shipyard Limited', 1957, 'SEC12', 'GA', 'PSU', 'No'),
    (37, 'E.I.D. Parry (India)', 1788, 'SEC03', 'TN', 'Private', 'Yes'),
    (38, 'Higginbotham''s', 1844, 'SEC09', 'TN', 'Private', 'No'),
    (39, 'The Hindu Group', 1878, 'SEC07', 'TN', 'Private', 'No'),
    (40, 'Amrutanjan Healthcare', 1893, 'SEC05', 'TN', 'Private', 'Yes'),
    (41, 'Murugappa Group', 1900, 'SEC06', 'TN', 'Private Conglomerate', 'No'),
    (42, 'City Union Bank', 1904, 'SEC01', 'TN', 'Private', 'Yes'),
    (43, 'Indian Bank', 1907, 'SEC01', 'TN', 'PSU', 'Yes'),
    (44, 'Lakshmi Mills', 1910, 'SEC04', 'TN', 'Private', 'Yes'),
    (45, 'TVS Group', 1911, 'SEC13', 'TN', 'Private Conglomerate', 'No'),
    (46, 'Karur Vysya Bank', 1916, 'SEC01', 'TN', 'Private', 'Yes'),
    (47, 'Tamilnad Mercantile Bank', 1921, 'SEC01', 'TN', 'Private', 'Yes'),
    (48, 'Pothys', 1923, 'SEC09', 'TN', 'Private', 'No'),
    (49, 'United Breweries', 1857, 'SEC03', 'KA', 'Private', 'Yes'),
    (50, 'Canara Bank', 1906, 'SEC01', 'KA', 'PSU', 'Yes'),
    (51, 'Karnataka Soaps & Detergents', 1916, 'SEC03', 'KA', 'PSU', 'No'),
    (52, 'Karnataka Bank', 1924, 'SEC01', 'KA', 'Private', 'Yes'),
    (53, 'MTR Foods', 1924, 'SEC03', 'KA', 'Private', 'No'),
    (54, 'Hindustan Aeronautics (HAL)', 1940, 'SEC12', 'KA', 'PSU', 'Yes'),
    (55, 'The Muthoot Group', 1887, 'SEC01', 'KL', 'Private', 'Yes'),
    (56, 'Kalyan Jewellers', 1909, 'SEC09', 'KL', 'Private', 'Yes'),
    (57, 'CSB Bank', 1920, 'SEC01', 'KL', 'Private', 'Yes'),
    (58, 'Federal Bank', 1931, 'SEC01', 'KL', 'Private', 'Yes'),
    (59, 'Singareni Collieries (SCCL)', 1920, 'SEC15', 'TS', 'PSU', 'No'),
    (60, 'RPG Group', 1820, 'SEC06', 'WB', 'Private Conglomerate', 'No'),
    (61, 'Andrew Yule & Company', 1863, 'SEC02', 'WB', 'PSU', 'Yes'),
    (62, 'Spencer''s Retail', 1863, 'SEC09', 'WB', 'Private', 'Yes'),
    (63, 'Balmer Lawrie & Co.', 1867, 'SEC02', 'WB', 'PSU', 'Yes'),
    (64, 'McLeod Russel India', 1869, 'SEC11', 'WB', 'Private', 'Yes'),
    (65, 'Garden Reach Shipbuilders', 1884, 'SEC12', 'WB', 'PSU', 'Yes'),
    (66, 'Britannia Industries', 1892, 'SEC03', 'WB', 'Private', 'Yes'),
    (67, 'CESC Limited', 1897, 'SEC08', 'WB', 'Private', 'Yes'),
    (68, 'Bengal Chemicals & Pharma', 1901, 'SEC05', 'WB', 'PSU', 'No'),
    (69, 'ITC Limited', 1910, 'SEC06', 'WB', 'Private', 'Yes'),
    (70, 'ABP Group', 1922, 'SEC07', 'WB', 'Private', 'No'),
    (71, 'Berger Paints India', 1923, 'SEC14', 'WB', 'Private', 'Yes'),
    (72, 'Tata Steel', 1907, 'SEC15', 'JH', 'Private', 'Yes'),
    (73, 'Orissa Minerals Dev. Co.', 1918, 'SEC15', 'OD', 'PSU', 'Yes'),
    (74, 'Shree Baidyanath Ayurved', 1917, 'SEC05', 'BR', 'Private', 'No'),
    (75, 'Mohan Meakin', 1855, 'SEC03', 'HP', 'Private', 'Yes'),
    (76, 'Dabur India', 1884, 'SEC03', 'UP', 'Private', 'Yes'),
    (77, 'DCM Shriram', 1889, 'SEC06', 'DL', 'Private', 'Yes'),
    (78, 'Punjab National Bank', 1894, 'SEC01', 'DL', 'PSU', 'Yes'),
    (79, 'Hamdard Laboratories India', 1906, 'SEC05', 'DL', 'Private', 'No'),
    (80, 'Punjab & Sind Bank', 1908, 'SEC01', 'DL', 'PSU', 'Yes'),
    (81, 'J.K. Organisation', 1918, 'SEC06', 'UP', 'Private Conglomerate', 'No'),
    (82, 'MDH Spices', 1919, 'SEC03', 'DL', 'Private', 'No'),
    (83, 'Nainital Bank', 1922, 'SEC01', 'UK', 'Private', 'No'),
    (84, 'Gita Press', 1923, 'SEC07', 'UP', 'Private', 'No'),
    (85, 'Haldiram''s', 1937, 'SEC03', 'RJ', 'Private', 'No'),
    (86, 'Jammu & Kashmir Bank', 1938, 'SEC01', 'JK', 'PSU', 'Yes'),
    (87, 'Hero Cycles (Hero Group)', 1956, 'SEC13', 'PB', 'Private', 'No'),
    (88, 'Grasim Industries', 1947, 'SEC04', 'MP', 'Private', 'Yes'),
    (89, 'Dainik Bhaskar Group', 1958, 'SEC07', 'MP', 'Private', 'Yes'),
    (90, 'Assam Company India', 1839, 'SEC11', 'AS', 'Private', 'No'),
    (91, 'Assam Oil (Digboi Refinery)', 1901, 'SEC08', 'AS', 'PSU', 'No'),
    (92, 'Oil India Limited', 1959, 'SEC08', 'AS', 'PSU', 'Yes');

-- Questions and there Answers that we can get with SQL

-- Q1. Range of Founding Years & Overall Longevity
-- Let's begin by checking the span of founding years across our Indian legacy business dataset, total companies tracked, and average age as of 2026.
SELECT
    COUNT(*) AS total_companies,
    MIN(year_founded) AS oldest_year,
    MAX(year_founded) AS newest_year,
    ROUND(AVG(2026 - year_founded), 1) AS avg_age_years
FROM indian_businesses;

-- Q2. How Many Indian Companies Were Founded Before 1850?
-- Surviving over 175 years through colonial rule, independence, liberalization, and digital disruption is rare. Let's count how many companies predate 1850.
SELECT COUNT(*) AS pre_1850_count
FROM indian_businesses
WHERE year_founded < 1850;

-- Q3. Which Indian Companies Predate 1850?
-- Let's list those pre-1850 pioneers along with their sector, state, and age as of 2026 by joining all three tables.
SELECT
    b.business_name,
    b.year_founded,
    (2026 - b.year_founded) AS company_age_years,
    s.sector_name,
    st.state_name,
    st.zone
FROM indian_businesses AS b
INNER JOIN sectors AS s ON b.sector_code = s.sector_code
INNER JOIN states AS st ON b.state_code = st.state_code
WHERE b.year_founded < 1850
ORDER BY b.year_founded ASC;

-- Q4. Top 10 Most Resilient Sectors in India
-- Which sectors produce the highest number of multi-generational Indian enterprises? We join `indian_businesses` with `sectors` and calculate each sector's count, percentage share, and average founding year.
SELECT
    s.sector_name,
    s.industry_group,
    COUNT(*) AS company_count,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM indian_businesses), 1) AS pct_share,
    ROUND(AVG(b.year_founded), 0) AS avg_founded_year
FROM indian_businesses AS b
INNER JOIN sectors AS s ON b.sector_code = s.sector_code
GROUP BY s.sector_name, s.industry_group
ORDER BY company_count DESC, avg_founded_year ASC
LIMIT 10;

-- Q5. Oldest Surviving Company by Indian Zone
-- India's industrial evolution varied across regions (presidency ports like Bombay, Madras, and Calcutta industrialized earliest). Let's find the oldest founding year and total count per zone.
SELECT
    st.zone,
    MIN(b.year_founded) AS oldest_year,
    MAX(b.year_founded) AS newest_year,
    COUNT(*) AS total_companies,
    ROUND(AVG(2026 - b.year_founded), 1) AS avg_age_years
FROM indian_businesses AS b
INNER JOIN states AS st ON b.state_code = st.state_code
GROUP BY st.zone
ORDER BY oldest_year ASC;

-- Q6. Master Analytical View (3-Table Join Sample)
-- Combining `indian_businesses`, `sectors`, and `states` into a clean, denormalized analytical view (showing the 15 oldest entries) makes downstream Power BI / Excel reporting seamless.
SELECT
    b.business_id,
    b.business_name,
    b.year_founded,
    (2026 - b.year_founded) AS age_years,
    s.sector_name,
    st.state_name,
    st.zone,
    b.ownership_type,
    b.is_listed
FROM indian_businesses AS b
INNER JOIN sectors AS s ON b.sector_code = s.sector_code
INNER JOIN states AS st ON b.state_code = st.state_code
ORDER BY b.year_founded ASC
LIMIT 15;

-- Q7. Dominant Regional-Sector Hubs (GROUP BY + HAVING)
-- Using `HAVING COUNT(*) >= 3`, we filter out noise and spotlight where specific industries clustered historically across India's zones.
SELECT
    st.zone,
    s.sector_name,
    COUNT(*) AS company_count,
    MIN(b.year_founded) AS earliest_founded
FROM indian_businesses AS b
INNER JOIN sectors AS s ON b.sector_code = s.sector_code
INNER JOIN states AS st ON b.state_code = st.state_code
GROUP BY st.zone, s.sector_name
HAVING COUNT(*) >= 3
ORDER BY company_count DESC, earliest_founded ASC;

-- Q8. Historical Founding Eras Analysis (CASE WHEN)
-- Classifying companies into key Indian economic eras reveals how corporate formation accelerated during the late-19th-century Swadeshi movement and pre-Independence industrialization.
SELECT
    CASE
        WHEN year_founded < 1857 THEN '1. Pre-1857 (Early Trade Era)'
        WHEN year_founded BETWEEN 1857 AND 1900 THEN '2. 1857-1900 (Early Industrialization)'
        WHEN year_founded BETWEEN 1901 AND 1947 THEN '3. 1901-1947 (Swadeshi & Pre-Independence)'
        ELSE '4. Post-1947 (Independent India)'
    END AS historical_era,
    COUNT(*) AS company_count,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM indian_businesses), 1) AS pct_share,
    SUM(CASE WHEN is_listed = 'Yes' THEN 1 ELSE 0 END) AS listed_companies
FROM indian_businesses
GROUP BY historical_era
ORDER BY historical_era;

-- Q9. Oldest Company in Each Zone (Window Function: RANK)
-- Using a CTE and `RANK() OVER (PARTITION BY zone ORDER BY year_founded ASC)`, we pinpoint the exact #1 legacy pioneer in every Indian zone without collapsing row-level details.
WITH ranked_by_zone AS (
    SELECT
        st.zone,
        st.state_name,
        b.business_name,
        s.sector_name,
        b.year_founded,
        (2026 - b.year_founded) AS age_years,
        RANK() OVER (PARTITION BY st.zone ORDER BY b.year_founded ASC) AS zone_rank
    FROM indian_businesses AS b
    INNER JOIN states AS st ON b.state_code = st.state_code
    INNER JOIN sectors AS s ON b.sector_code = s.sector_code
)
SELECT
    zone,
    business_name,
    state_name,
    sector_name,
    year_founded,
    age_years
FROM ranked_by_zone
WHERE zone_rank = 1
ORDER BY year_founded ASC;

-- Q10. Ownership Structure & Stock Market Listing Longevity (CTE)
-- How do Private firms, PSUs, Conglomerates, and Cooperatives compare in average longevity and public market listing rate?
WITH ownership_stats AS (
    SELECT
        ownership_type,
        COUNT(*) AS total_companies,
        ROUND(AVG(2026 - year_founded), 1) AS avg_age_years,
        MIN(year_founded) AS oldest_year,
        SUM(CASE WHEN is_listed = 'Yes' THEN 1 ELSE 0 END) AS listed_count
    FROM indian_businesses
    GROUP BY ownership_type
)
SELECT
    ownership_type,
    total_companies,
    avg_age_years,
    oldest_year,
    listed_count,
    ROUND(100.0 * listed_count / total_companies, 1) AS listed_pct
FROM ownership_stats
ORDER BY total_companies DESC;