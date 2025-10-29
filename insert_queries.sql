insert into Genre (name)
values ('pop');

insert into Genre (name)
values ('deep house');

insert into Genre (name)
values ('miami bass');


insert into Artist (name_nickname)
values ('Dua Lipa');

insert into Artist (name_nickname)
values ('Rihanna');

insert into Artist (name_nickname)
values ('Avicii');

insert into Artist (name_nickname)
values ('Skyline Drift');


insert into Album (name, year_of_release)
values ('Future Nostalgia', 2020);

insert into Album (name, year_of_release)
values ('Anti', 2016);

insert into Album (name, year_of_release)
values ('True', 2019);

insert into Album (name, year_of_release)
values ('Bass Avenue', 2019);


insert into Song (album_id, name, duration)
values (1, 'Levitating', 216);

insert into Song (album_id, name, duration)
values (1, 'Love Again', 204);

insert into Song (album_id, name, duration)
values (2, 'My Heart Beats Again', 240);

insert into Song (album_id, name, duration)
values (2, 'Kiss It Better', 210);

insert into Song (album_id, name, duration)
values (3, 'Wake Me Up', 246);

insert into Song (album_id, name, duration)
values (4, 'Downtown Vibration', 228);

insert into Song (album_id, name, duration)
values (4, 'Supernova', 150);


insert into Collection (name, year_of_release)
values ('Summer Beats', 2018);

insert into Collection (name, year_of_release)
values ('Neon Nights', 2019);

insert into Collection (name, year_of_release)
values ('Pop Infinity', 2020);

insert into Collection (name, year_of_release)
values ('Retro Drive', 2021);


insert into Genre_Artist (genre_id, artist_id)
values (1, 1);

insert into Genre_Artist (genre_id, artist_id)
values (1, 2);

insert into Genre_Artist (genre_id, artist_id)
values (2, 3);

insert into Genre_Artist (genre_id, artist_id)
values (3, 4);


insert into Artist_Album (artist_id, album_id)
values (1, 1);

insert into Artist_Album (artist_id, album_id)
values (2, 2);

insert into Artist_Album (artist_id, album_id)
values (3, 3);

insert into Artist_Album (artist_id, album_id)
values (4, 4);


insert into Song_Collection (song_id, collection_id)
values (1, 1);

insert into Song_Collection (song_id, collection_id)
values (6, 1);

insert into Song_Collection (song_id, collection_id)
values (4, 2);

insert into Song_Collection (song_id, collection_id)
values (5, 2);

insert into Song_Collection (song_id, collection_id)
values (2, 3);

insert into Song_Collection (song_id, collection_id)
values (3, 3);

insert into Song_Collection (song_id, collection_id)
values (6, 4);
