

--количество исполнителей в каждом жанре

select g.name, count(ga.artist_id) from genre g
join Genre_Artist ga on g.id = ga.genre_id
group by g.name;


--количество треков, вошедших в альбомы 2019–2020 годов

select a.name, count(s.name) from Album a
join Song s on a.id = s.album_id
where a.year_of_release between 2019 and 2020
group by a.name;



--средняя продолжительность треков по каждому альбому

select a.name, avg(s.duration) from Album a
join Song s on a.id = s.album_id
group by a.name;



--все исполнители, которые не выпустили альбомы в 2020 году

select name_nickname from Artist a
left join Artist_Album aa on a.id = aa.artist_id
left join Album al on aa.album_id = al.id and al.year_of_release = 2020
where year_of_release is null
group by name_nickname;



--названия сборников, в которых присутствует конкретный исполнитель (выберите его сами)

select c.name from Collection c
join Song_Collection sc on c.id = sc.collection_id
join Song s on sc.song_id = s.id
join Album al on s.album_id = al.id
join Artist_Album aa on al.id = aa.album_id
join Artist ar on aa.artist_id = ar.id
where ar.name_nickname = 'Dua Lipa'
group by c.name;
