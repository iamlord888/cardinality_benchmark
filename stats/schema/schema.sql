drop database if exists stats;
create database stats;
\c stats;

drop table if exists badges;
create table badges (
    id integer not null,
    userid integer not null,
    date bigint not null,
    primary key (id)
);

drop table if exists comments;
create table comments (
    id integer not null,
    postid integer not null,
    score smallint not null,
    creationdate bigint not null,
    userid integer,
    primary key (id)
);

drop table if exists posthistory;
create table posthistory (
    id integer not null,
    posthistorytypeid smallint not null,
    postid integer not null,
    creationdate bigint not null,
    userid integer,
    primary key (id)
);

drop table if exists postlinks;
create table postlinks (
    id integer not null,
    creationdate bigint not null,
    postid integer not null,
    relatedpostid integer not null,
    linktypeid smallint not null,
    primary key (id)
);

drop table if exists posts;
create table posts (
    id integer not null,
    posttypeid smallint not null,
    creationdate bigint not null,
    score integer,
    viewcount integer,
    owneruserid integer,
    answercount integer,
    commentcount integer,
    favoritecount integer,
    lasteditoruserid integer,
    primary key (id)
);

drop table if exists tags;
create table tags (
    id integer not null,
    count integer not null,
    excerptpostid integer,
    primary key (id)
);

drop table if exists users;
create table users (
    id integer not null,
    reputation integer not null,
    creationdate bigint not null,
    views integer not null,
    upvotes integer not null,
    downvotes integer not null,
    primary key (id)
);

drop table if exists votes;
create table votes (
    id integer not null,
    postid integer not null,
    votetypeid smallint not null,
    creationdate bigint not null,
    userid integer,
    bountyamount smallint,
    primary key (id)
);

