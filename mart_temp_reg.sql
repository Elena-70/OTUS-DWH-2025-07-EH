create table temp_reg as
with region_21 as (
SELECT count (*) cnt_21
, region as region_21
FROM public.msp_norm
where year_ = 2021
group by region, year_ 
)
,region_22 as (
SELECT count (*) cnt_22
, region as region_22
FROM public.msp_norm
where year_ = 2022
group by region, year_ 
)
,region_23 as(
SELECT count (*) cnt_23
, region as region_23
FROM public.msp_norm
where year_ = 2023
group by region, year_ 
)
select 
region_21,
cnt_21,
cnt_22,
cnt_23,
round((cnt_22::decimal/cnt_21::decimal* 100), 1) as t_1,
round((cnt_23::decimal/cnt_22::decimal*100 ), 1) as t_2
from region_21 k1
left join region_22 k2
on k1.region_21 = k2.region_22
left join region_23 k3
on k1.region_21 = k3.region_23
;