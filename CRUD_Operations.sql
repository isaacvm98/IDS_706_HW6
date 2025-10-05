-- ============================================
-- CRUD OPERATIONS - University Rankings
-- ============================================

-- 1. INSERT - Add Duke Tech University (2014)
-- ============================================
INSERT INTO university_rankings 
(institution, country, world_rank, score, year)
VALUES 
('Duke Tech', 'USA', 350, 60.5, 2014);

-- Verify the insert
SELECT * 
FROM university_rankings 
WHERE institution = 'Duke Tech' AND year = 2014;


-- 2. READ - Count Japanese Universities in Top 200 (2013)
-- ============================================
SELECT COUNT(*) AS japanese_universities_top_200
FROM university_rankings
WHERE country = 'Japan' 
  AND world_rank <= 200 
  AND year = 2013;


-- 3. UPDATE - Fix University of Oxford Score (2014)
-- ============================================
UPDATE university_rankings
SET score = score + 1.2
WHERE institution = 'University of Oxford' 
  AND year = 2014;

-- Verify the update
SELECT institution, year, score
FROM university_rankings
WHERE institution = 'University of Oxford' 
  AND year = 2014;


-- 4. DELETE - Remove Low-Scoring Universities from 2015
-- ============================================
DELETE FROM university_rankings
WHERE year = 2015 
  AND score < 45;

-- Verify the deletion
SELECT 
    MIN(score) AS min_score_2015,
    COUNT(*) AS remaining_universities_2015
FROM university_rankings
WHERE year = 2015;