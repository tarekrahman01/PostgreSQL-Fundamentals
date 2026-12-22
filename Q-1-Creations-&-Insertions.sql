-- Create Database
create database gta6;
 
-- Drop Database
drop database gta6;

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

-- Insert Single Record
insert into players(player_id,username,email,char_name,level,category,badges,metadata) values
(1,'murad bhai','murad@gmail.com','jason',1,'warrior',array['bronze'],'{"region" : "asia"}');

-- Insert Multiple Records
insert into players(player_id,username,email,char_name,level,category,badges,metadata) values
(2,'murad bhai2','murad2@gmail.com','jason',1,'warrior',array['bronze'],'{"region" : "asia"}'),
  (3,'murad bhai3','murad3@gmail.com','jason',1,'warrior',array['bronze'],'{"region" : "asia"}')
  ;

-- Insert Record Using Default Auto Increment ID
insert into players(username,email,char_name,level,category,badges,metadata) values
('murad bhai4','murad4@gmail.com','jason',1,'warrior',array['bronze'],'{"region" : "asia"}'),
  ('murad bhai5','murad5@gmail.com','jason',1,'warrior',array['bronze'],'{"region" : "asia"}')
  ;

-- View All Records
select * from players;

-- Delete Table
drop table players