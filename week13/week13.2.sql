select * from properties;

explain select * from proteins where pid like "STH%";

create index idx1 on proteins(pid);
alter table proteins drop index idx1;

create unique index idx2 on proteins(accession);
drop index idx on proteins;

create unique index idx3 on proteins(accesion, pid);

alter table proteins add constraint acc_pk primary key (accesion);

show index from proteins; 



