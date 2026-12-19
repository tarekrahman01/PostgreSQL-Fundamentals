-- Create Table

create table players(
  player_id serial primary key,
  username varchar(255) not null unique,
  email varchar(255) not null unique,
  char_name varchar(255),
  level smallint check (level > 0),
  is_active boolean default true,
  status varchar(20) default 'active' check (status in ('active','inactive','banned')),
  balance numeric(8,2) default 0.00, 
  distance double precision default 0,
  category varchar(255) check (category in ('warrior','hero','super_hero')),
  badges text[],
  metadata jsonb
)

-- Rename Table
alter table  players_table
rename to players

-- Add Column
alter table players
add column rating smallint check(rating >=0 and rating<=5)

-- Drop Column
alter table players
drop column rating;

-- Rename Column
alter table players
rename column distance to total_distance 

-- Change Data Type  table -> colunm -> data type
alter table players
alter column level type bigint 

alter table players
alter column bank_balance type text using bank_balance::text

alter table players
alter column bank_balance type numeric(8,2) using bank_balance::numeric

-- Set Default Value
alter table players
alter column level set default 1

-- Drop Default Value
alter table players
alter column level drop default

-- Set NOT NULL Constraint
alter table players
alter column level set not null

-- Drop NOT NULL Constraint
alter table players
alter column level drop not null

-- Add UNIQUE Constraint
alter table players
add unique(char_name)
  
alter table players
add constraint character_name unique(char_name)

-- Drop UNIQUE Constraint
alter table players
drop constraint players_char_name_key

-- Add PRIMARY KEY Constraint
alter table players
add constraint primary_key_value primary key (email)

-- Drop PRIMARY KEY Constraint
alter table players
drop constraint players_pkey









