-- SQLBook: Code
create table dir_region
as 
select  distinct region_code, region
from public.filtered_orgs
where region_code != ''