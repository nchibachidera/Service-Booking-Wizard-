INSERT INTO services
  (provider_id, name, description, duration_minutes, price, category, most_booked)
SELECT p.id, v.name, v.description, v.duration_minutes, v.price, v.category, v.most_booked
FROM (SELECT id FROM providers ORDER BY id LIMIT 1) p
CROSS JOIN (VALUES
  ('Cut & Finish', 'Consultation, precision cut, and a blow-dry finish.', 60, 78, 'Cut & Style', TRUE),
  ('Blow Dry & Style', 'Wash, style, and a light finishing polish.', 45, 46, 'Cut & Style', FALSE),
  ('Fringe Trim', 'A quick reshape between full appointments.', 15, 14, 'Cut & Style', FALSE),
  ('Full Colour', 'Single-tone colour with gloss and blow-dry.', 120, 165, 'Colour', FALSE),
  ('Balayage', 'Hand-painted lightening, toner, and finish.', 180, 240, 'Colour', FALSE),
  ('Root Touch-Up', 'Regrowth colour matched to your existing tone.', 75, 92, 'Colour', FALSE),
  ('Shine Gloss', 'Ammonia-free gloss to refresh tone and shine.', 30, 38, 'Treatments', FALSE),
  ('Bond Repair Ritual', 'Two-stage strengthening treatment with scalp massage.', 45, 64, 'Treatments', FALSE)
) AS v(name, description, duration_minutes, price, category, most_booked);

INSERT INTO working_hours (provider_id, day_of_week, start_time, end_time)
SELECT p.id, v.day_of_week, v.start_time::time, v.end_time::time
FROM (SELECT id FROM providers ORDER BY id LIMIT 1) p
CROSS JOIN (VALUES
  (1, '09:00', '17:00'),
  (2, '09:00', '17:00'),
  (3, '09:00', '17:00'),
  (4, '09:00', '17:00'),
  (5, '09:00', '17:00'),
  (6, '10:00', '15:00')
) AS v(day_of_week, start_time, end_time)
ON CONFLICT (provider_id, day_of_week) DO NOTHING;