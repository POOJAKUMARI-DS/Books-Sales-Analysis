# 📚 Online Book Store – Data Analytics Project

## 📖 Overview
This project simulates an **Online Book Store database** using **MySQL** and integrates **Python (Pandas, Matplotlib, Seaborn)** for exploratory data analysis (EDA).  
The goal is to analyze book sales, customer behavior, and revenue trends to generate **actionable business insights**.

---

## 🛠️ Tech Stack
- **Database:** MySQL  
- **Programming:** Python (Pandas, NumPy)  
- **Visualization:** Matplotlib, Seaborn  

---

## 🗂️ Database Schema
Three core tables were created:
- **Books** → Book details (Title, Author, Genre, Year, Price, Stock)  
- **Customers** → Customer information (Name, Email, City, Country)  
- **Orders** → Order transactions (Customer_ID, Book_ID, Date, Quantity, Total_Amount)  

---

## 🔍 Key SQL Queries
- Retrieve all books in the **Fiction** genre  
- Find books published after **1950**  
- List customers from **Canada**  
- Show orders placed in **November 2023**  
- Calculate **total stock** and **total revenue**  
- Identify the **most expensive book** and **lowest stock book**  
- Advanced joins:  
  - Total books sold per genre  
  - Customers with ≥2 orders  
  - Most frequently ordered book  
  - Stock remaining after fulfilling all orders  

---

## 📊 Python EDA Highlights
- **Genre & Author Analysis:**  
  - Fiction generates **premium revenue despite lower sales volume**  
  - Non‑Fiction achieves **higher ratings and engagement**  
- **Pricing vs Ratings:**  
  - Fiction revenue negatively correlated with ratings  
  - Non‑Fiction positively correlated with ratings  
- **Trends Over Time:**  
  - Newer Non‑Fiction titles outperform older ones  
  - Fiction classics continue to dominate revenue  

---

## 🚀 Business Impact
- **Targeted marketing** for Fiction to maximize premium demand  
- **Pricing strategies** adjusted by genre to balance ratings & revenue  
- **Author acquisition insights** based on revenue contribution  
- **Catalog planning** leveraging classics while promoting new releases  

## 🏆 Skills Demonstrated
- SQL database design & advanced queries  
- Python data wrangling & visualization  
- Business‑focused analytics & storytelling  
