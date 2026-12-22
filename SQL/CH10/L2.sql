SELECT
  users.name,
  users.age,
  countries.name AS country_name
FROM users
INNER JOIN countries ON users.country_code = countries.country_code
ORDER BY country_name ASC;