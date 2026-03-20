CREATE TABLE players (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100),
  nickname VARCHAR(100)
);

CREATE TABLE tournaments (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100),
  date TIMESTAMP
);

CREATE TABLE teams (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100),
  tournament_id INT,
  FOREIGN KEY (tournament_id) REFERENCES tournaments(id)
);

CREATE TABLE matches (
  id SERIAL PRIMARY KEY,
  tournament_id INT,
  match_date TIMESTAMP,
  result VARCHAR(100),
  FOREIGN KEY (tournament_id) REFERENCES tournaments(id)
);

CREATE TABLE team_players (
  id SERIAL PRIMARY KEY,
  team_id INT,
  player_id INT,
  FOREIGN KEY (team_id) REFERENCES teams(id),
  FOREIGN KEY (player_id) REFERENCES players(id)
);