-- SQLBook: Code
create table dir_kind (
code_kind decimal,
name_kind text
)
;
insert into dir_kind (code_kind,name_kind)
values (1,'Юридическое лицо'),
(2, 'Индивидуальный предприниматель'),
(3, 'Самозанятый')
;