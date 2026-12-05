-- =============================================================================
-- import_election_data.sql
--
-- Loads the cleaned CSVs in 1NF/ into the election_data schema.
-- (raw-data/ is NOT used.)
--
-- Run order:
--   1. psql -f sql-scripts/schema.sql
--   2. psql -f sql-scripts/import_election_data.sql     <- this file
--
-- IMPORTANT: run it from the REPO ROOT. The \copy paths below are relative to
-- the directory psql was started in.
--
-- Safe to re-run: it empties the election tables (not county_gis) first.
--
-- What gets filled:  state, county, election, candidate, party,
--                    votes_for, runs_as_potus
-- What stays empty:  electorate_votes_for, runs_as, won_by  (no source data)
-- =============================================================================

\c elections
\set ON_ERROR_STOP on
set search_path to election_data, public;

-- -----------------------------------------------------------------------------
-- 1. Staging tables (everything as text so one bad value can't abort a load)
-- -----------------------------------------------------------------------------
create temp table stg_state (name text, id integer, abbreviation text);

-- 7-column files: state, year, county, office, party, candidate, votes
create temp table stg7 (state text, year text, county text, office text,
                        party text, candidate text, votes text, src text);

-- 5-column files (no header, no party/office): state, year, county, candidate, votes
create temp table stg5 (state text, year text, county text,
                        candidate text, votes text, src text);

\copy stg_state from '1NF/state.csv' with (format csv, header true)

-- 7-column files (with header row)
\copy stg7 (state, year, county, office, party, candidate, votes) from '1NF/2004_ohio.csv' with (format csv, header true)
update stg7 set src = '2004_ohio.csv' where src is null;
\copy stg7 (state, year, county, office, party, candidate, votes) from '1NF/2004_Pennsylvania.csv' with (format csv, header true)
update stg7 set src = '2004_Pennsylvania.csv' where src is null;
\copy stg7 (state, year, county, office, party, candidate, votes) from '1NF/2004_West_Virginia.csv' with (format csv, header true)
update stg7 set src = '2004_West_Virginia.csv' where src is null;
\copy stg7 (state, year, county, office, party, candidate, votes) from '1NF/2008-West-Virginia.csv' with (format csv, header true)
update stg7 set src = '2008-West-Virginia.csv' where src is null;
\copy stg7 (state, year, county, office, party, candidate, votes) from '1NF/2008_Ohio.csv' with (format csv, header true)
update stg7 set src = '2008_Ohio.csv' where src is null;
\copy stg7 (state, year, county, office, party, candidate, votes) from '1NF/2008_Pennsylvania.csv' with (format csv, header true)
update stg7 set src = '2008_Pennsylvania.csv' where src is null;
\copy stg7 (state, year, county, office, party, candidate, votes) from '1NF/2012-West-Virginia.csv' with (format csv, header true)
update stg7 set src = '2012-West-Virginia.csv' where src is null;
\copy stg7 (state, year, county, office, party, candidate, votes) from '1NF/2012_Ohio.csv' with (format csv, header true)
update stg7 set src = '2012_Ohio.csv' where src is null;
\copy stg7 (state, year, county, office, party, candidate, votes) from '1NF/2012_Pennsylvania.csv' with (format csv, header true)
update stg7 set src = '2012_Pennsylvania.csv' where src is null;
\copy stg7 (state, year, county, office, party, candidate, votes) from '1NF/2016_Ohio.csv' with (format csv, header true)
update stg7 set src = '2016_Ohio.csv' where src is null;
\copy stg7 (state, year, county, office, party, candidate, votes) from '1NF/2016_Pennsylvania.csv' with (format csv, header true)
update stg7 set src = '2016_Pennsylvania.csv' where src is null;
\copy stg7 (state, year, county, office, party, candidate, votes) from '1NF/2016_West_Virginia.csv' with (format csv, header true)
update stg7 set src = '2016_West_Virginia.csv' where src is null;
\copy stg7 (state, year, county, office, party, candidate, votes) from '1NF/2020_ohio.csv' with (format csv, header true)
update stg7 set src = '2020_ohio.csv' where src is null;
\copy stg7 (state, year, county, office, party, candidate, votes) from '1NF/2020_Pennsylvania.csv' with (format csv, header true)
update stg7 set src = '2020_Pennsylvania.csv' where src is null;
\copy stg7 (state, year, county, office, party, candidate, votes) from '1NF/2020_West_Virginia.csv' with (format csv, header true)
update stg7 set src = '2020_West_Virginia.csv' where src is null;
\copy stg7 (state, year, county, office, party, candidate, votes) from '1NF/2024_ohio.csv' with (format csv, header true)
update stg7 set src = '2024_ohio.csv' where src is null;
\copy stg7 (state, year, county, office, party, candidate, votes) from '1NF/2024_Pennsylvania.csv' with (format csv, header true)
update stg7 set src = '2024_Pennsylvania.csv' where src is null;
\copy stg7 (state, year, county, office, party, candidate, votes) from '1NF/2024_West_Virginia.csv' with (format csv, header true)
update stg7 set src = '2024_West_Virginia.csv' where src is null;

-- 5-column files (no header row): Kentucky, Maryland, Virginia
\copy stg5 (state, year, county, candidate, votes) from '1NF/2004-kentucky.csv' with (format csv, header false)
update stg5 set src = '2004-kentucky.csv' where src is null;
\copy stg5 (state, year, county, candidate, votes) from '1NF/2004-maryland.csv' with (format csv, header false)
update stg5 set src = '2004-maryland.csv' where src is null;
\copy stg5 (state, year, county, candidate, votes) from '1NF/2004-virginia.csv' with (format csv, header false)
update stg5 set src = '2004-virginia.csv' where src is null;
\copy stg5 (state, year, county, candidate, votes) from '1NF/2008-kentucky.csv' with (format csv, header false)
update stg5 set src = '2008-kentucky.csv' where src is null;
\copy stg5 (state, year, county, candidate, votes) from '1NF/2008-maryland.csv' with (format csv, header false)
update stg5 set src = '2008-maryland.csv' where src is null;
\copy stg5 (state, year, county, candidate, votes) from '1NF/2008-virginia.csv' with (format csv, header false)
update stg5 set src = '2008-virginia.csv' where src is null;
\copy stg5 (state, year, county, candidate, votes) from '1NF/2012-kentucky.csv' with (format csv, header false)
update stg5 set src = '2012-kentucky.csv' where src is null;
\copy stg5 (state, year, county, candidate, votes) from '1NF/2012-maryland.csv' with (format csv, header false)
update stg5 set src = '2012-maryland.csv' where src is null;
\copy stg5 (state, year, county, candidate, votes) from '1NF/2012-virginia.csv' with (format csv, header false)
update stg5 set src = '2012-virginia.csv' where src is null;
\copy stg5 (state, year, county, candidate, votes) from '1NF/2016-kentucky.csv' with (format csv, header false)
update stg5 set src = '2016-kentucky.csv' where src is null;
\copy stg5 (state, year, county, candidate, votes) from '1NF/2016-maryland.csv' with (format csv, header false)
update stg5 set src = '2016-maryland.csv' where src is null;
\copy stg5 (state, year, county, candidate, votes) from '1NF/2016-virginia.csv' with (format csv, header false)
update stg5 set src = '2016-virginia.csv' where src is null;
\copy stg5 (state, year, county, candidate, votes) from '1NF/2020-kentucky.csv' with (format csv, header false)
update stg5 set src = '2020-kentucky.csv' where src is null;
\copy stg5 (state, year, county, candidate, votes) from '1NF/2020-maryland.csv' with (format csv, header false)
update stg5 set src = '2020-maryland.csv' where src is null;
\copy stg5 (state, year, county, candidate, votes) from '1NF/2020-virginia.csv' with (format csv, header false)
update stg5 set src = '2020-virginia.csv' where src is null;
\copy stg5 (state, year, county, candidate, votes) from '1NF/2024-kentucky.csv' with (format csv, header false)
update stg5 set src = '2024-kentucky.csv' where src is null;
\copy stg5 (state, year, county, candidate, votes) from '1NF/2024-maryland.csv' with (format csv, header false)
update stg5 set src = '2024-maryland.csv' where src is null;
\copy stg5 (state, year, county, candidate, votes) from '1NF/2024-virginia.csv' with (format csv, header false)
update stg5 set src = '2024-virginia.csv' where src is null;

-- -----------------------------------------------------------------------------
-- 2. Cleanup rules. Edit these lookup tables to change how the data is cleaned.
-- -----------------------------------------------------------------------------

-- 2a. Party spellings -> one name each. Anything not listed becomes "no party".
create temp table party_map (raw text primary key, party text not null);
insert into party_map values
  ('DEM','Democratic'),('D','Democratic'),('DEMOCRAT','Democratic'),('DEMOCRATIC','Democratic'),
  ('REP','Republican'),('R','Republican'),('REPUBLICAN','Republican'),
  ('LIB','Libertarian'),('LBN','Libertarian'),('LBT','Libertarian'),('LIBERTARIAN','Libertarian'),
  ('GRN','Green'),('GRE','Green'),('GNP','Green'),('GREEN','Green'),
  ('CNST','Constitution'),('CON','Constitution'),('CST','Constitution'),('C','Constitution'),
  ('CONSTITUTION','Constitution'),
  ('MTN','Mountain'),('MT','Mountain'),('M','Mountain'),('MOUNTAIN','Mountain'),
  ('IND','Independent'),('INDEPENDENT','Independent'),
  ('NON','Non-Partisan'),('NON-PARTISAN','Non-Partisan'),
  ('SOCIALIST','Socialist');

-- 2b. Candidate name fixes (lowercase). state/year NULL = applies everywhere.
create temp table cand_fix (raw text, fixed text, state text, year integer);
insert into cand_fix values
  -- Virginia 2004 lists the VICE-presidential names; map them to the top of the ticket
  ('cheney',   'bush',      'Virginia', 2004),
  ('edwards',  'kerry',     'Virginia', 2004),
  ('campagna', 'badnarik',  'Virginia', 2004),
  ('baldwin',  'peroutka',  'Virginia', 2004),
  -- Maryland 2004 lists the running mates' first names; totals match Nader (11,854)
  -- and Badnarik (6,094)
  ('peter',    'nader',     'Maryland', 2004),
  ('richard',  'badnarik',  'Maryland', 2004),
  -- name split on a space
  ('de',       'de la fuente', 'Kentucky', 2016),
  -- same candidate (Claudia De la Cruz), three spellings
  ('cruz',     'de la cruz', null, 2024),
  ('delacruz', 'de la cruz', null, 2024),
  ('write0ins','write-ins',  null, null);

-- 2c. Different people who share a last name. Without first names we cannot tell
--     people apart automatically, so list known collisions here:
--     last name (lowercase), first/last year it applies to, and a unique key.
create temp table person_split (name text, year_from integer, year_to integer, person_key text);
insert into person_split values
  ('harris',  2000, 2008, 'harris-2004'),   -- 2004 Ohio Harris is not Kamala Harris
  ('west',    2020, 2020, 'west-2020'),     -- Kanye West (2020) vs Cornel West (2024)
  ('kennedy', 2000, 2008, 'kennedy-2004');  -- 2004 WV write-in vs R.F.K. Jr. (2024)

-- 2d. Capitalisation exceptions (everything else is initcap'd).
create temp table name_case (name text primary key, display text);
insert into name_case values
  ('mccain','McCain'),('mckinney','McKinney'),('mcmullin','McMullin'),
  ('de la fuente','De La Fuente'),('de la cruz','De la Cruz');

-- 2e. Party to record for a candidate in a given year when the CSVs disagree or
--     are misleading (e.g. WV runs Greens under the "Mountain" label).
create temp table party_override (person_key text, year integer, party text);
insert into party_override values
  ('hawkins', 2020, 'Green');

-- 2f. Rows that are not candidates at all.
create temp table not_a_candidate (name text primary key);
insert into not_a_candidate values
  ('write-in'),('write-ins'),('write0ins'),('write-in totals'),('totals'),('votes'),
  ('vice-president'),('undervotes'),('overvotes'),('blank'),('assigned'),
  ('scatter'),('scattered'),('invalid'),('junk');

-- 2g. Pennsylvania 2024 is PRECINCT-level data containing hundreds of joke
--     write-ins and the running mates. Only keep rows with a ballot-party code,
--     and drop the running mates (their votes are already the ticket's).
create temp table pa24_running_mates (name text primary key);
insert into pa24_running_mates values ('vance'),('walz'),('maat'),('ware'),('ter');

-- 2h. Presidential election dates (first Tuesday after the first Monday in Nov.)
create temp table election_dates (year integer primary key, election_date date not null);
insert into election_dates values
  (2004,'2004-11-02'),(2008,'2008-11-04'),(2012,'2012-11-06'),
  (2016,'2016-11-08'),(2020,'2020-11-03'),(2024,'2024-11-05');

-- 2i. County spelling fixes (key = lowercase source spelling, value = corrected name).
create temp table county_fix (raw text primary key, fixed text not null);
insert into county_fix values
  ('saint mary''s county', 'St. Mary''s County'),
  ('glimer',               'Gilmer');            -- typo in the West Virginia 2012 file

-- 2j. The state.csv abbreviations for MD and KY are wrong ("MR", "KT").
create temp table usps_fix (id integer primary key, usps text not null);
insert into usps_fix values (24,'MD'),(21,'KY');

-- -----------------------------------------------------------------------------
-- 3. Combine both file shapes into one cleaned staging table
-- -----------------------------------------------------------------------------
create temp table stg_all as
select src, trim(state) as state, trim(year) as year_txt, trim(county) as county_raw,
       coalesce(nullif(trim(office), ''), 'President') as office,
       nullif(trim(party), '') as party_raw,
       lower(trim(candidate)) as cand_raw, trim(votes) as votes_txt
from stg7
union all
select src, trim(state), trim(year), trim(county), 'President', null,
       lower(trim(candidate)), trim(votes)
from stg5;

create temp table stg_rows as
select a.*,
       a.year_txt::integer as year,
       coalesce(cf.fixed, a.county_raw) as county_name,
       lower(coalesce(cf.fixed, a.county_raw)) as county_key,
       coalesce(f.fixed, a.cand_raw) as cand,
       pm.party,
       case
         when a.votes_txt !~ '^[0-9]+$'                                  then 'non-numeric vote count'
         when lower(a.county_raw) in ('totals', 'statewide')              then 'statewide total row (not a county)'
         when a.cand_raw in (select name from not_a_candidate)            then 'not a candidate (write-ins, totals, etc.)'
         when a.state = 'Pennsylvania' and a.year_txt = '2024'
              and (upper(coalesce(a.party_raw,'')) not in ('DEM','REP','LIB','GRN','GRE','GNP')
                   or a.cand_raw in (select name from pa24_running_mates)) then 'PA 2024 junk write-in / running mate'
       end as reject_reason
from stg_all a
left join county_fix cf on cf.raw = lower(a.county_raw)
left join cand_fix f    on f.raw = a.cand_raw
                       and (f.state is null or f.state = a.state)
                       and (f.year  is null or f.year  = a.year_txt::integer)
left join party_map pm  on pm.raw = upper(a.party_raw);

create temp table stg_good as
select r.*, coalesce(ps.person_key, r.cand) as person_key
from stg_rows r
left join person_split ps on ps.name = r.cand and r.year between ps.year_from and ps.year_to
where r.reject_reason is null;

-- -----------------------------------------------------------------------------
-- 4. Load the real tables
-- -----------------------------------------------------------------------------
begin;

-- state (ids are FIPS codes from state.csv)
insert into state (id, name, usps)
select s.id, s.name, coalesce(u.usps, s.abbreviation)
from stg_state s left join usps_fix u on u.id = s.id;

-- party
insert into party (id, name)
select row_number() over (order by name), name
from (select distinct party as name from stg_good where party is not null) p;

-- election (one presidential election per year; ids 1..n by date)
insert into election (id, election_date, office)
select row_number() over (order by d.election_date), d.election_date, 'President'
from election_dates d
where d.year in (select year from stg_good);

-- county (ids are simple sequence numbers; display name = most common spelling)
insert into county (id, name, state_id)
select row_number() over (order by st.id, c.county_key), c.display_name, st.id
from (
  select state, county_key, display_name from (
    select state, county_key, county_name as display_name,
           row_number() over (partition by state, county_key
                              order by count(*) desc, county_name) as rn
    from stg_good group by state, county_key, county_name
  ) x where rn = 1
) c
join state st on st.name = c.state;

-- candidate (last name only; no first names in the data)
insert into candidate (id, last_name)
select row_number() over (order by person_key),
       left(coalesce(nc.display, initcap(base_name)), 30)
from (select person_key, min(cand) as base_name from stg_good group by person_key) p
left join name_case nc on nc.name = p.base_name;

-- votes_for (precinct-level rows are summed to county level)
insert into votes_for (county_id, election_id, candidate_id, num_votes)
select c.id, e.id, cand.id, sum(g.votes_txt::bigint)
from stg_good g
join state st          on st.name = g.state
join county c          on c.state_id = st.id
                      and lower(c.name) = g.county_key
join election_dates ed on ed.year = g.year
join election e        on e.election_date = ed.election_date
join (select row_number() over (order by person_key) as id, person_key
      from (select distinct person_key from stg_good) k) cand
                       on cand.person_key = g.person_key
group by c.id, e.id, cand.id;

-- runs_as_potus: one party per candidate per election.
--   Party comes from whichever files have party codes (KY/MD/VA don't), using the
--   most common specific party; "Independent"/"Non-Partisan" only as a fallback.
insert into runs_as_potus (president_id, vp_id, election_id, party_id)
select cand.id, null, e.id, p.id
from (
  select person_key, year, party from (
    select person_key, year, party,
           row_number() over (partition by person_key, year
                              order by (party in ('Independent','Non-Partisan')), count(*) desc, party) as rn
    from stg_good where party is not null
    group by person_key, year, party
  ) z where rn = 1
) best
left join party_override po on po.person_key = best.person_key and po.year = best.year
join party p               on p.name = coalesce(po.party, best.party)
join election_dates ed     on ed.year = best.year
join election e            on e.election_date = ed.election_date
join (select row_number() over (order by person_key) as id, person_key
      from (select distinct person_key from stg_good) k) cand
                           on cand.person_key = best.person_key;

commit;

-- -----------------------------------------------------------------------------
-- 5. Report
-- -----------------------------------------------------------------------------
\echo
\echo '=== Rows loaded per table ==='
select 'state' as tbl, count(*) from state
union all select 'county', count(*) from county
union all select 'election', count(*) from election
union all select 'candidate', count(*) from candidate
union all select 'party', count(*) from party
union all select 'votes_for', count(*) from votes_for
union all select 'runs_as_potus', count(*) from runs_as_potus;

\echo
\echo '=== CSV rows skipped, by reason ==='
select coalesce(reject_reason, '(kept)') as reason, count(*) as csv_rows
from stg_rows group by 1 order by 2 desc;

\echo
\echo '=== Counties loaded per state per year (compare to the real number of counties) ==='
select s.name as state, e.election_date, count(distinct v.county_id) as counties
from votes_for v join county c on c.id = v.county_id
join state s on s.id = c.state_id join election e on e.id = v.election_id
group by 1, 2 order by 1, 2;

\echo
\echo '=== Candidates with no known party (no runs_as_potus row) ==='
select cand.last_name, e.election_date
from (select distinct candidate_id, election_id from votes_for) v
join candidate cand on cand.id = v.candidate_id
join election e on e.id = v.election_id
left join runs_as_potus r on r.president_id = v.candidate_id and r.election_id = v.election_id
where r.president_id is null
order by e.election_date, cand.last_name;

\echo
\echo '=== Last names appearing in non-adjacent elections (possible different people merged; fix in 2c) ==='
select last_name, array_agg(yr order by yr) as years
from (
  select cand.id, cand.last_name, extract(year from e.election_date)::int as yr
  from votes_for v join candidate cand on cand.id = v.candidate_id join election e on e.id = v.election_id
  group by cand.id, cand.last_name, e.election_date
) y
group by id, last_name
having max(yr) - min(yr) > 4 * (count(*) - 1)
order by 1;
