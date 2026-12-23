-- Create Player Table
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
-- Insert Player Records
INSERT INTO players (
  username, email, char_name, level, is_active, status, balance, distance, category, badges, metadata
) VALUES
  ('shadow_blade', 'alex.mercer@example.com', 'Kaelen', 45, true, 'active', 1250.50, 1420.75, 'warrior', ARRAY['first_blood', 'veteran'], '{"guild": "IronVanguard", "region": "NA", "win_rate": 0.64}'),
  ('nova_spark', 'elena.rostova@example.com', 'Lyra', 82, true, 'active', 9840.00, 5310.20, 'super_hero', ARRAY['legend', 'mvp', 'speedrunner'], '{"guild": "Starlight", "region": "EU", "win_rate": 0.78}'),
  ('iron_clad', 'marcus.vance@example.com', 'Thorin', 12, false, 'inactive', 45.25, 310.00, 'warrior', ARRAY['rookie'], '{"guild": null, "region": "NA", "last_login_days": 45}'),
  ('crimson_fox', 'mei.lin@example.com', 'Kitsune', 64, true, 'active', 4320.75, 2890.50, 'hero', ARRAY['strategist', 'sharpshooter'], '{"guild": "JadeLotus", "region": "ASIA", "win_rate": 0.71}'),
  ('toxic_viper', 'devon.kane@example.com', 'Sly', 29, false, 'banned', 0.00, 890.10, 'warrior', ARRAY[]::text[], '{"ban_reason": "exploiting", "region": "EU"}'),
  ('aether_walker', 'sora.takahashi@example.com', 'Zephyr', 99, true, 'active', 25000.00, 12450.85, 'super_hero', ARRAY['founder', 'champion', 'immortal'], '{"guild": "Celestials", "region": "ASIA", "win_rate": 0.85}'),
  ('stone_golem', 'brandon.cole@example.com', 'Bram', 5, true, 'active', 10.00, 52.40, 'warrior', ARRAY['newcomer'], '{"guild": null, "region": "NA", "tutorial_complete": true}'),
  ('valkyrie_wing', 'freya.lindqvist@example.com', 'Astrid', 53, true, 'active', 3100.40, 4120.00, 'hero', ARRAY['defender', 'team_player'], '{"guild": "NordicShield", "region": "EU", "win_rate": 0.68}'),
  ('ghost_reaper', 'carlos.mendez@example.com', 'Sombra', 37, false, 'inactive', 670.80, 1980.30, 'hero', ARRAY['stealth_master'], '{"guild": "Nightfall", "region": "SA", "last_login_days": 19}'),
  ('solar_flare', 'amara.okafor@example.com', 'Helios', 76, true, 'active', 8150.90, 6740.60, 'super_hero', ARRAY['mvp', 'heavy_hitter'], '{"guild": "Sunbreakers", "region": "EU", "win_rate": 0.74}'),
  ('frost_bite', 'liam.oconnor@example.com', 'glacier', 18, true, 'active', 230.00, 640.25, 'warrior', ARRAY['explorer'], '{"guild": "WinterWatch", "region": "EU", "win_rate": 0.51}'),
  ('cyber_monk', 'arjun.patel@example.com', 'Zenith', 61, true, 'active', 5490.15, 3910.90, 'hero', ARRAY['pacifist', 'healer'], '{"guild": "LotusOrder", "region": "ASIA", "win_rate": 0.69}'),
  ('rogue_wave', 'chloe.dubois@example.com', 'Nami', 41, false, 'banned', 120.50, 1500.00, 'hero', ARRAY['duelist'], '{"ban_reason": "toxic_behavior", "region": "EU"}'),
  ('titan_smash', 'diego.silva@example.com', 'Goliath', 88, true, 'active', 14200.60, 8920.45, 'super_hero', ARRAY['boss_slayer', 'veteran'], '{"guild": "Colossus", "region": "SA", "win_rate": 0.81}'),
  ('wanderer_99', 'hannah.abbott@example.com', NULL, 1, true, 'active', 0.00, 0.00, 'warrior', ARRAY[]::text[], '{"tutorial_complete": false, "region": "NA"}');

-- Select All Players
select * from players

-- Using Column Alias
select char_name as "Character Name" from players

-- Sort Players by Level (Descending)
select * from players
order by level desc

select * from players
order by level asc

-- Select Unique Regions (Distinct)
select Distinct metadata->>'region' as region from players

-- Filter Players Using WHERE Clause

-- Filter Using Equal (=) Operator
select * from players
where status = 'active'

-- Select Active Players


-- Filter Using OR Operator
select * from players 
where is_active = true or status='active'

-- Filter Using AND, OR and Comparison Operators
select * from players
where (level > 50 or balance > 10000 or distance > 500) and is_active=true

-- Filter Using BETWEEN Operator
select * from players
where distance between 1000 and 2000

-- Filter Using IN Operator
select * from players
where category in ('warrior')

-- Filter Using Array
select * from players
WHERE 'rookie' = any(badges)








