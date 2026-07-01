DROP DATABASE IF EXISTS ergastf1;
CREATE DATABASE ergastf1;
\c ergastf1;

drop table if exists circuits;
create table circuits (
    circuitid  integer,
    circuitref varchar(255) default '' not null,
    name       varchar(255) default '' not null,
    location   varchar(255) default    null,
    country    varchar(255) default    null,
    lat        float        default    null,
    lng        float        default    null,
    alt        integer      default    null,
    url        varchar(255) default '' not null,
    primary key (circuitid)
);

drop table if exists constructors;
create table constructors
(
    constructorid  integer,
    constructorref varchar(255) default '' not null,
    name           varchar(255) default '' not null,
    nationality    varchar(255) default    null,
    url            varchar(255) default '' not null,
    primary key (constructorid)
);

drop table if exists drivers;
create table drivers
(
    driverid    integer,
    driverref   varchar(255) default '' not null,
    number      integer      default    null,
    code        varchar(3)   default    null,
    forename    varchar(255) default '' not null,
    surname     varchar(255) default '' not null,
    dob         date         default    null,
    nationality varchar(255) default    null,
    url         varchar(255) default '',
    primary key (driverid)
);

drop table if exists seasons;
create table seasons
(
    year integer      default 0  not null,
    url  varchar(255) default '' not null,
    primary key (year)
);

drop table if exists races;
create table races
(
    raceid    integer,
    year      integer      default 0            not null,
    round     integer      default 0            not null,
    circuitid integer      default 0            not null,
    name      varchar(255) default ''           not null,
    date      date         not null,
    time      interval                          null,
    url       varchar(255)                      null,
    primary key (raceid)
);

drop table if exists constructorresults;
create table constructorresults
(
    constructorresultsid integer,
    raceid               integer default 0 not null,
    constructorid        integer default 0 not null,
    points               float         null,
    status               varchar(255)  null,
    primary key (constructorresultsid)
);

drop table if exists constructorstandings;
create table constructorstandings
(
    constructorstandingsid integer,
    raceid                 integer   default 0 not null,
    constructorid          integer   default 0 not null,
    points                 float default 0 not null,
    position               integer             null,
    positiontext           varchar(255)    null,
    wins                   integer   default 0 not null,
    primary key (constructorstandingsid)
);

drop table if exists driverstandings;
create table driverstandings
(
    driverstandingsid integer,
    raceid            integer   default 0 not null,
    driverid          integer   default 0 not null,
    points            float default 0 not null,
    position          integer             null,
    positiontext      varchar(255)    null,
    wins              integer   default 0 not null,
    primary key (driverstandingsid)
);

drop table if exists laptimes;
create table laptimes
(
    raceid       integer          not null,
    driverid     integer          not null,
    lap          integer          not null,
    position     integer          null,
    time         varchar(255) null,
    milliseconds integer          null,
    primary key (raceid, driverid, lap)
);

drop table if exists pitstops;
create table pitstops
(
    raceid       integer          not null,
    driverid     integer          not null,
    stop         integer          not null,
    lap          integer          not null,
    time         interval         not null,
    duration     varchar(255) null,
    milliseconds integer          null,
    primary key (raceid, driverid, stop)
);

drop table if exists qualifying;
create table qualifying
(
    qualifyid     integer,
    raceid        integer default 0 not null,
    driverid      integer default 0 not null,
    constructorid integer default 0 not null,
    number        integer default 0 not null,
    position      integer           null,
    q1            varchar(255)  null,
    q2            varchar(255)  null,
    q3            varchar(255)  null,
    primary key (qualifyid)
);

drop table if exists status;
create table status
(
    statusid integer,
    status   varchar(255) default '' not null,
    primary key (statusid)
);

drop table if exists results;
create table results
(
    resultid        integer,
    raceid          integer          default 0  not null,
    driverid        integer          default 0  not null,
    constructorid   integer          default 0  not null,
    number          integer                     null,
    grid            integer          default 0  not null,
    position        integer                     null,
    positiontext    varchar(255) default '' not null,
    positionorder   integer          default 0  not null,
    points          float        default 0  not null,
    laps            integer          default 0  not null,
    time            varchar(255)            null,
    milliseconds    integer                     null,
    fastestlap      integer                     null,
    rank            integer          default 0  null,
    fastestlaptime  varchar(255)            null,
    fastestlapspeed varchar(255)            null,
    statusid        integer          default 0  not null,
    primary key (resultid)
);

drop table if exists target;
create table target
(
    targetid integer not null,
    raceid   integer not null,
    driverid integer not null,
    win      integer not null,
    primary key (targetid)
);

