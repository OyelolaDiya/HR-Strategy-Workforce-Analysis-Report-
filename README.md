# HR & Strategy Workforce Analysis Report 

## Header
![Header Image](header-image.png)

## Executive Summary
This report analyzes workforce-related business questions using SQL queries on the HR database. The analysis focuses on employee distribution, salary structures, departmental performance, country-level workforce allocation, job role effectiveness, and workforce gaps. The findings provide valuable insights that can support strategic workforce planning, compensation management, and organizational decision-making.

The analysis reveals opportunities to identify high-performing departments, understand salary distribution patterns, monitor workforce costs across countries, and detect vacant job roles that may require recruitment attention.

## Business Context
Human Resources and Strategy teams require data-driven insights to make informed decisions regarding workforce management, compensation planning, recruitment, and organizational growth.

The organization maintains employee, department, job, and country information within a relational database. By analyzing these datasets, management can better understand workforce structure, salary trends, and resource allocation across departments and geographic locations.

## Objectives
This report addresses the following to:
- Determine workforce distribution across departments.
- Identify departments with the highest employee headcount.
- Compare average salaries across departments.
- Categorize employees into salary bands.
- Analyze departmental distribution across countries.
- Identify employees earning above the company average salary.
- Evaluate average salaries by job role.
- Measure total salary expenditure by country.
- Detect job roles without assigned employees.
- Generate actionable workforce recommendations for management.

## Data Overview
The dataset consists of four related tables: Employees, Departments, Jobs, and Countries. These tables are linked through key relationships, enabling workforce, salary, departmental, and country-level analysis. 

- The Employees table contains employee records, including salary, department, job role, and country information.
- The Departments table provides details about the various departments within the organization.
- The Jobs table contains job titles and role information.
- The Countries table stores geographical information used for location-based analysis.

## Data Preview
![SQL Script](Rita_Diya.sql)

## Key Findings
- Employee distribution is uneven across departments, with some departments having significantly higher headcounts.
- Salary levels vary across departments and job roles, reflecting differences in responsibilities and expertise.
- A portion of employees earn above the company average salary, representing key talent within the organization.
- Salary expenditure differs across countries, highlighting major workforce investment locations.
- Some job roles currently have no assigned employees, indicating potential staffing gaps.

## Data Cleaning and Transformation
Before conducting the analysis, the data structure was reviewed to ensure consistency across all tables. The Employees, Departments, Jobs, and Countries tables were connected using appropriate key relationships.

Several SQL techniques were applied to prepare the data for analysis:
- JOIN operations were used to combine information from multiple tables.
- Aggregate functions such as COUNT(), AVG(), and SUM() were used to calculate workforce metrics.
- CASE statements were used to classify employees into salary bands (Low, Medium, and High).
- GROUP BY and HAVING clauses were used to summarize and filter analytical results.

No major data quality issues were identified during the analysis process.

## Detailed Findings & Analysis
### Workforce Distribution Analysis
The department headcount analysis provides visibility into organizational structure and staffing levels.

Business Implications
- Large departments may require additional managerial oversight.
- Smaller departments may face workload concentration risks.
- Headcount distribution helps identify resource allocation efficiency.
### Salary Structure Analysis
Departmental average salary comparisons highlight compensation disparities across business functions.

Business Implications
- High-paying departments often require specialized skills.
- Low-paying departments may experience higher turnover risks.
- Salary benchmarking supports compensation strategy reviews.
### Salary Band Analysis
Salary band segmentation reveals workforce composition.
- A large medium-salary workforce indicates a stable employee base.
- A high proportion of low-salary employees may suggest many entry-level roles.
- A significant high-salary segment increases compensation costs but may reflect strong expertise.
### High Earner Analysis
Employees earning above the company average salary represent critical talent resources.
- Retention strategies should focus on these employees.
- Compensation planning should consider performance and market competitiveness.
### Job Role Salary Analysis
Roles with average salaries above 12,000 indicate high-value positions.
- These positions likely require specialized knowledge.
- Recruitment costs for these roles may be higher.
- Succession planning should prioritize such positions.
### Country Salary Cost Analysis
Country-level salary expenditure reveals where workforce investments are concentrated.

Business Implications
- High-cost countries may require productivity assessments.
- Salary expenditure trends can support budgeting decisions.
- Geographic workforce planning can improve cost optimization.
### Workforce Gap Analysis
Vacant job roles represent potential operational risks.

Business Implications
- Critical vacancies can affect business performance.
- Some vacant roles may no longer be necessary.
- Recruitment efforts should prioritize strategically important gaps.

## Recommendations
- Review departments with exceptionally high or low headcount to ensure balanced staffing levels.
- Compare departmental salaries against industry standards to maintain competitiveness.
- Develop targeted retention programs for employees earning above average salaries and occupying critical roles.
- Investigate vacant job positions and determine whether they require recruitment or removal from the organizational structure.
- Regularly review salary expenditure by country to maintain cost efficiency while supporting growth objectives.
- Use department and job-role insights to forecast future staffing needs and succession requirements.
- Implement HR dashboards in Power BI or Tableau for continuous workforce monitoring and reporting.

## Tools Used
- MySQL Workbench 

## Conclusion
This workforce analysis provides valuable insights into employee distribution, compensation patterns, job role performance, and organizational staffing needs. The results highlight areas where management can improve workforce planning, optimize salary expenditure, and address staffing gaps.

By leveraging SQL-driven analytics, the HR and Strategy teams can make more informed decisions regarding recruitment, retention, compensation management, and long-term workforce planning. These insights contribute to building a more efficient and strategically aligned organization.


