#!/bin/bash

# Database Check Script for Food Label Analyzer

echo "🗄️  Food Label Analyzer - Database Status"
echo "=========================================="
echo ""

# Database credentials
DB_USER="root"
DB_PASS="gundu"
DB_NAME="food_analyzer"

# Check if MySQL is running
if ! command -v mysql &> /dev/null; then
    echo "❌ MySQL not found in PATH"
    exit 1
fi

echo "✓ MySQL is installed"
echo ""

# Test connection
if ! mysql -u"$DB_USER" -p"$DB_PASS" -e "USE $DB_NAME;" 2>/dev/null; then
    echo "❌ Cannot connect to database '$DB_NAME'"
    echo "   Run: ./database/setup.sh"
    exit 1
fi

echo "✓ Database connection successful"
echo ""

# Show statistics
echo "📊 Database Statistics:"
echo "======================"

mysql -u"$DB_USER" -p"$DB_PASS" -D"$DB_NAME" -e "
SELECT 
    'Ingredients' as Type,
    COUNT(*) as Count,
    'Harmful: ' || SUM(CASE WHEN risk_level='harmful' THEN 1 ELSE 0 END) ||
    ', Moderate: ' || SUM(CASE WHEN risk_level='moderate' THEN 1 ELSE 0 END) ||
    ', Safe: ' || SUM(CASE WHEN risk_level='safe' THEN 1 ELSE 0 END) as Breakdown
FROM ingredients WHERE is_active = TRUE
UNION ALL
SELECT 
    'Analyses' as Type,
    COUNT(*) as Count,
    CONCAT('Latest: ', DATE_FORMAT(MAX(timestamp), '%Y-%m-%d %H:%i')) as Breakdown
FROM analyses;
" 2>/dev/null

echo ""
echo "📋 Recent Analyses:"
echo "==================="

mysql -u"$DB_USER" -p"$DB_PASS" -D"$DB_NAME" -e "
SELECT 
    DATE_FORMAT(timestamp, '%Y-%m-%d %H:%i') as Time,
    COALESCE(product_name, 'Unknown') as Product,
    CONCAT(health_score, '/100') as Score,
    verdict as Verdict,
    total_count as Ingredients
FROM analyses 
ORDER BY timestamp DESC 
LIMIT 5;
" 2>/dev/null

echo ""
echo "🍎 Sample Ingredients:"
echo "======================"

mysql -u"$DB_USER" -p"$DB_PASS" -D"$DB_NAME" -e "
SELECT 
    CASE risk_level 
        WHEN 'harmful' THEN '🛑'
        WHEN 'moderate' THEN '⚠️'
        WHEN 'safe' THEN '✅'
        ELSE '❓'
    END as Icon,
    canonical_name as Ingredient,
    category as Type
FROM ingredients 
WHERE is_active = TRUE 
ORDER BY FIELD(risk_level, 'harmful', 'moderate', 'safe'), canonical_name
LIMIT 15;
" 2>/dev/null

echo ""
echo "=========================================="
echo "✅ Database is healthy and operational!"
echo ""
echo "To explore more:"
echo "  mysql -u root -pgundu -D food_analyzer"
echo ""

