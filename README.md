# Employee Attrition Analysis (Project 10)

## 1. About the Project
Whenever employees leave, companies lose productive people and spend more on hiring and training. For this project I looked at HR employee data to find out which departments, tenure groups and salary ranges have the most people leaving. I hope this helps HR decide where to focus on retention.

**Main numbers**
- Total employees: 1,470
- Employees who left: 237
- Overall attrition rate: 16.12%

---

## 2. Dataset and Tools
- **Dataset:** IBM HR Analytics Employee Attrition & Performance (`WA_Fn-UseC_-HR-Employee-Attrition.csv`)
- **Python (pandas, matplotlib):** I used these in VS Code (`projectNo10.ipynb`) to clean the data, check for missing values, make the tenure and salary bands, work out attrition rates and draw the charts.
- **SQL (MySQL Workbench):** I loaded the cleaned CSV into MySQL (`hr_attrition.sql`), checked the total and group-wise attrition counts, and looked at sample rows using `LIMIT` and `OFFSET`.

---

## 3. Cleaning and Checking
1. **Missing values and duplicates:** I checked every column for nulls and confirmed that all 1,470 `EmployeeNumber` values are unique.
2. **New columns:** I made two grouped columns:
   - Tenure Band: 0-2 Years, 3-5 Years, 6-10 Years, 10+ Years
   - Salary Band: Low (up to 3k), Mid (3k-7k), Upper-Mid (7k-12k), High (above 12k)
3. **Matching Python and SQL:** The row count (1,470) and the attrition count (237) were the same in both Python and MySQL. I also looked at some sample rows with `LIMIT 10 OFFSET 20` to double-check.

---

## 4. What I Found
- **Salary:** The Low salary band had the most people leaving, 113 out of the 237. The High band had only 11.
- **Tenure:** People in their first 0-2 years leave more often than people who have been at the company longer.
- **Departments:** Sales has the highest attrition rate. Research & Development has the most people leaving in total, mainly because it is the biggest department.

---

## 5. Files in this Repository
- `projectNo10.ipynb`: Python notebook with the cleaning, analysis and charts
- `hr_attrition.sql`: SQL queries for the counts, group-wise attrition and sample rows
- `cleaned_hr_attrition.csv`: cleaned data exported from Python and imported into SQL
- `WA_Fn-UseC_-HR-Employee-Attrition.csv`: original dataset
- `sql_output.png`: screenshot of the MySQL Workbench results
