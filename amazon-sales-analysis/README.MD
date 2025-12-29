{\rtf1\ansi\ansicpg1252\cocoartf2867
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fswiss\fcharset0 Helvetica;}
{\colortbl;\red255\green255\blue255;}
{\*\expandedcolortbl;;}
\margl1440\margr1440\vieww11520\viewh8400\viewkind0
\pard\tx720\tx1440\tx2160\tx2880\tx3600\tx4320\tx5040\tx5760\tx6480\tx7200\tx7920\tx8640\pardirnatural\partightenfactor0

\f0\fs24 \cf0 # Amazon Product & Review Performance Analysis (MySQL)\
\
## Overview\
Analyzed Amazon product reviews to understand how product category and discount strategy relate to customer satisfaction and engagement.\
\
## Dataset\
- Source: Kaggle (Amazon Product Ratings & Reviews)\
- Total rows: 2,930 (1 row = 1 review)\
- Main table: `amazon_clean`\
\
## Tools\
- MySQL (storage + analysis)\
- DBeaver (CSV import)\
- MySQL Workbench / DBeaver (SQL queries)\
\
## Data Preparation\
Imported the CSV into `amazon_raw`, then cleaned and standardized numeric fields (prices, discounts, ratings, vote counts) into `amazon_clean`.\
\
## Key Business Questions\
1. Which categories have the highest ratings with meaningful vote volume?\
2. Do deep discounts lead to higher customer ratings?\
3. Which products receive the most review attention?\
\
## Key Insights\
- **Screen Protectors** category showed high ratings and high engagement (votes).\
- **Electric Coffee Grinders** category showed the lowest ratings among categories with sufficient vote volume.\
- **Low-discount** products had the highest average ratings, while **high-discount** products had the lowest average ratings.\
\
## Recommendations\
- Promote/bundle high-trust accessory items (e.g., screen protectors).\
- Investigate quality and expectation gaps in complex appliances (e.g., electric grinders).\
- Avoid relying only on deep discounting to improve customer satisfaction.\
\
## Repository Structure\
- `sql/` \uc0\u8594  cleaning + analysis queries\
- `dashboard/` \uc0\u8594  dashboard plan\
}