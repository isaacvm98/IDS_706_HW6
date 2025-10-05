# University Rankings Database - SQL Analysis Project

This project demonstrates comprehensive SQL skills through exploratory data analysis (EDA) and CRUD operations on a university rankings dataset spanning 2012-2015.

## 📊 Dataset Overview

**Table Name:** `university_rankings`

**Columns:**
- `world_rank` - Global ranking position
- `institution` - University name
- `country` - Country location
- `national_rank` - Ranking within country
- `quality_of_education` - Education quality metric
- `alumni_employment` - Alumni employment metric
- `quality_of_faculty` - Faculty quality metric
- `publications` - Research publications count
- `influence` - Research influence metric
- `citations` - Citation count
- `broad_impact` - Broad impact metric
- `patents` - Patent count
- `score` - Overall score
- `year` - Year of ranking

**Dataset Size:** 2,200 records (2012-2015)

---

## 🔍 Exploratory Data Analysis (EDA)

### 1. Total Record Count
**Query:** Count all records in the database
```sql
SELECT COUNT(*) AS total_records FROM university_rankings;
```
**Result:** 2,200 total records

![Total Records](image.png)

---

### 2. Sample Data Preview
**Query:** View first 5 records to understand data structure
```sql
SELECT * FROM university_rankings LIMIT 5;
```
**Sample Records:** Top universities including Harvard, MIT, Stanford, Cambridge, and Caltech

![Sample Data](image-1.png)

---

### 3. Temporal Coverage
**Query:** Analyze the date range of the dataset
```sql
SELECT 
    MIN(year) AS earliest_year,
    MAX(year) AS latest_year,
    COUNT(DISTINCT year) AS total_years
FROM university_rankings;
```
**Result:** Dataset spans from 2012 to 2015 (4 years)

![Date Range](image-2.png)

---

### 4. Top Countries by University Count
**Query:** Identify countries with most ranked universities
```sql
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
```
**Key Findings:**
- **USA:** 573 universities (avg rank: 290.5, avg score: 51.8)
- **China:** 167 universities (avg rank: 687.6, avg score: 45.0)
- **Japan:** 159 universities (avg rank: 528.3, avg score: 47.2)
- **United Kingdom:** 144 universities (avg rank: 378.5, avg score: 49.5)
- **Germany:** 115 universities (avg rank: 380.7, avg score: 46.4)

![Country Distribution](image-3.png)

---

### 5. Global Top 10 Universities (2015)
**Query:** View the world's highest-ranked universities
```sql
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
```
**Top Universities:**
1. Harvard University (USA) - Score: 100
2. Stanford University (USA) - Score: 98.66
3. MIT (USA) - Score: 97.54
4. University of Cambridge (UK) - Score: 96.81
5. University of Oxford (UK) - Score: 96.46

![Top 10 Global](image-4.png)

---

### 6. Top 10 Mexican Universities (2015)
**Query:** Analyze Mexico's highest-performing institutions
```sql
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
```
**Top Mexican Universities:**
1. National Autonomous University of Mexico - World Rank: 334, Score: 45.58
2. National Polytechnic Institute - World Rank: 786, Score: 44.26

![Top 10 Mexico](image-5.png)

---

## ✏️ CRUD Operations

### 1. CREATE - Insert New University
**Task:** Add Duke Tech to the 2014 rankings

```sql
INSERT INTO university_rankings 
(institution, country, world_rank, score, year)
VALUES 
('Duke Tech', 'USA', 350, 60.5, 2014);
```

**Verification:**
```sql
SELECT * FROM university_rankings 
WHERE institution = 'Duke Tech' AND year = 2014;
```

![Insert Operation](image-6.png)

---

### 2. READ - Query Specific Data
**Task:** Count Japanese universities in global top 200 for 2013

```sql
SELECT COUNT(*) AS japanese_universities_top_200
FROM university_rankings
WHERE country = 'Japan' 
  AND world_rank <= 200 
  AND year = 2013;
```

**Result:** 5 Japanese universities in the top 200

![Read Operation](image-7.png)

---

### 3. UPDATE - Modify Existing Record
**Task:** Correct University of Oxford's 2014 score by adding 1.2 points

```sql
UPDATE university_rankings
SET score = score + 1.2
WHERE institution = 'University of Oxford' 
  AND year = 2014;
```

**Verification:**
```sql
SELECT institution, year, score
FROM university_rankings
WHERE institution = 'University of Oxford' 
  AND year = 2014;
```

![Update Operation](image-8.png)

---

### 4. DELETE - Remove Records
**Task:** Remove universities with scores below 45 from 2015 dataset

```sql
DELETE FROM university_rankings
WHERE year = 2015 
  AND score < 45;
```

**Verification:**
```sql
SELECT 
    MIN(score) AS min_score_2015,
    COUNT(*) AS remaining_universities_2015
FROM university_rankings
WHERE year = 2015;
```

**Result:** Minimum score in 2015 is now 45.58 (low-scoring records removed)

![Delete Operation](image-9.png)

---

## 📁 Project Files

- `EDA.sql` - Exploratory data analysis queries
- `CRUD_Operations.sql` - Create, Read, Update, Delete operations
- `README.md` - Project documentation

---

## 🎯 Key Skills Demonstrated

- ✅ SQL query writing and optimization
- ✅ Aggregate functions (COUNT, AVG, MIN, MAX)
- ✅ GROUP BY and ORDER BY clauses
- ✅ Filtering with WHERE conditions
- ✅ CRUD operations (INSERT, SELECT, UPDATE, DELETE)
- ✅ Data verification and validation
- ✅ Database analysis and reporting

---

## 📈 Insights

- The dataset contains comprehensive global university rankings across 4 years
- USA dominates with 573 ranked universities, more than 3x the second-place country
- Top-tier universities (top 10) maintain scores above 85
- Geographic diversity exists but is heavily weighted toward Western institutions
- Data quality maintained through systematic CRUD operations and verification