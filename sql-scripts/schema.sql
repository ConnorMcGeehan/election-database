\c elections

\set ON_ERROR_STOP on 

create schema if not exists election_data;
set search_path to election_data;

drop table if exists election_data.candidate cascade;
drop table if exists election_data.state cascade;
drop table if exists election_data.county cascade;
drop table if exists election_data.election cascade;
drop table if exists election_data.party cascade;
drop table if exists election_data.county_gis cascade;
drop table if exists election_data.electorate_votes_for cascade;
drop table if exists election_data.runs_as_potus cascade;
drop table if exists election_data.votes_for cascade;
drop table if exists election_data.runs_as cascade;
drop table if exists election_data.won_by cascade;
drop table if exists election_data.won_by_potus cascade;

-- Single entity tables
create table candidate (
    id integer not null,
    birth_date date,
    first_name varchar(30) not null,
    middle_name varchar(30),
    last_name varchar(30) not null,
    suffix varchar(5),
    primary key (id)
);

create table state (
    id integer not null, 
    name varchar(30) not null,
    usps varchar(2) not null,
    primary key (id)
);

create table county (
    id integer not null, 
    name varchar(50) not null,
    state_id integer not null,
    primary key (id),
    foreign key (state_id) references state(id)
);

create table election (
    id integer not null, 
    election_date date not null,
    office varchar(50) not null, 
    primary key (id)
);

create table party (
    id integer not null,
    name varchar(50) not null,
    primary key (id)
);

create table county_gis (
    year integer not null,
    county_id integer not null,
    land_area bigint not null,
    water_area bigint not null,
    geom public.geometry(multipolygon, 4269) not null,
    primary key (year, county_id)
);


-- Many-to-many tables
create table electorate_votes_for (
    state_id integer not null,
    candidate_id integer not null,
    election_id integer not null,
    num_electoral_votes integer not null,
    primary key (state_id, candidate_id, election_id),
    foreign key (state_id) references state(id),
    foreign key (candidate_id) references candidate(id),
    foreign key (election_id) references election(id)
);

create table runs_as_potus (
    president_id integer not null,
    vp_id integer not null,
    election_id integer not null,
    party_id integer not null,
    primary key (president_id, election_id),
    foreign key (president_id) references candidate(id),
    foreign key (vp_id) references candidate(id),
    foreign key (election_id) references election(id),
    foreign key (party_id) references party(id)
);

create table votes_for (
    county_id integer not null,
    election_id integer not null,
    candidate_id integer not null,
    num_votes integer not null,
    primary key (county_id, election_id, candidate_id),
    foreign key (candidate_id) references candidate(id),
    foreign key (election_id) references election(id),
    foreign key (county_id) references county(id)
);

-- For non-POTUS offices
create table runs_as (
    candidate_id integer not null,
    election_id integer not null,
    party_id integer not null,
    primary key (candidate_id, election_id),
    foreign key (candidate_id) references candidate(id), 
    foreign key (election_id) references election(id), 
    foreign key (party_id) references party(id)
);

create table won_by (
    election_id integer not null,
    candidate_id integer not null,
    primary key (election_id, candidate_id),
    foreign key (candidate_id) references candidate(id), 
    foreign key (election_id) references election(id)
);

create table won_by_potus (
    election_id integer not null,
    president_id integer not null,
    primary key (election_id, president_id),
    foreign key (president_id) references candidate(id), 
    foreign key (election_id) references election(id)
);
