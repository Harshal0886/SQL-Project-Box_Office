# Write a query to get Total films released ? 
select count(distinct Title) from box_office_tb;

# Write a query to get Total budget ? 
select sum(Budget_in_Crores) as Total_Budget from box_office_tb;

# Write a query to get Total worldwide collection ? Yes Yes
select sum(Overseas_Collection_in_Crores) as Total_world_Collection from box_office_tb;

# Write a query to get Total First day collection worldwide ? Yes Yes
alter table `box_office_tb` change `First_Day_Collection_Worldwide_in _Crores`  `First_Day_Collection_Worldwide_in_Crores` DOUBLE;
select sum(First_Day_Collection_Worldwide_in_Crores) as Total_First_Day_Collection_WorldWide from box_office_tb;

# Write a query to get Total Overseas collection ? Yes Yes
select sum(overseas_collection_in_crores) as Total_Overseas from box_office_tb;

# Write a query to get Total India Gross collection ? Yes Yes
select sum(India_Gross_Collection_in_Crores) as Total_India_Gross_Collection from box_office_tb;

# Top 10 filmsbased on world wide collections. Display films,collections Yes Yes
select title, Worldwide_collection_in_crores
from box_office_tb
order by Worldwide_collection_in_crores desc
limit 10;

# Total Number of films released by year Yes Yes
select year(rel_date), count(1)
 from box_office_tb
 group by year(rel_date)
 order by  year(rel_date) desc;

# Top 10 filmsbased on india collections.Display films,collections Yes Yes
select title, India_Gross_Collection_in_Crores
 from box_office_tb
 order by India_Gross_Collection_in_Crores desc
 limit 10;

# Top 10 filmsbased on overses collections.Display films,collections Yes Yes
select title, Overseas_Collection_in_Crores
 from box_office_tb
 order by Overseas_Collection_in_Crores desc
 limit 10;
 
# Top 10 filmsbased on firstday collections.Display films,collections Yes Yes
select title, First_Day_Collection_Worldwide_in_Crores
 from box_office_tb
 order by First_Day_Collection_Worldwide_in_Crores desc
 limit 10;

# Weekday wise films released,Display week name and no of films released Yes Yes
select DayName(Rel_Date), count(1)
from box_office_tb
group by DayName(Rel_Date);

# Write a query to get OTT platofrm wise movies count Yes Yes
select OTT_Platform, count(1)
from box_office_tb
group by OTT_Platform;

# Top 10 Directors by films released Yes Yes
select b.DirectorName, count(Title) filmReleased
 from box_office_tb a JOIN director_tb b ON a.DirectorID = b.Director_ID
 group by b.DirectorName
 order by filmReleased desc
 limit 10;

# Top 10 directors by world wide collection Yes Yes
select b.DirectorName, sum(Worldwide_Collection_in_crores) Total_worldwide_collection_for_director
 from box_office_tb a JOIN director_tb b ON a.DirectorID = b.Director_ID
 group by b.DirectorName
 order by Total_worldwide_collection_for_director desc
 limit 10;
 
 # Top10 lead actors by world wide collection Yes Yes
select a.Lead_Actor_Actress, sum(a.Worldwide_Collection_in_crores) Total_worldwide_collection_for_Actor
 from box_office_tb a 
 group by a.Lead_Actor_Actress
 order by Total_worldwide_collection_for_Actor desc
 limit 10;

# Top 10 movies by IMDb rating Yes Yes
select title, Imdb_rating
from box_office_tb
order by Imdb_rating desc
limit 10;

# Bottom 10 movies by IMDb rating Yes Yes
select title, Imdb_rating
from box_office_tb
order by Imdb_rating asc
limit 10;

# Write a query to get 5 longest run time movies Yes Yes
select title, runtime
from box_office_tb
order by runtime desc
limit 10;

# Write a query to get 5 shortest run time movies Yes Yes
select title, runtime
from box_office_tb
order by runtime asc
limit 10;

