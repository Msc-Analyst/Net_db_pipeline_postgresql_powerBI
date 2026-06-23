# Netflix Movies Analytics: End to End Data Pipeline 
An end to end data engineering and analytics pipeline built to extract, transform, clean and  visual movie data trends. This project connects a python-driven pipeline with a local postgresql database and creates an ineractive dashboard using power BI desktop.
___
# Tech stack & architecture 
* language: python (pandas, sqlalchemy, psycopg2)
* database: PostgreSQL (with pgadmin 4)
* visualization: Power BI desktop

# project workflow

1. Data Ingestion & processing (python)
     * wrote  python scripts using 'pandas' to read raw movie data, clean missing values, and check for duplicates.
     * leveraged 'sqlalchemy' and 'psycopg2' to build a local pipeline that dynamically streams cleaned structured data into a local postgresql instance.
        
        
2. Database Design & Advanced SQL Analytics
       * created relational tables and managed local database schemas.
       * implemented 'windows functions' (DENSE_RANK() OVER (PARTITION BY ORDER BY) to rank the highest rated movies with each language segment.
       * built dynamic 'subqueries' to filter data based on user engagement metrics.
       * optimized power BI reporting performance by encapsulating complex analytical queries into a resuable 'SQL view'

3. Busniess Intelligance & Dashboarding (Power BI)
       * connected power BI directly to the local postgresql database.
       * created an intreactive dashboard analyzing key business metrics like total movies, total votes, and language dominance.
       * handled advanced formating by adjusting canvas layouts and removing default backgrounds containers to design a clean, modern, glassy layout for floating data
         ____

4. Dashboard Insights Preview
       * Total Records Analyzed : 127 movies & TV shows
       * top Insights : (EN) forms the largest chunk of data, followed by (JA) , ES, and (FR)









         
