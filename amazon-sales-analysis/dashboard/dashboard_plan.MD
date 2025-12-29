{\rtf1\ansi\ansicpg1252\cocoartf2867
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fswiss\fcharset0 Helvetica;}
{\colortbl;\red255\green255\blue255;}
{\*\expandedcolortbl;;}
\margl1440\margr1440\vieww11520\viewh8400\viewkind0
\pard\tx720\tx1440\tx2160\tx2880\tx3600\tx4320\tx5040\tx5760\tx6480\tx7200\tx7920\tx8640\pardirnatural\partightenfactor0

\f0\fs24 \cf0 # Power BI Dashboard Plan \'97 Amazon Review Analysis\
\
## Goal\
Provide a one-page view of category performance, discount strategy impact, and product engagement.\
\
## Data Source\
MySQL table: `amazon_clean`\
\
## Page 1: Executive Summary\
\
### KPI Cards\
- Total Reviews\
- Total Products\
- Average Rating\
- % Reviews by Discount Level (Low / Medium / High)\
\
### Visual 1 \'97 Category Performance\
- Bar chart: Avg Rating by Category (filter: total_votes >= 500)\
- Table: Category | Avg Rating | Total Votes | Review Rows\
\
### Visual 2 \'97 Discount vs Rating\
- Column chart: Discount Level vs Avg Rating\
- Tooltip: count of rows per discount level\
\
### Visual 3 \'97 Top Products\
- Bar chart: Top 10 Products by Review Count\
- Show Avg Rating as label/tooltip\
\
### Visual 4 \'97 Engagement vs Satisfaction\
- Scatter: Total Reviews (x) vs Avg Rating (y) by product\
- Identify:\
  - High engagement + high rating (winners)\
  - High engagement + low rating (risk)\
\
### Filters (Slicers)\
- Category\
- Discount Level\
- Rating range\
}