# Top7 movies by world wide collection in Bollywood Yes Yes
select title, worldwide_collection_in_crores
from box_office_tb
order by worldwide_collection_in_crores desc
limit 10;

# Top7 movies by world wide collection in Tollywood Yes Yes
select title, worldwide_collection_in_crores
from box_office_tb
where Industry = 'Tollywood'
order by worldwide_collection_in_crores desc
limit 10;

# Top7 movies by world wide collection in Kollywood Yes Yes
select title, worldwide_collection_in_crores
from box_office_tb
where Industry = 'Kollywood'
order by worldwide_collection_in_crores desc
limit 10;

# Top7 movies by world wide collection in Sandalwood Yes Yes
select title, worldwide_collection_in_crores
from box_office_tb
where Industry = 'Sandalwood'
order by worldwide_collection_in_crores desc
limit 10;

# Top7 movies by world wide collection in Mollywood Yes Yes
select title, worldwide_collection_in_crores
from box_office_tb
where Industry = 'Mollywood'
order by worldwide_collection_in_crores desc
limit 10;

# Write query to display industry and verdict wise films count Yes Yes
update box_office_tb set Verdict = 'Super Hit' where verdict='Super Hitt';
select Industry, ltrim(rtrim(Verdict)), count(1)
from box_office_tb
group by Industry, ltrim(rtrim(Verdict))
order by Industry desc;

# Write query to get films based on budget in Bollowood Yes Yes
select a.title, a.Budget_in_crores
from box_office_tb a
where a.Industry = 'Bollywood'
and a.Budget_in_crores = 100;

# Write query to get films based on budget in Tollywood Yes Yes
select a.title, a.Budget_in_crores
from box_office_tb a
where a.Industry = 'Tollywood'
and a.Budget_in_crores = 100;

# Write query to get films based on budget in Kollywood Yes Yes
select a.title, a.Budget_in_crores
from box_office_tb a
where a.Industry = 'Kollywood'
and a.Budget_in_crores = 100;

# Write query to get films based on budget in Sandalwood Yes Yes
select a.title, a.Budget_in_crores
from box_office_tb a
where a.Industry = 'Sandalwood'
and a.Budget_in_crores = 100;

# Write query to get films based on budget in Mollywood Yes Yes
select a.title, a.Budget_in_crores
from box_office_tb a
where a.Industry = 'Mollywood'
and a.Budget_in_crores = 100;

# Top 5 movies by IMDb rating from Bollowood Yes Yes
select a.title, a.IMDb_rating
from box_office_tb a
where a.Industry = 'Bollywood'
order by IMDb_rating desc
limit 5;

#Top 5 movies by IMDb rating from Kollywood Yes Yes
select a.title, a.IMDb_rating
from box_office_tb a
where a.Industry = 'Kollywood'
order by IMDb_rating desc
limit 5;

# Top 5 movies by IMDb rating from Tollywood Yes Yes
select a.title, a.IMDb_rating
from box_office_tb a
where a.Industry = 'Tollywood'
order by IMDb_rating desc
limit 5;

# Top 5 movies by IMDb rating from Sandalwood Yes Yes
select a.title, a.IMDb_rating
from box_office_tb a
where a.Industry = 'Sandalwood'
order by IMDb_rating desc
limit 5;

# Top 5 movies by IMDb rating from Mollywood Yes Yes
select a.title, a.IMDb_rating
from box_office_tb a
where a.Industry = 'Mollywood'
order by IMDb_rating desc
limit 5;

# Write a query to get language wise budget? Yes Yes
select b.lang, sum(a.budget_in_crores) Language_wise_budget
from box_office_tb a JOIN language_tb b ON a.languageID = b.languageid
group by b.lang
order by Language_wise_budget desc;

