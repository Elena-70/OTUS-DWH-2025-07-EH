create table temp_kind as
with kind_21 as (
SELECT count (*) cnt_21
, name_kind as name_kind_21
, year_ as year_21
FROM public.msp_norm
where year_ = 2021
group by name_kind, year_ 
)
,kind_22 as (
SELECT count (*) cnt_22
, name_kind as name_kind_22
, year_ as year_22
FROM public.msp_norm
where year_ = 2022
group by name_kind, year_ 
)
,kind_23 as(
SELECT count (*) cnt_23
, name_kind as name_kind_23
, year_ as year_23
FROM public.msp_norm
where year_ = 2023
group by name_kind, year_ 
)
select 
name_kind_21,
cnt_21,
cnt_22,
cnt_23,
round((cnt_22::decimal/cnt_21::decimal* 100), 1) as t_1,
round((cnt_23::decimal/cnt_22::decimal*100 ), 1) as t_2
from kind_21 k1
left join kind_22 k2
on k1.name_kind_21 = k2.name_kind_22
left join kind_23 k3
on k1.name_kind_21 = k3.name_kind_23
;
