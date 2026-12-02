-- Create schema

\set ON_ERROR_STOP on 

create schema if not exists election_data;
set search_path to election_data;

drop table if exists election_data.candidate;
drop table if exists election_data.state;
drop table if exists election_data.county;
drop table if exists election_data.election;
drop table if exists election_data.party;

-- Single entity tables
create table candidate (
    id integer not null,
    name varchar(100) not null,
    age integer,
    sex varchar(6), 
    primary key (id)
);

create table state (
    id integer not null, 
    name varchar(30) not null,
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
    year integer not null, 
    office varchar(50) not null, 
    national_winner integer not null,
    primary key (id),
    foreign key (national_winner) references candidate(id)
);

create table party (
    id integer not null,
    name varchar(50) not null 
    primary key (id)
);

-- Many-to-many tables
create table contains (
    state_id integer not null, 
    county_id integer not null,
    primary key (state_id, county_id),
    foreign key (state_id) references state(id),
    foreign key (county_id) references county(id)
);

create table borders (
    c1_id integer not null,
    c2_id integer not null,
    primary key (c1_id, c2_id),
    foreign key (c1_id) references county(id),
    foreign key (c2_id) references county(id)
);

-- Should this be combined with the election table??
create table election_winner (
    election_id integer not null, 
    candidate_id integer not null, 
    national_total_votes integer not null,
    national_vote_percentage numeric(6,3) not null,
    electoral_votes integer not null,
    electoral_votes_percentage numeric(6,3),
    primary key (election_id),
    foreign key (election_id) references election(id),
    foreign key (candidate_id) references candidate(id)
);

-- Allows candidate to change party 
-- TODO: Add election data, ternary relation
create table runs_as (
    candidate_id integer not null,
    party_id integer not null,
    year integer not null,
    primary key (candidate_id, year),
    foreign key (candidate_id) references candidate(id), 
    foreign key (party_id) references party(id)
);