# Write a query to get language wise how many directors are there? Yes Yes
select b.lang, count(distinct DirectorID) Num_of_Directors
from box_office_tb a JOIN language_tb b ON a.languageID = b.languageid
group by b.lang
order by Num_of_Directors desc;

# Write a query to get language wise worldwide total collection ? Yes Yes
select b.lang, sum(Worldwide_collection_in_crores) worldwide_total_collection
from box_office_tb a JOIN language_tb b ON a.languageID = b.languageid
group by b.lang
order by worldwide_total_collection desc;

# Write a query to get language, lead actor/actress wise films they acted? Yes Yes
select b.lang, a.Lead_Actor_Actress,count(1) Num_of_Films
from box_office_tb a JOIN language_tb b ON a.languageID = b.languageid
group by b.lang,a.Lead_Actor_Actress
order by Num_of_Films desc;

# Write a query to get language, year wise films released? Yes Yes
select b.lang, year(a.Rel_Date) as Release_year,count(1) Num_of_Films
from box_office_tb a JOIN language_tb b ON a.languageID = b.languageid
group by b.lang,Release_year
order by Release_year desc,Num_of_Films desc;

# Write a query to get films which was not released on overseas? Yes Yes
select title, year(rel_date) release_year
from box_office_tb
where Overseas_Collection_in_Crores = 0
order by title desc;

# Write a query to get language wise top 3 longest runtime moves? Yes Yes
with Cte1 as (select b.language, a.title, a.Runtime_mins,row_number() Over(partition by b.language order by a.Runtime_mins desc) as run_rnk
from box_office_tb a JOIN language_tb b ON a.languageID = b.languageid
order by b.language,run_rnk asc)
select * from Cte1 where run_rnk < 4;

select * from box_office_tb ;

# Write a query to get language wise bottom 5 shortest runtime moves? Yes Yes
with Cte1 as (select b.lang, a.title, a.runtime,row_number() Over(partition by b.lang order by a.runtime asc) as run_rnk
from box_office_tb a JOIN language_tb b ON a.languageID = b.languageid
order by b.lang,run_rnk asc)
select * from Cte1 where run_rnk < 6;

# Write a query to get language wise top 5 films based first day collections? Yes Yes
with cte1 as (select b.lang, a.title, a.first_day_Collection_worldwide_in_crores,
row_number() Over(partition by b.lang order by a.first_day_Collection_worldwide_in_crores desc) as Col_rnk
from box_office_tb a JOIN language_tb b ON a.languageID = b.languageid
order by lang, Col_rnk asc)
select * from cte1 where col_rnk < 6 order by lang;

# Write a query to get language wise top 5 films based India gross collections? Yes Yes
with cte1 as (select b.lang, a.title, a.India_Gross_Collection_in_crores,
row_number() Over(partition by b.lang order by a.India_Gross_Collection_in_crores desc) as Col_rnk
from box_office_tb a JOIN language_tb b ON a.languageID = b.languageid
order by lang, Col_rnk asc)
select * from cte1 where col_rnk < 6 order by lang;

# Write a query to get language, Director wise films count? Yes Yes
select c.lang, b.DirectorName, count(1) Film_Count
from box_office_tb a JOIN director_tb b ON a.DirectorID = b.director_id
	JOIN language_tb c ON a.languageID = c.languageid
group by c.lang, b.DirectorName
order by Film_Count desc;

# Write a query to get language wise OTT platofrm wise fims count? Yes Yes
select ltrim(rtrim(OTT_Platform)), count(1) as Film_count
from box_office_tb
group by ltrim(rtrim(OTT_Platform))
order by Film_count desc;

# What are top 10 fimns based language and first day collection? Yes Yes
with cte1 as (select b.lang, a.title, a.First_Day_Collection_Worldwide_in_crores,
row_number() Over(partition by b.lang order by a.First_Day_Collection_Worldwide_in_crores desc) as Col_rnk
from box_office_tb a JOIN language_tb b ON a.languageID = b.languageid
order by lang, Col_rnk asc)
select * from cte1 where col_rnk < 11 order by lang;

