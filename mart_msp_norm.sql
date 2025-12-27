-- SQLBook: Code
create table msp_norm as 
SELECT m.tin
, m.year_
, m.kind
, dk.name_kind
, m.category
, dc.name_cat
, m.code_okv
, dkv.section_okv
, dkv.name_okv
, m.region_code
, dr.region
, m.start_date
, m.end_date
, m.revenue  
, m.expenditure 
, m.employees
FROM public.msp m
left join public.dir_kind dk
on m.kind = dk.code_kind   
left join public.dir_category dc
on m.category = dc.code_cat 
left join public.dir_okved dkv
on m.code_okv = dkv.code_okv 
left join public.dir_region dr
on m.region_code = dr.region_code 
