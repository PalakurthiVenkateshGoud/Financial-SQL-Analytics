# 📊 Task 4 – SQL for Data Analysis

## 📌 Objective
The objective of this project is to analyze a financial dataset using SQL by applying filtering, aggregation, joins, views, subqueries, and indexing techniques to extract meaningful business insights.

---

## 🛠️ Tools Used

- MySQL Workbench 8.x
- MySQL Database

---

## 📂 Dataset

- **Database:** `finincial_db`
- **Table:** `financial_data`

> **Note:** The imported dataset stores several monetary and categorical fields as `TEXT`. Therefore, functions such as `REPLACE()` and `CAST()` were used to convert values into numeric format before performing calculations.

---

## 📚 SQL Concepts Covered

- SELECT
- WHERE
- GROUP BY
- ORDER BY
- HAVING
- Aggregate Functions (`SUM`, `AVG`)
- CASE Statement
- Views
- Subqueries
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- Index Creation

---

# 📸 Query Outputs

## 1. Aggregate Query (SUM, GROUP BY, ORDER BY)

![Aggregate Query](images/01_Aggregate_Query.png)

---

## 2. WHERE Clause

![WHERE Clause](images/02_WHERE_Clause.png)

---

## 3. HAVING Clause

![HAVING Clause](images/03_HAVING_Clause.png)

---

## 4. CASE Statement

![CASE Statement](images/04_CASE_Statement.png)

---

## 5. View Creation & Output

![View Output](images/05_View_Output.png)

---

## 6. Subquery

![Subquery](images/06_Subquery.png)

---

## 7. INNER JOIN

![Inner Join](images/07_Inner_Join.png)

---

## 8. Indexes

![Indexes](images/08_Indexes.png)

---

# 📈 Key Insights

- United States of America recorded the highest total sales.
- Aggregate functions were used to summarize business metrics.
- WHERE and HAVING clauses filtered data before and after aggregation.
- CASE statements categorized products based on average profit.
- SQL Views simplified repeated analytical queries.
- Subqueries identified records with above-average profit.
- INNER JOIN combined financial information with regional data.
- Indexes were created to improve query performance on frequently searched columns.

---

# 📁 Project Structure

```
TASK4_SQL_DATA_ANALYSIS/
│
├── data/
│   └── financial_data.csv
│
├── images/
│   ├── 01_Aggregate_Query.png
│   ├── 02_WHERE_Clause.png
│   ├── 03_HAVING_Clause.png
│   ├── 04_CASE_Statement.png
│   ├── 05_View_Output.png
│   ├── 06_Subquery.png
│   ├── 07_Inner_Join.png
│   └── 08_Indexes.png
│
├── sql/
│   └── Task4.sql
│
├── README.md
└── .gitignore
```

---

# ▶️ How to Run

1. Open MySQL Workbench.
2. Create or select the `finincial_db` database.
3. Import the dataset into the `financial_data` table.
4. Execute the SQL queries from `sql/Task4.sql`.
5. Verify the outputs shown in the screenshots.

---

# 🎯 Outcome

Successfully performed SQL-based data analysis using MySQL by applying filtering, aggregation, grouping, sorting, joins, subqueries, views, and indexing techniques to extract valuable insights from a structured financial dataset.

---

## 👨‍💻 Author

**Palakurthi Venkatesh Goud**

GitHub: https://github.com/PalakurthiVenkateshGoud