# Write a query to get director wise number of fims released in from year 2017 to 2019 Yes Y
select b.DirectorName, count(1) Director_FilmsReleased_Num 
from box_office_tb a JOIN director_tb b ON a.DirectorID = b.director_id
where year(Rel_date) between 2017 and 2019
group by b.DirectorName
order by Director_FilmsReleased_Num desc;

# Write a query to get director wise world wide collections? Yes Yes
select b.DirectorName, sum(worldwide_collection_in_crores) Director_Worldwide_collections 
from box_office_tb a JOIN director_tb b ON a.DirectorID = b.director_id
group by b.DirectorName
order by Director_Worldwide_collections desc;

# Write a query to get director wise first day world wide collections? Yes Yes
select b.DirectorName, sum(First_Day_Collection_worldwide_in_crores) Director_FirstDay_Worldwide_collections 
from box_office_tb a JOIN director_tb b ON a.DirectorID = b.director_id
group by b.DirectorName
order by Director_FirstDay_Worldwide_collections desc;

# Write a query to get director wise India gross collections? Yes Yes
select b.DirectorName, sum(India_Gross_Collection_in_crores) Director_India_Gross_collections 
from box_office_tb a JOIN director_tb b ON a.DirectorID = b.director_id
group by b.DirectorName
order by Director_India_Gross_collections desc;

# Write a query to get director wise overseas collections? Yes Yes
select b.DirectorName, sum(Overseas_Collection_in_crores) Overseas_Collection_in_crores 
from box_office_tb a JOIN director_tb b ON a.DirectorID = b.director_id
group by b.DirectorName
order by Overseas_Collection_in_crores desc;

# Write a query to get director, lead actor/actress and number of films? Yes Yes
select b.DirectorName, a.Lead_Actor_Actress, count(1) Num_of_Films 
from box_office_tb a JOIN director_tb b ON a.DirectorID = b.director_id
group by b.DirectorName,a.Lead_Actor_Actress
order by Num_of_Films desc;

# Write a query to get films which is having budget on between 150 crores and 277 crores? Yes Yes
select * from box_office_tb
where budget_in_crores between 150 and 277;

# Write a query to get director, week name wise films released? Yes Yes
select b.DirectorName, dayname(a.Rel_Date) as Release_Day, count(1) Num_of_Films 
from box_office_tb a JOIN director_tb b ON a.DirectorID = b.director_id
group by b.DirectorName,Release_Day
order by Num_of_Films desc;

# Write a query to get OTT platofrm and director wise films released? Yes Yes
select b.DirectorName, a.OTT_Platform, count(1) Num_of_Films 
from box_office_tb a JOIN director_tb b ON a.DirectorID = b.director_id
group by b.DirectorName, a.OTT_Platform
order by Num_of_Films desc;

# Write a query to get director wise films released on Friday only? Yes Yes
select b.DirectorName, dayname(a.Rel_Date) as Release_Day, count(1) Num_of_Films 
from box_office_tb a JOIN director_tb b ON a.DirectorID = b.director_id
where dayname(a.Rel_Date) = "Friday"
group by b.DirectorName,Release_Day
order by Num_of_Films desc;

# Write a query to get films based on IMDb reating between 6.5 and 7.7? Yes Yes
select title
from box_office_tb
where IMDb_rating between 6.5 and 7.7;

# Write a query to get director,films and IMDb ratings? Yes Yes
select b.DirectorName, title, IMDb_rating 
from box_office_tb a JOIN director_tb b ON a.DirectorID = b.director_id;

# Write a query to get films with highest budget based flop verdict? Yes Yes
select title, verdict, Budget_in_crores 
from box_office_tb
where verdict = 'Flop'
order by Budget_in_Crores desc
limit 5;

# Write a query to get total number of directors? Yes Yes
select count(1) Total_Directors
from director_tb;

