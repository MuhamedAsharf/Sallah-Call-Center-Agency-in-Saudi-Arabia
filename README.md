Salla Call Center Data Analysis Project

Project Overview

This project aims to analyze call center data for Salla, a leading e-commerce platform in Saudi Arabia. The primary goal is to derive actionable insights from customer interactions to improve service quality, optimize call center operations, and enhance customer satisfaction. By cleaning, transforming, and visualizing call center data, we can identify key trends, bottlenecks, and areas for improvement. This project also includes advanced analytical capabilities such as What-If Analysis and Month-over-Month (MoM) performance tracking.

Project Goals

Improve Service Quality: Understand common customer issues and resolution times.

Optimize Operations: Identify peak call times, agent performance, and resource allocation opportunities.

Enhance Customer Satisfaction: Pinpoint factors leading to customer dissatisfaction and areas where service can be refined.

Enable Data-Driven Decisions: Provide a comprehensive, interactive dashboard for stakeholders to monitor performance, analyze trends over time, and simulate potential outcomes with What-If scenarios.

Project Phases

The project is structured into the following key phases:

Phase 1: Data Acquisition and Understanding

Objective: To gather all relevant call center data and gain a preliminary understanding of its structure and content.

Activities:

Identify and access all available data sources (e.g., call logs, agent performance records, customer feedback, CRM data).

Understand the schema of each dataset, including column definitions, data types, and potential relationships between tables.

Perform an initial data profiling to identify the volume of data, presence of missing values, and data distribution.

Phase 2: Data Cleaning and Preprocessing

Objective: To ensure the data is accurate, consistent, and ready for analysis. This is a critical step to guarantee the reliability of subsequent insights.

Tools: Power query , SQL.

Activities:

Handle Missing Values: Impute or remove missing data points based on their significance and the overall data context (e.g., using mean, median, mode imputation, or dropping rows/columns).

Remove Duplicates: Identify and eliminate duplicate records that could skew analysis.

Standardize Data Formats: Ensure consistency in data types and formats (e.g., uniform date formats, consistent text casing for categories).

Correct Inconsistencies: Address typos, incorrect entries, or varying representations of the same entity (e.g., "Customer Service" vs. "Cust. Svc.").

Feature Engineering (if applicable): Create new features from existing ones if they can provide more meaningful insights (e.g., call duration categories, day of week from timestamp).

Phase 3: Data Transformation and Analysis using SQL

Objective: To transform the cleaned data into a format suitable for answering specific business questions and to extract initial insights using SQL queries.

Tools: MS SQL Server.

Activities:

Develop an Analytical Data Model: Design tables and relationships that optimize for query performance and analytical flexibility. This may involve denormalization or creating aggregated tables.

Answer Key Business Questions using SQL:

What is the average call duration?

Which are the peak hours/days for call volumes?

What are the most common reasons for customer calls?

What is the first call resolution (FCR) rate?

How many calls are escalated, and what are the common escalation reasons?

What is the average speed of answer (ASA)?

Identify top-performing and underperforming agents based on metrics like average handle time, resolution rate, and customer satisfaction scores (if available).

Calculate customer waiting times.

Calculate Month-over-Month (MoM) Changes: Develop SQL queries to compare key metrics (e.g., call volume, average handle time, resolution rate) from the current month to the previous month, identifying growth or decline trends.

Create Views/Stored Procedures: Develop reusable SQL components for complex queries or frequently accessed aggregations to simplify dashboard development.

Phase 4: Interactive Dashboard Development using Power BI

Objective: To create a dynamic and interactive dashboard that visually represents the insights derived from the data, allowing stakeholders to explore data, analyze trends, and simulate "what-if" scenarios for informed decisions.

Tools: Microsoft Power BI.

Activities:

Connect to Data Sources: Establish secure connections from Power BI to the cleaned and transformed data (e.g., SQL database, flat files).

Develop a Data Model in Power BI: Build relationships between tables, define measures (using DAX) for key performance indicators (KPIs) like Average Call Duration, Total Calls, Resolution Rate, Agent Productivity, etc.

Design Visualizations: Select appropriate charts, graphs, tables, and cards to represent different aspects of the call center performance. Examples include:

Line charts for call volume trends over time, including Month-over-Month comparisons.

Bar charts for call reasons or agent performance.

Gauges or KPIs for resolution rates and customer satisfaction scores.

Implement Month-over-Month (MoM) Visualizations: Display current month's performance alongside previous month's and highlight percentage changes.

Develop What-If Analysis Scenarios: Create interactive parameters and measures (using DAX) that allow users to simulate the impact of changes in variables (e.g., "What if we increase agent headcount by 10%?" or "What if average handle time decreases by 15 seconds?"). This could show projected changes in waiting times, resolution rates, or operational costs.

Create Interactive Elements: Implement slicers, filters, and drill-through capabilities to allow users to explore data at different granularities (e.g., filter by date range, agent, call reason, customer segment).

Dashboard Layout and User Experience (UX): Organize visualizations logically across multiple pages if necessary, ensuring clarity, readability, and ease of navigation for end-users.

Publish and Share: Publish the Power BI report to the Salla Power BI Service and configure sharing permissions for relevant stakeholders.

Set up Data Refresh:
