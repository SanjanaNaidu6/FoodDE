# 🚀 Quick Start Guide - Food Label Analyzer

## Running the Application

### Option 1: Using Launch Scripts (Easiest)

**macOS/Linux:**
```bash
./run.sh
```

**Windows:**
```cmd
run.bat
```

### Option 2: Using Maven Directly

```bash
mvn clean compile
mvn exec:java -Dexec.mainClass="com.foodanalyzer.app.Main"
```

### Option 3: Build and Run JAR

```bash
mvn clean package
java -jar target/food-analyzer-1.0-SNAPSHOT.jar
```

---

## 🎨 UI Features Overview

### 1️⃣ Landing Panel
- **Gradient logo** with app icon (🍎)
- **Two primary actions:**
  - Start Analysis (gradient button)
  - View History (outline button)
- **Three feature cards:**
  - AI-Powered analysis
  - Health Score calculation
  - Track History
- **Bottom links:** Settings & About

### 2️⃣ Analyze Panel
- **Three input methods:**
  - 📸 Upload Image - Select food label photo
  - ⌨️ Type Ingredients - Manual entry
  - 📋 Paste Text - Copy & paste
- **Live preview** for images
- **Character counter** for text input
- **Start Analysis** button (disabled until input provided)

### 3️⃣ Results Panel
- **Circular health score gauge** (0-100)
  - Color-coded: Green (safe), Yellow (moderate), Red (harmful)
  - Animated progress arc
- **Summary statistics cards:**
  - Total ingredients
  - Harmful count (red)
  - Moderate count (yellow)
  - Safe count (green)
- **Ingredient table with:**
  - Name, Category, Confidence, Source, Explanation
  - Color-coded categories
  - Progress bars for confidence
  - Sortable columns
- **Action buttons:**
  - Export (CSV/JSON)
  - Save to History
  - Analyze Another

### 4️⃣ History Panel
- **Sortable table** showing:
  - Date & Time
  - Product Name
  - Health Score
  - Verdict (color-coded)
  - Ingredient Count
  - Actions (View/Delete)
- **Search box** for filtering
- **Refresh & Delete** buttons
- **Double-click** to view details
- **Record count** display

### 5️⃣ Settings Panel
- **Database Configuration:**
  - Host, Port, Database name
  - Username, Password
  - Test Connection button
- **Gemini API Settings:**
  - API Key input
  - Model selector
  - Help link
- **Score Calculation Parameters:**
  - Harmful weight slider (0.0-3.0)
  - Moderate weight slider (0.0-2.0)
  - Safe threshold slider (50-100)
  - Moderate threshold slider (0-80)
- **Actions:**
  - Save Settings
  - Reset to Defaults

---

## 🎨 Design Highlights

### Color Palette
```
Primary:     #6366F1 (Indigo)
Accent:      #A855F7 (Purple)
Success:     #22C55E (Green)
Warning:     #FBBF24 (Amber)
Danger:      #EF4444 (Red)
Background:  #F8FAFC (Slate 50)
```

### Visual Effects
- ✨ Gradient buttons with hover effects
- 🎯 Rounded corners (12-16px radius)
- 🌈 Shadow effects on cards
- 📊 Animated circular gauge
- 🎨 Color-coded categories
- 🖱️ Smooth hover transitions

### Typography
- **System fonts:**
  - macOS: SF Pro Display
  - Windows: Segoe UI
  - Linux: Ubuntu
- **Font sizes:** 10px (caption) to 48px (display)
- **Weights:** Regular, Bold

---

## 📱 Navigation Flow

```
Landing Page
    ├─→ Analyze
    │   └─→ Results
    │       └─→ Back to Analyze or Landing
    ├─→ History
    │   └─→ View Details
    │       └─→ Back to History
    └─→ Settings
        └─→ Save/Reset
            └─→ Back to Landing
```

---

## 🎯 What Works (Phase 1 - UI Complete)

✅ All UI panels designed and implemented
✅ Navigation between screens
✅ Mock data display in all panels
✅ Custom components (gauge, tables)
✅ Premium styling and animations
✅ Responsive layouts
✅ Input validation (basic)
✅ File chooser integration
✅ Progress dialogs
✅ Confirmation dialogs

---

## 🔜 What's Next (Phase 2 & Beyond)

Phase 2: Backend
- MySQL database integration
- JDBC DAO layer
- Data persistence

Phase 3: AI Integration
- Gemini API client
- OCR integration
- Real ingredient analysis

Phase 4: Core Logic
- Health score calculation
- Ingredient parsing
- Export functionality

---

## 💡 Tips for Testing

1. **Try all input methods** in Analyze panel
2. **Upload any image** to see preview
3. **Type sample ingredients** to test character counter
4. **View mock results** with different scores
5. **Search history** to test filtering
6. **Adjust sliders** in settings to see values update
7. **Test all navigation** paths between panels

---

## 🐛 Current Limitations (Phase 1)

- No actual database connection (mock data only)
- No Gemini API integration (placeholder)
- No OCR processing (shows image only)
- No real ingredient analysis (demo data)
- Export creates file chooser but doesn't save
- Settings save shows message but doesn't persist

These will be implemented in future phases!

---

## 📞 Need Help?

- Check `README.md` for full documentation
- See `CONTEXT.md` for technical specifications
- All code is well-commented
- UI is intuitive with tooltips

---

**Enjoy your premium Food Label Analyzer! 🍎✨**

