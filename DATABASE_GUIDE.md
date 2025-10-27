# 🗄️ Database Check Guide

## ✅ Your Database Status

```
Database:    food_analyzer ✓
Username:    root
Password:    gundu
Tables:      5 (3 tables + 2 views)
Ingredients: 40 loaded
Analyses:    11 saved (you've been using it!)
Status:      🟢 Healthy & Operational
```

---

## 🚀 Quick Check Methods

### **Method 1: Run the Check Script** (Easiest!)

```bash
./check_database.sh
```

**Shows:**
- ✅ Connection status
- 📊 Ingredient summary (12 harmful, 13 moderate, 15 safe)
- 📝 Recent analyses
- ⚙️ Configuration settings
- 🍎 Sample ingredients

---

### **Method 2: Quick Commands**

#### Check Tables
```bash
mysql -u root -pgundu -D food_analyzer -e "SHOW TABLES;"
```

**Output:**
```
analyses          ← Your saved analyses
ingredients       ← 40 ingredients
app_config        ← Settings
ingredient_stats  ← Statistics view
recent_analyses   ← Recent view
```

#### Count Everything
```bash
mysql -u root -pgundu -D food_analyzer -e "
SELECT 'Ingredients' as Type, COUNT(*) as Count FROM ingredients WHERE is_active = TRUE
UNION ALL
SELECT 'Analyses' as Type, COUNT(*) as Count FROM analyses;
"
```

#### View Ingredients by Risk
```bash
mysql -u root -pgundu -D food_analyzer -e "
SELECT risk_level, COUNT(*) as count 
FROM ingredients 
WHERE is_active = TRUE 
GROUP BY risk_level;
"
```

**Your current breakdown:**
```
harmful:  12 ingredients
moderate: 13 ingredients
safe:     15 ingredients
Total:    40 ingredients
```

---

### **Method 3: Interactive MySQL Session**

```bash
# Login to MySQL
mysql -u root -pgundu -D food_analyzer
```

Then run queries:

#### See All Ingredients
```sql
SELECT canonical_name, risk_level, category 
FROM ingredients 
WHERE is_active = TRUE 
ORDER BY risk_level, canonical_name;
```

#### See Your Recent Analyses
```sql
SELECT 
    timestamp,
    product_name,
    health_score,
    verdict,
    total_count as ingredients
FROM analyses 
ORDER BY timestamp DESC 
LIMIT 10;
```

**Your recent analyses:**
```
Time                Product               Score   Verdict
2025-10-08 20:30   emulsifier 612        100     safe
2025-10-08 20:30   apple cider vinegar   100     safe
2025-10-08 20:27   Organic Apple Juice   85      safe
...11 total analyses!
```

#### View Specific Ingredient Details
```sql
SELECT 
    canonical_name,
    risk_level,
    category,
    health_effects,
    common_uses
FROM ingredients 
WHERE canonical_name LIKE '%sugar%';
```

#### See Analysis Details
```sql
SELECT 
    id,
    product_name,
    DATE_FORMAT(timestamp, '%Y-%m-%d %H:%i') as analyzed_at,
    health_score,
    verdict,
    harmful_count,
    moderate_count,
    safe_count,
    total_count
FROM analyses 
ORDER BY timestamp DESC 
LIMIT 5;
```

#### Exit MySQL
```sql
exit;
```

---

## 📊 What's in Your Database

### Table: `analyses` (11 records)

**Your saved analyses:**
- 11 food products analyzed
- All with health scores
- All with verdicts
- Complete ingredient breakdowns

**View details:**
```bash
mysql -u root -pgundu -D food_analyzer -e "
SELECT * FROM analyses ORDER BY timestamp DESC LIMIT 1\G
"
```

### Table: `ingredients` (40 records)

**Pre-loaded ingredients:**
- 🛑 12 Harmful (MSG, Artificial Colors, Nitrites, etc.)
- ⚠️ 13 Moderate (Sugar, Salt, Carrageenan, etc.)
- ✅ 15 Safe (Water, Vitamins, Citric Acid, etc.)

**Search ingredients:**
```bash
mysql -u root -pgundu -D food_analyzer -e "
SELECT canonical_name, risk_level 
FROM ingredients 
WHERE canonical_name LIKE '%MSG%';
"
```

### Table: `app_config` (11 settings)

**Your configuration:**
- harmful_weight: 1.5
- moderate_weight: 0.75
- safe_threshold: 80
- moderate_threshold: 50

**View all config:**
```bash
mysql -u root -pgundu -D food_analyzer -e "
SELECT config_key, config_value FROM app_config;
"
```

---

## 🔍 Common Queries

### 1. Find Harmful Ingredients
```bash
mysql -u root -pgundu -D food_analyzer -e "
SELECT canonical_name, category, health_effects 
FROM ingredients 
WHERE risk_level = 'harmful';
"
```

### 2. See Products You Analyzed
```bash
mysql -u root -pgundu -D food_analyzer -e "
SELECT DISTINCT product_name, COUNT(*) as times_analyzed 
FROM analyses 
GROUP BY product_name 
ORDER BY times_analyzed DESC;
"
```

### 3. Find Safe Alternatives
```bash
mysql -u root -pgundu -D food_analyzer -e "
SELECT canonical_name, common_uses 
FROM ingredients 
WHERE risk_level = 'safe' 
  AND category = 'Sweetener';
"
```

### 4. Your Health Score Distribution
```bash
mysql -u root -pgundu -D food_analyzer -e "
SELECT 
    CASE 
        WHEN health_score >= 80 THEN 'Safe (80-100)'
        WHEN health_score >= 50 THEN 'Moderate (50-79)'
        ELSE 'Harmful (0-49)'
    END as Category,
    COUNT(*) as Count
FROM analyses
GROUP BY 
    CASE 
        WHEN health_score >= 80 THEN 'Safe (80-100)'
        WHEN health_score >= 50 THEN 'Moderate (50-79)'
        ELSE 'Harmful (0-49)'
    END;
"
```

