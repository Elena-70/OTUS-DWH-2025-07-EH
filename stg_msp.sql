-- SQLBook: Code
create table msp as 
SELECT tin
,"year"::decimal as year_
, kind::decimal
, category::decimal
, substring(activity_code_main, 1,2) as code_okv
, region_code
, start_date::date
, case when end_date = '' then null 
       else end_date::date
  end as end_date
, case when revenue = '' then null 
       else revenue::decimal
  end as revenue  
, case when expenditure = '' then null 
       else expenditure::decimal
  end as expenditure 
, case when employees_count = '' then null 
       else employees_count::decimal
  end as employees
FROM public.filtered_orgs
where tin != ''
and "year" != ''
and region_code != ''
and kind != ''
and category != ''
and activity_code_main != ''
and start_date != ''
