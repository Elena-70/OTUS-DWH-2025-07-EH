-- SQLBook: Code
create table dir_category (
code_cat decimal,
name_cat text
)
;
insert into dir_category (code_cat, name_cat)
values (1,'микропредприятие'),
(2, 'малое предприятие'),
(3, 'среднее предприятие')