USE world;
show tables;
describe languages;
describe countries;
describe cities;

SELECT countries.name , language , percentage FROM languages LEFT JOIN countries ON country_id = countries.id WHERE language= 'Slovene' ORDER BY percentage DESC;

select countries.name , COUNT(cities.id) AS city_num from cities left join countries ON country_id = countries.id group by countries.name ORDER BY city_num DESC;

select cities.name , cities.population , countries.id as country_id from cities  join countries ON country_id = countries.id where countries.name ='Mexico' and cities.population > 500000 ORDER BY cities.population DESC;

select countries.name as Country,languages.language,languages.percentage FROM languages JOIN countries on languages.country_id= countries.id where languages.percentage > 89 order by languages.percentage DESC;

select name , surface_area , population from countries  where surface_area < 501 and population > 100000;

select name , government_form ,capital, life_expectancy from countries where capital > 200 and life_expectancy > 75 and government_form ='Constitutional Monarchy ';

select countries.name as country, cities.name as city,cities.district, cities.population  from cities join countries ON cities.country_id = countries.id where cities.population > 500000 and cities.district= 'Buenos Aires' and countries.name='Argentina ';

select region , count(id) as country_num from countries GROUP BY region order by country_num desc;
