

--название и продолжительность самого длинного трека

select name, duration from Song
where duration = (select max(duration) from Song);

--название треков, продолжительность которых не менее 3,5 минут

select name, duration from Song
where duration >= 210;

--названия сборников, вышедших в период с 2018 по 2020 год включительно.

select name, year_of_release from Collection
where year_of_release between 2018 and 2020;

--исполнители, чьё имя состоит из одного слова

select distinct name_nickname from Artist
where name_nickname not like '% %';

--название треков, которые содержат слово «мой» или «my»

select distinct name from Song
where name ilike '% my %' or name ilike '% мой %'
or name ilike '% my' or name ilike '% мой'
or name ilike 'my %' or name ilike 'мой %'
or name ilike 'my' or name ilike 'мой';