-- Extra demo catalogue so search, category filters and every status tab have data. Run after dev-seed.sql;
-- idempotent (fixed ids 209-238, ON CONFLICT DO NOTHING). Mirrors moreCatalogue in frontend/src/lib/mock/seed.ts.
-- Search finds these by title, category and description, e.g. "vintage", "silver", "leather", "guitar".

BEGIN;

INSERT INTO auction.auctions (
  id, seller_id, title, description, category, starting_price, reserve_price, currency, state,
  opens_at, closes_at, original_closes_at, guard_interval_seconds, extension_seconds, max_extensions
) VALUES
  ('00000000-0000-4000-8000-000000000209', '00000000-0000-4000-8000-000000000002', 'Instant film camera, 1980s', 'Synthetic demo listing. Folding instant camera in working order, new battery pack fitted. Great for collectors.', 'cameras',
   4500.00, NULL, 'INR', 'OPEN', now() + interval '-180 minutes', now() + interval '300 minutes', now() + interval '300 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000210', '00000000-0000-4000-8000-000000000002', 'Medium format twin-lens reflex', 'Synthetic demo listing. Twin-lens reflex with waist-level finder, clean glass, recent shutter service.', 'cameras',
   22000.00, 28000.00, 'INR', 'OPEN', now() + interval '-180 minutes', now() + interval '3000 minutes', now() + interval '3000 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000211', '00000000-0000-4000-8000-000000000002', 'Pocket 35mm point-and-shoot', 'Synthetic demo listing. Compact film camera with sharp prime lens and flash. Tested with one roll.', 'cameras',
   3000.00, NULL, 'INR', 'SCHEDULED', now() + interval '90 minutes', now() + interval '4410 minutes', now() + interval '4410 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000212', '00000000-0000-4000-8000-000000000002', 'Vintage cine camera, 8 mm', 'Synthetic demo listing. Wind-up cine camera with leather case. Display piece, lens is clear.', 'cameras',
   6000.00, NULL, 'INR', 'CLOSED', now() + interval '-5760 minutes', now() + interval '-1440 minutes', now() + interval '-1440 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000213', '00000000-0000-4000-8000-000000000002', 'Hand-wound dress watch, steel', 'Synthetic demo listing. Slim 36 mm case, silver dial, leather strap. Keeps good time, serviced this year.', 'watches',
   18000.00, 22000.00, 'INR', 'OPEN', now() + interval '-180 minutes', now() + interval '210 minutes', now() + interval '210 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000214', '00000000-0000-4000-8000-000000000002', 'Quartz field watch, canvas strap', 'Synthetic demo listing. Rugged 40 mm field watch with luminous hands and a spare strap. Barely worn.', 'watches',
   3500.00, NULL, 'INR', 'OPEN', now() + interval '-180 minutes', now() + interval '2880 minutes', now() + interval '2880 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000215', '00000000-0000-4000-8000-000000000002', 'Pocket watch with chain', 'Synthetic demo listing. Silver-plated open-face pocket watch with a fob chain. Winds and runs.', 'watches',
   8000.00, 10000.00, 'INR', 'SCHEDULED', now() + interval '240 minutes', now() + interval '4560 minutes', now() + interval '4560 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000216', '00000000-0000-4000-8000-000000000002', 'Chronograph with leather strap', 'Synthetic demo listing. Two-register chronograph, steel case, box included. Light wear on the clasp.', 'watches',
   12000.00, NULL, 'INR', 'CLOSED', now() + interval '-5760 minutes', now() + interval '-1440 minutes', now() + interval '-1440 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000217', '00000000-0000-4000-8000-000000000002', 'Gold-plated hoop earrings', 'Synthetic demo listing. Polished hoops with secure clasps. Lightweight and hallmarked, in a gift box.', 'jewelry',
   1200.00, NULL, 'INR', 'OPEN', now() + interval '-180 minutes', now() + interval '40 minutes', now() + interval '40 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000218', '00000000-0000-4000-8000-000000000002', 'Turquoise silver ring, size 8', 'Synthetic demo listing. Handmade ring with a natural turquoise stone set in sterling silver.', 'jewelry',
   1800.00, NULL, 'INR', 'OPEN', now() + interval '-180 minutes', now() + interval '1740 minutes', now() + interval '1740 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000219', '00000000-0000-4000-8000-000000000002', 'Pearl strand necklace, 18 inch', 'Synthetic demo listing. Freshwater pearls with a silver clasp, knotted between each pearl.', 'jewelry',
   4000.00, 5000.00, 'INR', 'SCHEDULED', now() + interval '180 minutes', now() + interval '4500 minutes', now() + interval '4500 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000220', '00000000-0000-4000-8000-000000000002', 'Vintage brooch, enamel flower', 'Synthetic demo listing. Enamel flower brooch with a secure pin back. Cheerful colors, no chips.', 'jewelry',
   900.00, NULL, 'INR', 'CLOSED', now() + interval '-5760 minutes', now() + interval '-1440 minutes', now() + interval '-1440 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000221', '00000000-0000-4000-8000-000000000002', 'Acoustic guitar, spruce top', 'Synthetic demo listing. Dreadnought guitar with a spruce top and mahogany back. New strings, gig bag included.', 'music',
   15000.00, 18000.00, 'INR', 'OPEN', now() + interval '-180 minutes', now() + interval '360 minutes', now() + interval '360 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000222', '00000000-0000-4000-8000-000000000002', 'Vinyl record collection, 40 LPs', 'Synthetic demo listing. Jazz and soul LPs in clean sleeves, played on a good deck. Sold as one lot.', 'music',
   7000.00, NULL, 'INR', 'OPEN', now() + interval '-180 minutes', now() + interval '1530 minutes', now() + interval '1530 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000223', '00000000-0000-4000-8000-000000000002', 'Studio headphones, closed back', 'Synthetic demo listing. Over-ear monitoring headphones with a coiled cable and spare pads.', 'music',
   3500.00, NULL, 'INR', 'SCHEDULED', now() + interval '2880 minutes', now() + interval '7200 minutes', now() + interval '7200 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000224', '00000000-0000-4000-8000-000000000002', 'Brass trumpet with case', 'Synthetic demo listing. Student trumpet, valves oiled, includes mouthpiece and hard case.', 'music',
   8000.00, NULL, 'INR', 'CLOSED', now() + interval '-5760 minutes', now() + interval '-1440 minutes', now() + interval '-1440 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000225', '00000000-0000-4000-8000-000000000002', 'Teak writing desk, two drawers', 'Synthetic demo listing. Mid-century desk with tapered legs and two dovetailed drawers. Oiled finish.', 'furniture',
   25000.00, 32000.00, 'INR', 'OPEN', now() + interval '-180 minutes', now() + interval '3280 minutes', now() + interval '3280 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000226', '00000000-0000-4000-8000-000000000002', 'Rattan bookshelf, five shelves', 'Synthetic demo listing. Tall bookshelf with a sturdy rattan weave, ideal for a reading corner.', 'furniture',
   9000.00, NULL, 'INR', 'OPEN', now() + interval '-180 minutes', now() + interval '420 minutes', now() + interval '420 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000227', '00000000-0000-4000-8000-000000000002', 'Leather armchair, cognac', 'Synthetic demo listing. Deep-seated armchair in soft cognac leather, minor patina on the arms.', 'furniture',
   18000.00, 24000.00, 'INR', 'SCHEDULED', now() + interval '300 minutes', now() + interval '4620 minutes', now() + interval '4620 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000228', '00000000-0000-4000-8000-000000000002', 'Wooden bar stool pair', 'Synthetic demo listing. Two oak bar stools with footrests. Solid, no wobble.', 'furniture',
   4000.00, NULL, 'INR', 'CLOSED', now() + interval '-5760 minutes', now() + interval '-1440 minutes', now() + interval '-1440 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000229', '00000000-0000-4000-8000-000000000002', 'Illustrated atlas, 1960s edition', 'Synthetic demo listing. Large-format atlas with fold-out maps. Spine is firm, maps are bright.', 'books',
   3000.00, NULL, 'INR', 'OPEN', now() + interval '-180 minutes', now() + interval '720 minutes', now() + interval '720 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000230', '00000000-0000-4000-8000-000000000002', 'Poetry collection, signed copy', 'Synthetic demo listing. Hardcover poetry collection signed by the author, with dust jacket.', 'books',
   2500.00, 3000.00, 'INR', 'OPEN', now() + interval '-180 minutes', now() + interval '2880 minutes', now() + interval '2880 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000231', '00000000-0000-4000-8000-000000000002', 'Cookbook set, regional cuisines', 'Synthetic demo listing. Six hardcover cookbooks with photographs, lightly used.', 'books',
   2000.00, NULL, 'INR', 'CLOSED', now() + interval '-5760 minutes', now() + interval '-1440 minutes', now() + interval '-1440 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000232', '00000000-0000-4000-8000-000000000002', 'Oil painting, harbour at dusk', 'Synthetic demo listing. Original oil on canvas, 50 x 70 cm, signed bottom right. Ready to hang.', 'art',
   12000.00, 15000.00, 'INR', 'OPEN', now() + interval '-180 minutes', now() + interval '1680 minutes', now() + interval '1680 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000233', '00000000-0000-4000-8000-000000000002', 'Linocut print, edition of 30', 'Synthetic demo listing. Hand-pulled linocut, numbered and signed, on cream paper. Unframed.', 'art',
   1500.00, NULL, 'INR', 'OPEN', now() + interval '-180 minutes', now() + interval '480 minutes', now() + interval '480 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000234', '00000000-0000-4000-8000-000000000002', 'Bronze bird sculpture', 'Synthetic demo listing. Small cast bronze of a heron on a marble base, about 25 cm tall.', 'art',
   9000.00, 11000.00, 'INR', 'SCHEDULED', now() + interval '1440 minutes', now() + interval '5760 minutes', now() + interval '5760 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000235', '00000000-0000-4000-8000-000000000002', 'Portable record player, bluetooth', 'Synthetic demo listing. Suitcase turntable with built-in speakers and bluetooth, tested.', 'electronics',
   4500.00, NULL, 'INR', 'OPEN', now() + interval '-180 minutes', now() + interval '255 minutes', now() + interval '255 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000236', '00000000-0000-4000-8000-000000000002', 'Mechanical keyboard, tenkeyless', 'Synthetic demo listing. Hot-swap board with tactile switches and PBT keycaps. Cable included.', 'electronics',
   4000.00, NULL, 'INR', 'OPEN', now() + interval '-180 minutes', now() + interval '2040 minutes', now() + interval '2040 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000237', '00000000-0000-4000-8000-000000000002', 'E-reader, 6 inch, backlit', 'Synthetic demo listing. Compact e-reader with warm light and a protective case. Battery lasts weeks.', 'electronics',
   3500.00, NULL, 'INR', 'SCHEDULED', now() + interval '360 minutes', now() + interval '4680 minutes', now() + interval '4680 minutes', 120, 120, 10),
  ('00000000-0000-4000-8000-000000000238', '00000000-0000-4000-8000-000000000002', 'Bookshelf speakers, pair', 'Synthetic demo listing. Two-way bookshelf speakers with a warm sound. Grilles included.', 'electronics',
   6000.00, NULL, 'INR', 'CLOSED', now() + interval '-5760 minutes', now() + interval '-1440 minutes', now() + interval '-1440 minutes', 120, 120, 10)