# Write a query to get vedridct wise total films released? Yes Yes
select verdict,count(1) Total_films 
from box_office_tb
group by verdict
order by Total_films desc;

# Write a query to get top 10 directors based number of films? Yes Yes
select b.DirectorName, count(1) Num_of_Films 
from box_office_tb a JOIN director_tb b ON a.DirectorID = b.director_id
group by b.DirectorName
order by Num_of_Films desc
limit 10;

# Write a query to get top 5 directors based on world wide collections and also industry wise? Yes Yes
with Cte as (select a.Industry,b.DirectorName,Sum(worldwide_collection_in_crores) Worldwide_Collections, 
row_number() over(partition by a.Industry order by Sum(worldwide_collection_in_crores) desc) as Col_Rnk
from box_office_tb a JOIN director_tb b ON a.DirectorID = b.director_id
group by b.DirectorName,a.Industry)
 select * from cte where Col_Rnk < 6 order by Industry desc;

# Write a query to get top 3 directors based on India gross collections in Bollowood industry? Yes Yes
select a.Industry,b.DirectorName,Sum(India_Gross_collection_in_crores) India_Gross_Collection_In_Crore
from box_office_tb a JOIN director_tb b ON a.DirectorID = b.director_id
where a.Industry = 'BollyWood'
group by b.DirectorName,a.Industry
order by India_Gross_Collection_In_Crore desc
limit 3;

# Write a query to get top 3 directors based on India gross collections in Tollowood industry? Yes Yes
select a.Industry,b.DirectorName,Sum(India_Gross_collection_in_crores) India_Gross_Collection_In_Crore
from box_office_tb a JOIN director_tb b ON a.DirectorID = b.director_id
where a.Industry = 'TollyWood'
group by b.DirectorName,a.Industry
order by India_Gross_Collection_In_Crore desc
limit 3;

# Write a query to get top 3 directors based on India gross collections in Kollowood industry? Yes Yes
select a.Industry,b.DirectorName,Sum(India_Gross_collection_in_crores) India_Gross_Collection_In_Crore
from box_office_tb a JOIN director_tb b ON a.DirectorID = b.director_id
where a.Industry = 'KollyWood'
group by b.DirectorName,a.Industry
order by India_Gross_Collection_In_Crore desc
limit 3;

# Write a query to get top 3 directors based on India gross collections in Mollowood industry? Yes Yes
select a.Industry,b.DirectorName,Sum(India_Gross_collection_in_crores) India_Gross_Collection_In_Crore
from box_office_tb a JOIN director_tb b ON a.DirectorID = b.director_id
where a.Industry = 'MollyWood'
group by b.DirectorName,a.Industry
order by India_Gross_Collection_In_Crore desc
limit 3;

# Write a query to get top 3 directors based on India gross collections in Sandalwood industry? Yes Yes
select a.Industry,b.DirectorName,Sum(India_Gross_collection_in_crores) India_Gross_Collection_In_Crore
from box_office_tb a JOIN director_tb b ON a.DirectorID = b.director_id
where a.Industry = 'Sandalwood'
group by b.DirectorName,a.Industry
order by India_Gross_Collection_In_Crore desc
limit 3;

# Write to get total number of generes? Yes Yes
select count(1) Total_Genre
from genere_tb;

# Write query to get director,language,genere films count? Yes Yes
select directorName,lang, Genre, count(1) as Num_Of_Films
from box_office_tb a JOIN director_tb b ON a.DirectorID = b.director_id
JOIN language_tb c ON a.LanguageID = c.LanguageID
JOIN genere_tb d ON a.GenreID = d.GenreID
group by directorName,lang, Genre
order by Num_Of_Films desc;

# Write a query to genere wise budget? Yes Yes
select genre, sum(Budget_in_Crores) Budget
from box_office_tb a JOIN genere_tb d ON a.GenreID = d.GenreID
group by genre
order by Budget desc;

