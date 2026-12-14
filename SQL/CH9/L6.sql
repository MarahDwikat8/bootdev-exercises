CREATE TABLE users (id INTEGER PRIMARY KEY, name TEXT NOT NULL);

CREATE TABLE countries (id INTEGER PRIMARY KEY, country_code TEXT, name TEXT);

CREATE TABLE users_countries (
  country_id INTEGER NOT NULL,
  user_id INTEGER NOT NULL,
  PRIMARY KEY (country_id, user_id),
  FOREIGN KEY (country_id) REFERENCES countries (id),
  FOREIGN KEY (user_id) REFERENCES users (id)
);