ON CONFLICT (id) DO NOTHING;

INSERT INTO bid.bids (id, auction_id, bidder_id, amount, server_seq, idempotency_key, accepted_at) VALUES
  ('00000000-0000-4000-9000-000000020901', '00000000-0000-4000-8000-000000000209', '00000000-0000-4000-8000-000000000005', 4500.00, 1, 'seed-209-1', now() + interval '-173 minutes'),
  ('00000000-0000-4000-9000-000000020902', '00000000-0000-4000-8000-000000000209', '00000000-0000-4000-8000-000000000004', 4700.00, 2, 'seed-209-2', now() + interval '-166 minutes'),
  ('00000000-0000-4000-9000-000000021001', '00000000-0000-4000-8000-000000000210', '00000000-0000-4000-8000-000000000005', 22000.00, 1, 'seed-210-1', now() + interval '-173 minutes'),
  ('00000000-0000-4000-9000-000000021002', '00000000-0000-4000-8000-000000000210', '00000000-0000-4000-8000-000000000004', 23000.00, 2, 'seed-210-2', now() + interval '-166 minutes'),
  ('00000000-0000-4000-9000-000000021003', '00000000-0000-4000-8000-000000000210', '00000000-0000-4000-8000-000000000005', 24500.00, 3, 'seed-210-3', now() + interval '-159 minutes'),
  ('00000000-0000-4000-9000-000000021201', '00000000-0000-4000-8000-000000000212', '00000000-0000-4000-8000-000000000005', 6000.00, 1, 'seed-212-1', now() + interval '-5753 minutes'),
  ('00000000-0000-4000-9000-000000021202', '00000000-0000-4000-8000-000000000212', '00000000-0000-4000-8000-000000000004', 6400.00, 2, 'seed-212-2', now() + interval '-5746 minutes'),
  ('00000000-0000-4000-9000-000000021203', '00000000-0000-4000-8000-000000000212', '00000000-0000-4000-8000-000000000005', 7000.00, 3, 'seed-212-3', now() + interval '-5739 minutes'),
  ('00000000-0000-4000-9000-000000021301', '00000000-0000-4000-8000-000000000213', '00000000-0000-4000-8000-000000000005', 18000.00, 1, 'seed-213-1', now() + interval '-173 minutes'),
  ('00000000-0000-4000-9000-000000021302', '00000000-0000-4000-8000-000000000213', '00000000-0000-4000-8000-000000000004', 18500.00, 2, 'seed-213-2', now() + interval '-166 minutes'),
  ('00000000-0000-4000-9000-000000021303', '00000000-0000-4000-8000-000000000213', '00000000-0000-4000-8000-000000000005', 19500.00, 3, 'seed-213-3', now() + interval '-159 minutes'),
  ('00000000-0000-4000-9000-000000021304', '00000000-0000-4000-8000-000000000213', '00000000-0000-4000-8000-000000000004', 20000.00, 4, 'seed-213-4', now() + interval '-152 minutes'),
  ('00000000-0000-4000-9000-000000021401', '00000000-0000-4000-8000-000000000214', '00000000-0000-4000-8000-000000000005', 3500.00, 1, 'seed-214-1', now() + interval '-173 minutes'),
  ('00000000-0000-4000-9000-000000021601', '00000000-0000-4000-8000-000000000216', '00000000-0000-4000-8000-000000000005', 12000.00, 1, 'seed-216-1', now() + interval '-5753 minutes'),
  ('00000000-0000-4000-9000-000000021602', '00000000-0000-4000-8000-000000000216', '00000000-0000-4000-8000-000000000004', 13000.00, 2, 'seed-216-2', now() + interval '-5746 minutes'),
  ('00000000-0000-4000-9000-000000021603', '00000000-0000-4000-8000-000000000216', '00000000-0000-4000-8000-000000000005', 14500.00, 3, 'seed-216-3', now() + interval '-5739 minutes'),
  ('00000000-0000-4000-9000-000000021604', '00000000-0000-4000-8000-000000000216', '00000000-0000-4000-8000-000000000004', 15000.00, 4, 'seed-216-4', now() + interval '-5732 minutes'),
  ('00000000-0000-4000-9000-000000021701', '00000000-0000-4000-8000-000000000217', '00000000-0000-4000-8000-000000000005', 1200.00, 1, 'seed-217-1', now() + interval '-173 minutes'),
  ('00000000-0000-4000-9000-000000021702', '00000000-0000-4000-8000-000000000217', '00000000-0000-4000-8000-000000000004', 1250.00, 2, 'seed-217-2', now() + interval '-166 minutes'),
  ('00000000-0000-4000-9000-000000021801', '00000000-0000-4000-8000-000000000218', '00000000-0000-4000-8000-000000000005', 1800.00, 1, 'seed-218-1', now() + interval '-173 minutes'),
  ('00000000-0000-4000-9000-000000021802', '00000000-0000-4000-8000-000000000218', '00000000-0000-4000-8000-000000000004', 1900.00, 2, 'seed-218-2', now() + interval '-166 minutes'),
  ('00000000-0000-4000-9000-000000021803', '00000000-0000-4000-8000-000000000218', '00000000-0000-4000-8000-000000000005', 2000.00, 3, 'seed-218-3', now() + interval '-159 minutes'),
  ('00000000-0000-4000-9000-000000022001', '00000000-0000-4000-8000-000000000220', '00000000-0000-4000-8000-000000000005', 900.00, 1, 'seed-220-1', now() + interval '-5753 minutes'),
  ('00000000-0000-4000-9000-000000022002', '00000000-0000-4000-8000-000000000220', '00000000-0000-4000-8000-000000000004', 950.00, 2, 'seed-220-2', now() + interval '-5746 minutes'),
  ('00000000-0000-4000-9000-000000022003', '00000000-0000-4000-8000-000000000220', '00000000-0000-4000-8000-000000000005', 1100.00, 3, 'seed-220-3', now() + interval '-5739 minutes'),
  ('00000000-0000-4000-9000-000000022101', '00000000-0000-4000-8000-000000000221', '00000000-0000-4000-8000-000000000005', 15000.00, 1, 'seed-221-1', now() + interval '-173 minutes'),
  ('00000000-0000-4000-9000-000000022102', '00000000-0000-4000-8000-000000000221', '00000000-0000-4000-8000-000000000004', 15500.00, 2, 'seed-221-2', now() + interval '-166 minutes'),
  ('00000000-0000-4000-9000-000000022103', '00000000-0000-4000-8000-000000000221', '00000000-0000-4000-8000-000000000005', 16000.00, 3, 'seed-221-3', now() + interval '-159 minutes'),
  ('00000000-0000-4000-9000-000000022201', '00000000-0000-4000-8000-000000000222', '00000000-0000-4000-8000-000000000005', 7000.00, 1, 'seed-222-1', now() + interval '-173 minutes'),
  ('00000000-0000-4000-9000-000000022202', '00000000-0000-4000-8000-000000000222', '00000000-0000-4000-8000-000000000004', 7200.00, 2, 'seed-222-2', now() + interval '-166 minutes'),
  ('00000000-0000-4000-9000-000000022401', '00000000-0000-4000-8000-000000000224', '00000000-0000-4000-8000-000000000005', 8000.00, 1, 'seed-224-1', now() + interval '-5753 minutes'),
  ('00000000-0000-4000-9000-000000022402', '00000000-0000-4000-8000-000000000224', '00000000-0000-4000-8000-000000000004', 8500.00, 2, 'seed-224-2', now() + interval '-5746 minutes'),
  ('00000000-0000-4000-9000-000000022403', '00000000-0000-4000-8000-000000000224', '00000000-0000-4000-8000-000000000005', 9000.00, 3, 'seed-224-3', now() + interval '-5739 minutes'),
  ('00000000-0000-4000-9000-000000022501', '00000000-0000-4000-8000-000000000225', '00000000-0000-4000-8000-000000000005', 25000.00, 1, 'seed-225-1', now() + interval '-173 minutes'),
  ('00000000-0000-4000-9000-000000022502', '00000000-0000-4000-8000-000000000225', '00000000-0000-4000-8000-000000000004', 26000.00, 2, 'seed-225-2', now() + interval '-166 minutes'),
  ('00000000-0000-4000-9000-000000022601', '00000000-0000-4000-8000-000000000226', '00000000-0000-4000-8000-000000000005', 9000.00, 1, 'seed-226-1', now() + interval '-173 minutes'),
  ('00000000-0000-4000-9000-000000022602', '00000000-0000-4000-8000-000000000226', '00000000-0000-4000-8000-000000000004', 9500.00, 2, 'seed-226-2', now() + interval '-166 minutes'),
  ('00000000-0000-4000-9000-000000022603', '00000000-0000-4000-8000-000000000226', '00000000-0000-4000-8000-000000000005', 10000.00, 3, 'seed-226-3', now() + interval '-159 minutes'),
  ('00000000-0000-4000-9000-000000022801', '00000000-0000-4000-8000-000000000228', '00000000-0000-4000-8000-000000000005', 4000.00, 1, 'seed-228-1', now() + interval '-5753 minutes'),
  ('00000000-0000-4000-9000-000000022802', '00000000-0000-4000-8000-000000000228', '00000000-0000-4000-8000-000000000004', 4300.00, 2, 'seed-228-2', now() + interval '-5746 minutes'),
  ('00000000-0000-4000-9000-000000022803', '00000000-0000-4000-8000-000000000228', '00000000-0000-4000-8000-000000000005', 4800.00, 3, 'seed-228-3', now() + interval '-5739 minutes'),
  ('00000000-0000-4000-9000-000000022901', '00000000-0000-4000-8000-000000000229', '00000000-0000-4000-8000-000000000005', 3000.00, 1, 'seed-229-1', now() + interval '-173 minutes'),
  ('00000000-0000-4000-9000-000000023001', '00000000-0000-4000-8000-000000000230', '00000000-0000-4000-8000-000000000005', 2500.00, 1, 'seed-230-1', now() + interval '-173 minutes'),
  ('00000000-0000-4000-9000-000000023002', '00000000-0000-4000-8000-000000000230', '00000000-0000-4000-8000-000000000004', 2600.00, 2, 'seed-230-2', now() + interval '-166 minutes'),
  ('00000000-0000-4000-9000-000000023003', '00000000-0000-4000-8000-000000000230', '00000000-0000-4000-8000-000000000005', 2750.00, 3, 'seed-230-3', now() + interval '-159 minutes'),
  ('00000000-0000-4000-9000-000000023101', '00000000-0000-4000-8000-000000000231', '00000000-0000-4000-8000-000000000005', 2000.00, 1, 'seed-231-1', now() + interval '-5753 minutes'),
  ('00000000-0000-4000-9000-000000023102', '00000000-0000-4000-8000-000000000231', '00000000-0000-4000-8000-000000000004', 2150.00, 2, 'seed-231-2', now() + interval '-5746 minutes'),
  ('00000000-0000-4000-9000-000000023201', '00000000-0000-4000-8000-000000000232', '00000000-0000-4000-8000-000000000005', 12000.00, 1, 'seed-232-1', now() + interval '-173 minutes'),
  ('00000000-0000-4000-9000-000000023202', '00000000-0000-4000-8000-000000000232', '00000000-0000-4000-8000-000000000004', 13000.00, 2, 'seed-232-2', now() + interval '-166 minutes'),
  ('00000000-0000-4000-9000-000000023301', '00000000-0000-4000-8000-000000000233', '00000000-0000-4000-8000-000000000005', 1500.00, 1, 'seed-233-1', now() + interval '-173 minutes'),
  ('00000000-0000-4000-9000-000000023302', '00000000-0000-4000-8000-000000000233', '00000000-0000-4000-8000-000000000004', 1550.00, 2, 'seed-233-2', now() + interval '-166 minutes'),
  ('00000000-0000-4000-9000-000000023303', '00000000-0000-4000-8000-000000000233', '00000000-0000-4000-8000-000000000005', 1650.00, 3, 'seed-233-3', now() + interval '-159 minutes'),
  ('00000000-0000-4000-9000-000000023501', '00000000-0000-4000-8000-000000000235', '00000000-0000-4000-8000-000000000005', 4500.00, 1, 'seed-235-1', now() + interval '-173 minutes'),
  ('00000000-0000-4000-9000-000000023502', '00000000-0000-4000-8000-000000000235', '00000000-0000-4000-8000-000000000004', 4700.00, 2, 'seed-235-2', now() + interval '-166 minutes'),
  ('00000000-0000-4000-9000-000000023601', '00000000-0000-4000-8000-000000000236', '00000000-0000-4000-8000-000000000005', 4000.00, 1, 'seed-236-1', now() + interval '-173 minutes'),
  ('00000000-0000-4000-9000-000000023602', '00000000-0000-4000-8000-000000000236', '00000000-0000-4000-8000-000000000004', 4100.00, 2, 'seed-236-2', now() + interval '-166 minutes'),
  ('00000000-0000-4000-9000-000000023603', '00000000-0000-4000-8000-000000000236', '00000000-0000-4000-8000-000000000005', 4300.00, 3, 'seed-236-3', now() + interval '-159 minutes'),
  ('00000000-0000-4000-9000-000000023801', '00000000-0000-4000-8000-000000000238', '00000000-0000-4000-8000-000000000005', 6000.00, 1, 'seed-238-1', now() + interval '-5753 minutes'),
  ('00000000-0000-4000-9000-000000023802', '00000000-0000-4000-8000-000000000238', '00000000-0000-4000-8000-000000000004', 6500.00, 2, 'seed-238-2', now() + interval '-5746 minutes'),
  ('00000000-0000-4000-9000-000000023803', '00000000-0000-4000-8000-000000000238', '00000000-0000-4000-8000-000000000005', 7000.00, 3, 'seed-238-3', now() + interval '-5739 minutes'),
  ('00000000-0000-4000-9000-000000023804', '00000000-0000-4000-8000-000000000238', '00000000-0000-4000-8000-000000000004', 7200.00, 4, 'seed-238-4', now() + interval '-5732 minutes')
ON CONFLICT (id) DO NOTHING;

-- Closed listings point at their last (winning) bid.
UPDATE auction.auctions a SET winning_bid_id = b.id
FROM bid.bids b
WHERE a.state = 'CLOSED' AND a.winning_bid_id IS NULL AND a.id BETWEEN '00000000-0000-4000-8000-000000000209' AND '00000000-0000-4000-8000-000000000238'
  AND b.auction_id = a.id AND b.server_seq = (SELECT max(server_seq) FROM bid.bids WHERE auction_id = a.id);

-- Search projection: current price is the highest bid, or the starting price when there are none.
INSERT INTO search.auction_index (
  auction_id, seller_id, title, description, category, current_price, currency, state,
  opens_at, closes_at, created_at
)
SELECT a.id, a.seller_id, a.title, a.description, a.category,
       COALESCE((SELECT max(amount) FROM bid.bids WHERE auction_id = a.id), a.starting_price),
       a.currency, a.state, a.opens_at, a.closes_at, a.created_at
FROM auction.auctions a
WHERE a.id BETWEEN '00000000-0000-4000-8000-000000000209' AND '00000000-0000-4000-8000-000000000238'
ON CONFLICT (auction_id) DO NOTHING;

COMMIT;
