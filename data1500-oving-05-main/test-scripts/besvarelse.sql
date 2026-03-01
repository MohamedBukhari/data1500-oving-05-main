select * from ansatt order by ansnr DESC LIMIT 20;
select fornavn,etternavn from ansatt order by ansnr ASC LIMIT 10;
select DISTINCT stilling from ansatt;
select vnr,betegnelse,pris from vare;
select katnr as kategoriID,navn as kategorinavn from kategori;
select count(*) from kunde,ordre;

select* from vare WHERE pris>=200 and pris<=500;
 select*from ansatt WHERE Stilling='Lagermedarbeider' OR stilling=
'Innkjøper';
 select*from ansatt WHERE Stilling in ('Innkjøper','Lagermedarbeider');
  select * from kunde WHERE postnr in('3199','1711') and fornavn like 'a%';
  update kunde set fornavn ='ali' where knr='5002';
  select*from vare WHERE katnr <>1 and antall>600;
  select*from ordre WHERE sendtdato is not null and ErBetalt = false;
  select* from ansatt WHERE lower(etternavn) like '%sen%';
  
  
  
  select postnr, count(*) from kunde group by postnr;
   select katnr,avg(pris) from vare group by katnr;
 select katnr, max(pris) from vare group by katnr;
select stilling, count(*) as count from ansatt group by stilling order by count DESC;
 select sum(antall),katnr from vare group by katnr HAVING sum(antall)>1000;
  select max(fødselsdato) as eldste,min(fødselsdato) as yngste from ansatt;


   select fornavn,etternavn,adresse,postnr from kunde limit 20;
select v.betegnelse,k.navn from vare v join kategori k on v.katnr=k.katnr limit 20;
 select ordrenr,fornavn,ordredato from ordre join kunde on ordre.knr=kunde.knr limit 20;
  select betegnelse from vare WHERE vnr not in (select vnr from ordrelinje);
SELECT vnr, SUM(ANTALL) from ordrelinje group by vnr;
 select fornavn,etternavn,ansatt.postnr from ansatt  join poststed on ansatt.postnr=poststed.postnr WHERE adresse='Telemark' and poststed='bø' ;
 
 
 
 --alter table ansatt add column bonus integer;
 select count(*) from ansatt WHERE bonus is null;
select avg(COALESCE(BONUS,0)) AS AVERAGE from ansatt;
--alter table kunde add tlfnr integer;
update kunde set tlfnr = 8888888;
select * from KUNDE WHERE tlfnr is null;
select sum(Årslønn + coalesce(bonus,0)) from ansatt ;
select stilling, count(*) from ansatt where bonus is null group by stilling;
select min(bonus) from ansatt where bonus is not null;



 --alter table ordre add column ErBetalt boolean;
select * from ordre where ErBetalt is null;
select * from ansatt where bonus <6000 or bonus is null;
select count(*) from kunde where tlfnr=41234567 or tlfnr is null;
select * from ordre where sendtdato is null or ErBetalt =true; 


