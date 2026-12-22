CREATE TABLE users (id INTEGER PRIMARY KEY, name TEXT NOT NULL, age INTEGER NOT NULL);

CREATE TABLE companies (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  num_employees INTEGER NOT NULL,
  revenue REAL
);

CREATE TABLE users_companies (
  user_id INTEGER NOT NULL,
  company_id INTEGER NOT NULL,
  PRIMARY KEY (user_id, company_id)
);