---

## 🛠️ Useful Database Commands

### Backup Your Database
```bash
# Export everything
mysqldump -u root -pgundu food_analyzer > food_analyzer_backup.sql

# Export just analyses
mysqldump -u root -pgundu food_analyzer analyses > my_analyses_backup.sql
```

### Restore Database
```bash
mysql -u root -pgundu food_analyzer < food_analyzer_backup.sql
```

### Clear Old Analyses (Keep Last 100)
```bash
mysql -u root -pgundu -D food_analyzer -e "
DELETE FROM analyses 
WHERE id NOT IN (
    SELECT id FROM (
        SELECT id FROM analyses ORDER BY timestamp DESC LIMIT 100
    ) as temp
);
"
```

### Add Custom Ingredient
```bash
mysql -u root -pgundu -D food_analyzer -e "
INSERT INTO ingredients 
(canonical_name, synonyms, risk_level, category, notes, health_effects) 
VALUES 
('Stevia', '[\"stevia\",\"stevia extract\"]', 'safe', 'Sweetener', 
 'Natural zero-calorie sweetener', 'Safe alternative to sugar');
"
```

---

## 📱 Check from the Application

### Method 1: Settings Panel
1. Open app
2. Click **⚙️ Settings**
3. Click **"Test Connection"**
4. See connection details and pool stats

### Method 2: History Panel
1. Click **"View History"**
2. See all your 11 saved analyses
3. Search, sort, view details

---

## 📊 Your Current Statistics

Based on your database:

```
✅ Total Ingredients:  40
   🛑 Harmful:         12
   ⚠️ Moderate:       13
   ✅ Safe:           15

✅ Total Analyses:     11
   Products analyzed:  
   - Organic Apple Juice (multiple times)
   - apple cider vinegar
   - emulsifier 612
   - And more...

✅ Configuration:      11 settings
   All defaults loaded
```

---

## 🎯 Quick Reference Card

```bash
# === QUICK COMMANDS ===

# Full database check
./check_database.sh

# Login to MySQL
mysql -u root -pgundu -D food_analyzer

# Count ingredients
mysql -u root -pgundu -D food_analyzer -e "
SELECT COUNT(*) FROM ingredients WHERE is_active = TRUE;"

# View your analyses
mysql -u root -pgundu -D food_analyzer -e "
SELECT product_name, health_score, verdict FROM analyses 
ORDER BY timestamp DESC LIMIT 5;"

# Search ingredients
mysql -u root -pgundu -D food_analyzer -e "
SELECT canonical_name, risk_level FROM ingredients 
WHERE canonical_name LIKE '%sugar%';"

# Export data
mysqldump -u root -pgundu food_analyzer > backup.sql
```

---

## 🔐 Database Credentials

```
Host:       localhost
Port:       3306
Database:   food_analyzer
Username:   root
Password:   gundu

Connection String:
jdbc:mysql://localhost:3306/food_analyzer?useSSL=false&serverTimezone=UTC
```

---

## 🎓 Learn More

### Explore Ingredients
```sql
-- Find all preservatives
SELECT * FROM ingredients WHERE category = 'Preservative';

-- Find all sweeteners
SELECT * FROM ingredients WHERE category = 'Sweetener';

-- Search by synonym
SELECT * FROM ingredients 
WHERE synonyms LIKE '%msg%' OR canonical_name LIKE '%msg%';
```

### Analyze Your History
```sql
-- Average health score
SELECT AVG(health_score) as avg_score FROM analyses;

-- Most common verdict
SELECT verdict, COUNT(*) as count 
FROM analyses 
GROUP BY verdict;

-- Products with lowest scores
SELECT product_name, health_score 
FROM analyses 
ORDER BY health_score ASC 
LIMIT 5;
```

---

## 📝 Sample Queries for Your Data

Based on your 11 analyses, try:

```bash
# See your analysis timeline
mysql -u root -pgundu -D food_analyzer -e "
SELECT 
    DATE(timestamp) as date,
    COUNT(*) as analyses_count,
    ROUND(AVG(health_score), 1) as avg_score
FROM analyses
GROUP BY DATE(timestamp)
ORDER BY date DESC;
"

# Find your healthiest products
mysql -u root -pgundu -D food_analyzer -e "
SELECT 
    product_name,
    health_score,
    total_count as ingredients
FROM analyses
WHERE health_score >= 80
ORDER BY health_score DESC;
"

# Find products that need alternatives
mysql -u root -pgundu -D food_analyzer -e "
SELECT 
    product_name,
    health_score,
    harmful_count,
    moderate_count
FROM analyses
WHERE health_score < 50
ORDER BY health_score ASC;
"
```

---

## ✅ Summary

**Your database is perfect! ✨**

You have:
- ✅ **40 ingredients** ready to analyze
- ✅ **11 analyses** already saved (you've been testing!)
- ✅ **All tables** properly created
- ✅ **Configuration** set up correctly
- ✅ **Connection** working smoothly

**Everything is ready to use!** 🎉

---

## 🚀 Quick Actions

```bash
# Check database status
./check_database.sh

# View all your analyses
mysql -u root -pgundu -D food_analyzer -e "
SELECT * FROM analyses ORDER BY timestamp DESC;"

# See full ingredient list
mysql -u root -pgundu -D food_analyzer -e "
SELECT * FROM ingredients WHERE is_active = TRUE;"

# Interactive exploration
mysql -u root -pgundu -D food_analyzer
```

**Database is healthy! Use the app and all data saves automatically!** 🎊