# Write a query to get genere wise first day worldwide collections? Yes Yes
select genre, sum(First_Day_Collection_worldwide_in_Crores) Fist_Day_Col
from box_office_tb a JOIN genere_tb d ON a.GenreID = d.GenreID
group by genre
order by Fist_Day_Col desc;

# Write a query to get genere wise overseas collections? Yes Yes
select genre, sum(Overseas_Collection_in_Crores) Overseas_Col
from box_office_tb a JOIN genere_tb d ON a.GenreID = d.GenreID
group by genre
order by Overseas_Col desc;

# Write a query to get genere wise India gross collections? Yes Yes
select genre, sum(India_Gross_Collection_in_Crores) India_Col
from box_office_tb a JOIN genere_tb d ON a.GenreID = d.GenreID
group by genre
order by India_Col desc;

# Write a query to get genere wise top 2 longest run time movies? Yes Yes
with Cte as (select genre,Title,Runtime, row_number() Over(Partition by Genre Order by Runtime desc) Runtime_Rnk
from box_office_tb a JOIN genere_tb d ON a.GenreID = d.GenreID)
 select * from cte where Runtime_Rnk<3 ;

# Write a query to get genere wise bottom shortest runtime movies? Yes Yes
with Cte as (select genre,Title,Runtime, row_number() Over(Partition by Genre Order by Runtime asc) Runtime_Rnk
from box_office_tb a JOIN genere_tb d ON a.GenreID = d.GenreID)
 select * from cte where Runtime_Rnk< 2 ;

# Write a query to get verdict, genere wise films released? Yes Yes
select verdict, genre, count(1) Num_Of_Films
from box_office_tb a JOIN genere_tb d ON a.GenreID = d.GenreID
group by verdict, genre
order by verdict desc,Num_Of_Films desc;

# Write a query to get genere, OTT platform wise films count? Yes Yes
select genre,OTT_Platform,  count(1) Num_Of_Films
from box_office_tb a JOIN genere_tb d ON a.GenreID = d.GenreID
group by OTT_Platform, genre
order by genre desc,Num_Of_Films desc;

# Write a query to get genere wise films count? Yes Yes
select genre,  count(1) Num_Of_Films
from box_office_tb a JOIN genere_tb d ON a.GenreID = d.GenreID
group by genre
order by genre desc;

# Write a query to get genere wise films count in Tollowood Industry? Yes Yes
select genre, Industry,  count(1) Num_Of_Films
from box_office_tb a JOIN genere_tb d ON a.GenreID = d.GenreID
where Industry = 'Tollywood'
group by genre,Industry
order by genre desc;

# Write a query to get genere wise films count in Kollowood Industry? Yes Yes
select genre, Industry,  count(1) Num_Of_Films
from box_office_tb a JOIN genere_tb d ON a.GenreID = d.GenreID
where Industry = 'Kollywood'
group by genre,Industry
order by genre desc;

# Write a query to get genere wise films count in Mollowood Industry? Yes Yes
select genre, Industry,  count(1) Num_Of_Films
from box_office_tb a JOIN genere_tb d ON a.GenreID = d.GenreID
where Industry = 'Mollywood'
group by genre,Industry
order by genre desc;

# Write a query to get genere wise films count in Bollowood Industry? Yes Yes
select genre, Industry,  count(1) Num_Of_Films
from box_office_tb a JOIN genere_tb d ON a.GenreID = d.GenreID
where Industry = 'Bollywood'
group by genre,Industry
order by genre desc;

# Write a query to get genere wise films count in Sandalwood Industry? Yes Yes
select genre, Industry,  count(1) Num_Of_Films
from box_office_tb a JOIN genere_tb d ON a.GenreID = d.GenreID
where Industry = 'Sandalwood'
group by genre,Industry
order by genre desc;

