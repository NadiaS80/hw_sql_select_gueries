

--названия альбомов, в которых присутствуют исполнители более чем одного жанра

select distinct al.name from Album al
join Artist_Album aa on al.id = aa.album_id
join Artist ar on aa.artist_id = ar.id
join Genre_Artist ga on ar.id = ga.artist_id
join Genre g on ga.genre_id = g.id
group by ar.id, al.id
having count(g.name) > 1;


--наименования треков, которые не входят в сборники

select s.name from Song s
left join Song_Collection sc on s.id = sc.song_id
left join Collection c on sc.collection_id = c.id
where sc.collection_id is null
group by s.name;


--исполнитель или исполнители, написавшие самый короткий по продолжительности трек, — теоретически таких треков может быть несколько

select ar.name_nickname from Artist ar
join Artist_Album aa on ar.id = aa.artist_id
join Album al on aa.album_id = al.id
join Song s on al.id = s.album_id
where s.duration = (select min(duration) from Song)
group by ar.name_nickname;


--названия альбомов, содержащих наименьшее количество треков

select al.name from Album al
join Song s on al.id = s.album_id
group by al.id
having count(s.id) = (
    select count(s.id) from Song s
    group by album_id
    order by 1
    limit 1    
);