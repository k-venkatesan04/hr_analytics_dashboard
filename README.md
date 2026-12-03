# HR Analytics Dashboard: Employee Attrition

An end-to-end data analytics project that cleans HR data with Python, analyzes it with SQL in MySQL, and presents the findings in an interactive Power BI dashboard.

## Objective

Find out which groups of employees are most likely to leave the company, so that HR teams can focus on the right areas.

## Dataset

IBM HR Analytics Employee Attrition & Performance dataset (Kaggle): 1,470 employee records.

## Tools Used

- **Python (Pandas):** data cleaning and feature creation
- **MySQL:** data storage and SQL analysis
- **Power BI:** interactive dashboard
- **VS Code, MySQL Workbench:** development

## Project Workflow

1. **Clean the data (Python):** checked for missing values and duplicates (none found), removed columns with a single constant value, and created an `AgeGroup` column and an `AttritionFlag` column.
2. **Load into MySQL:** loaded the cleaned data into an `employees` table in the `hr_analytics` database.
3. **Analyze with SQL:** wrote queries for attrition by department, overtime, job role, and age group.
4. **Visualize in Power BI:** built a two-page dashboard with KPI cards, charts, and slicers.

## Key Insights

| Finding | Result |
|---|---|
| Overall attrition | **16.1%** (237 of 1,470 employees left) |
| Overtime | Employees working overtime: **30.5%** attrition vs **10.4%** without overtime (about 3 times higher) |
| Age group | Ages 18-25: **35.8%** attrition vs **9.2%** for ages 36-45 |
| Department | Sales **20.6%**, Human Resources **19.0%**, Research & Development **13.8%** |
| Job role | Sales Representative has the highest attrition (**39.8%**) with one of the lowest average incomes (2,626). Research Director has the lowest (**2.5%**) with an average income of 16,034 |

Note: Human Resources has only 63 employees, so its percentage should be read with care. These are patterns in the data and do not prove cause and effect.

## Possible Actions for HR (based on the findings)

- Review overtime workloads, since overtime shows the largest gap in attrition.
- Focus retention efforts on younger employees (18-25) and Sales Representatives.
- Look at pay and career growth for the roles with high attrition and low income.

## Dashboard

**Page 1: Overview.** KPI cards (total employees, attrition rate, average monthly income, average years at company), attrition by department, attrition by age group, gender split, and a department slicer.

**Page 2: Deep Dive.** Attrition by overtime, job satisfaction, and job role, with department and job role slicers.

Screenshots are in the `screenshots` folder:

![Overview](screenshots/overview.png)
![Deep Dive](screenshots/deep_dive.png)

## Repository Contents

| File | Description |
|---|---|
| `clean_data.py` | Cleans the raw CSV and creates `hr_cleaned.csv` |
| `load_to_mysql.py` | Loads the cleaned data into MySQL |
| `queries.sql` | SQL queries used for the analysis |
| `HR_Analytics_Dashboard.pbix` | Power BI dashboard file |
| `hr_cleaned.csv` | Cleaned dataset |
| `screenshots/` | Dashboard screenshots |

## How to Run

1. Download the dataset from Kaggle and place the CSV in the project folder.
2. Install the requirements: `pip install pandas sqlalchemy pymysql`
3. Run `python clean_data.py`
4. Create the database in MySQL: `CREATE DATABASE hr_analytics;`
5. Edit `load_to_mysql.py` and enter your own MySQL password, then run `python load_to_mysql.py`
6. Run the queries in `queries.sql` using MySQL Workbench.
7. Open `HR_Analytics_Dashboard.pbix` in Power BI Desktop.

## Author

**Venkatesan K**, MCA student, Annamalai University
[LinkedIn](https://in.linkedin.com/in/k-venkatesan) | [GitHub](https://github.com/k-venkatesan04)
