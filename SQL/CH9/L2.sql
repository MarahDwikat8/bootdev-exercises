CREATE TABLE devices (
  id INTEGER PRIMARY KEY,
  mac_address TEXT,
  type TEXT,
  user_id INTEGER,
  FOREIGN KEY (user_id) REFERENCES users (id)
);