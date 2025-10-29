
create table if not exists Genre (
    id serial primary key,
    name varchar(30) not null
);

create table if not exists Artist (
    id serial primary key,
    name_nickname varchar(80) not null
);

create table if not exists Album (
    id serial primary key,
    name varchar(80) not null,
    year_of_release int not null
);

create table if not exists Song (
    id serial primary key,
    album_id integer not null references Album(id),
    name varchar(80) not null,
    duration int not null
);

create table if not exists Collection (
    id serial primary key,
    name varchar(80) not null,
    year_of_release int not null
);

create table if not exists Genre_Artist (
    genre_id integer not null references Genre(id),
    artist_id integer not null references Artist(id),
    constraint genre_artist_pk primary key (genre_id, artist_id)
);

create table if not exists Artist_Album (
    artist_id integer not null references Artist(id),
    album_id integer not null references Album(id),
    constraint artist_album_pk primary key (artist_id, album_id)
);

create table if not exists Song_Collection (
    song_id integer not null references Song(id),
    collection_id integer not null references Collection(id),
    constraint song_collection_pk primary key (song_id, collection_id)
);
