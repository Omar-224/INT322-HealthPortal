-- data.sql : test records for health_portal_db
-- Test passwords (only the hashes are stored):
--   patients  raheem, rahman, yaser, sara -> Patient@123
--   staff     dr.fatima, nurse.omar       -> Staff@123
USE health_portal_db;

INSERT INTO users (username, password_hash, full_name, role) VALUES
 ('raheem',     'sha256$10000$aDXlrnORrxkx4zYeHT6A4g==$xpsWUYC8ZDsTq8BFvECwms0aOeuNJapi2NsgIQxZMq0=', 'Abdulraheem Elyasir',  'PATIENT'),
 ('rahman',     'sha256$10000$jjrca//UlGUZm/lyZIw05g==$c0Ykvx/jpvSKPiGQLzRAowdMV5Sf+Jncs9oryfZXJR4=', 'Abdulrahman Bashir',   'PATIENT'),
 ('yaser',      'sha256$10000$yacfHvpjiVx6al9AGJk1GQ==$Wix2M+etg8LebciA862yhZaPpCJ7O/uvTQsIux6KQJw=', 'Yaser Mohammed',       'PATIENT'),
 ('sara',       'sha256$10000$jMyFgqg1lZv/6SZxD3W11Q==$FtzYvBGP3MDzBV+8mUtcbsoZ7Iz655nQuPKNaZsAriI=', 'Sara Khalid',          'PATIENT'),
 ('dr.fatima',  'sha256$10000$aLBOBHidBiM65EUrX+k+Hg==$CcdfFOrr3blwhTEMqTDW36eWwpxblX2wCJye7Q++xog=', 'Dr. Fatima Al Hammadi', 'STAFF'),
 ('nurse.omar', 'sha256$10000$ri0X63eQPBI4JGN9uJ8yeg==$yTa2ZGziPBJiHwavueQ+V1ABEkn8zACCqc1BQg1B0qc=', 'Nurse Omar Saeed',     'STAFF');

INSERT INTO appointments (patient_username, department, appointment_date, symptoms, status) VALUES
 ('raheem', 'GENERAL_MEDICINE', '2026-11-10 09:30:00', 'Fever and sore throat for two days',         'COMPLETED'),
 ('raheem', 'DENTAL',           '2026-12-03 11:00:00', 'Pain in a lower molar when eating',          'CONFIRMED'),
 ('rahman', 'OPHTHALMOLOGY',    '2026-12-05 10:15:00', 'Blurry vision and eye strain after study',   'PENDING'),
 ('rahman', 'GENERAL_MEDICINE', '2026-11-18 13:00:00', 'Seasonal allergy and sneezing',              'COMPLETED'),
 ('yaser',  'PHYSIOTHERAPY',    '2026-12-08 14:30:00', 'Lower back pain after football practice',    'PENDING'),
 ('sara',   'DERMATOLOGY',      '2026-12-02 12:00:00', 'Skin rash on both arms',                     'CONFIRMED');
