SELECT * FROM transactions  WHERE recipient_id  IS NULL;
--OR
SELECT * FROM transactions  WHERE sender_id   IS NULL;
--------------------------------------------------------