<p align="center">
  <img src="logo.png" alt="Netflix Logo" width="200"/>
</p>

# 🎬 Netflix Movies & TV Shows Data Analysis (SQL)

## 📌 Overview
This project is an **Advanced SQL Analysis** of the **Netflix Movies & TV Shows dataset**.  
The goal was to answer **15 real-world business questions** using **PostgreSQL** and extract actionable insights.  

---

## 🎯 Objectives
- 📊 Analyze the distribution of content (Movies vs TV Shows)  
- ⭐ Find the most common ratings  
- 📅 Explore content by year, country, and duration  
- 🎭 Identify top actors, directors, and genres  
- 🇮🇳 Discover trends in Indian content releases  
- 📝 Categorize content based on keywords like *"kill"* and *"violence"*  

---

## 🗂 Dataset
- Source: [Kaggle - Netflix Movies and TV Shows Dataset](https://www.kaggle.com/shivamb/netflix-shows)  
- Data loaded into **PostgreSQL**

---

## 🛠 Schema
```sql
CREATE TABLE netflix (
    show_id      VARCHAR(5),
    type         VARCHAR(10),
    title        VARCHAR(250),
    director     VARCHAR(550),
    casts        VARCHAR(1050),
    country      VARCHAR(550),
    date_added   VARCHAR(55),
    release_year INT,
    rating       VARCHAR(15),
    duration     VARCHAR(15),
    listed_in    VARCHAR(250),
    description  VARCHAR(550)
);