# Write a query to get lead actors/actress wise,genere and films count? Yes Yes
select  Lead_Actor_Actress, genre, count(1) Num_Of_Films
from box_office_tb a JOIN genere_tb d ON a.GenreID = d.GenreID
group by Lead_Actor_Actress,genre;

# Write a query to get 5th rank movie based on Worldwide total collections? Yes NA
with cte as (select title, worldwide_collection_in_crores, row_number() Over(Order by worldwide_collection_in_crores desc) Rnk
from box_office_tb)
select * from cte where Rnk = 5;

# Write a query to get 5th rank movie by industry wise based on First day worldwide collections? Yes NA
with Cte as (select industry, sum(First_Day_collection_worldwide_in_crores) as First_Day_Col, 
row_number() Over(Order by sum(First_Day_collection_worldwide_in_crores) desc) Rnk
from box_office_tb
group by Industry)
select * from cte where Rnk = 5;

# Write a query to get 3rd rank movie by industry wise based on IMDb Ratings? Yes NA
with Cte as (select industry,title, IMDb_rating , 
row_number() Over(Partition by industry Order by IMDb_rating desc) Rnk
from box_office_tb)getTop10Salescountries
select * from cte where Rnk = 3;

# Write a stored procedure to get top 5 films based on India gross colelctions? Yes NA
DELIMITER $$
CREATE PROCEDURE getTop5IndiaGrossCollection()
begin
select title, India_Gross_Collection_in_Crores
from box_office_tb
order by India_Gross_Collection_in_Crores desc
limit 5;
End$$

# Write a stored procdure to get industry Budget and Worldwide total collections? If we call any industry it will display industry,budget and wordwide total Yes NA
DELIMITER $$
CREATE PROCEDURE getIndustryWiseBudgetWorldCollection(IN vIndustry text)
begin
select Industry, Sum(Budget_in_crores) Total_Budget ,Sum(Worldwide_Collection_in_Crores) WorldWide_Collection
from box_office_tb
where Industry = vIndustry
group by Industry;
End$$

# Calculate YoY% Budget growth? Yes Yes
with Cte1 as (select year(Rel_date) as Release_year, sum(Budget_in_Crores) as Budget,
 lag(sum(Budget_in_Crores)) over(order by year(Rel_date) desc) as Lag_Budget
 from box_office_tb
 group by year(Rel_date)
 order by year(Rel_date) desc)
  select Release_year, ((Budget-Lag_Budget)*100/Lag_Budget) as YOY_Budget_Growth
  from Cte1;

# Calculate YoY% Worldwide total collelctions growth? Yes Yes
with Cte1 as (select year(Rel_date) as Release_year, sum(Worldwide_Collection_in_Crores) as Budget,
 lag(sum(Worldwide_Collection_in_Crores)) over(order by year(Rel_date) desc) as Lag_Budget
 from box_office_tb
 group by year(Rel_date)
 order by year(Rel_date) desc)
  select Release_year, ROUND(((Budget-Lag_Budget)*100/Lag_Budget),2) as YOY_World_Collection_Growth
  from Cte1;

# Calculate YoY% Indian Gross colelctions growth? Yes Yes
with Cte1 as (select year(Rel_date) as Release_year, sum(India_Gross_Collection_in_Crores) as Budget,
 lag(sum(India_Gross_Collection_in_Crores)) over(order by year(Rel_date) desc) as Lag_Budget
 from box_office_tb
 group by year(Rel_date)
 order by year(Rel_date) desc)
  select Release_year, ROUND(((Budget-Lag_Budget)*100/Lag_Budget),2) as YOY_India_Collection_Growth
  from Cte1;

# Create a stored procedure to get Total films count, world wide total colelctions? 
DELIMITER $$
CREATE PROCEDURE getTotalFilmWorldCollection()
begin
select count(1)  Total_Films ,Sum(Worldwide_Collection_in_Crores) WorldWide_Collection
from box_office_tb;
End$$
