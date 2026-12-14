SELECT
  ROUNF(AVG(age)) AS round_age 
FROM
  users
WHERE
  country_code = 'US';
