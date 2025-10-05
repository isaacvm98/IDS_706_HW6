-- ============================================
-- BASIC ANALYSIS - University Rankings Dataset
-- ============================================

-- 1. Total record count
-- ============================================
SELECT COUNT(*) AS total_records 
FROM university_rankings;
-- Result: 2,200 records


-- 2. View sample records
-- ============================================
SELECT * 
FROM university_rankings 
LIMIT 5;


-- 3. Check date range
-- ============================================
SELECT 
    MIN(year) AS earliest_year,
    MAX(year) AS latest_year,
    COUNT(DISTINCT year) AS total_years
FROM university_rankings;
-- Result: 2012-2015, spanning 4 years


-- 4. Distribution by country (Top 5)
-- ============================================
SELECT 
    country,
    COUNT(*) AS university_count,
    AVG(world_rank) AS avg_world_rank,
    AVG(score) AS avg_score,
    MIN(world_rank) AS best_rank
FROM university_rankings
GROUP BY country
ORDER BY university_count DESC
LIMIT 5;
-- Top countries: USA (573), China (167), Japan (159), United Kingdom (144), Germany (115)


-- 5. Top 10 universities in 2015
-- ============================================
SELECT 
    institution,
    country,
    world_rank,
    national_rank,
    score,
    year
FROM university_rankings
WHERE year = 2015
ORDER BY world_rank ASC
LIMIT 10;


-- 6. Top 10 universities from Mexico in 2015
-- ============================================
SELECT 
    institution,
    country,
    world_rank,
    national_rank,
    score,
    year
FROM university_rankings
WHERE year = 2015 AND country = 'Mexico'
ORDER BY world_rank ASC
LIMIT 10;