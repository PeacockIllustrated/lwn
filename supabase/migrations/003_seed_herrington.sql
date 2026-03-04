-- 003_seed_herrington.sql
-- Sprint 1 [ARCHITECT]: Seed Herrington Country Park and its 12 species
-- Rollback: DELETE FROM species WHERE 'herrington' = ANY(parks); DELETE FROM parks WHERE id = 'herrington';

-- ============================================================
-- Herrington Country Park
-- ============================================================
INSERT INTO parks (id, display_name, centroid, heritage_note)
VALUES (
  'herrington',
  'Herrington Country Park',
  ST_SetSRID(ST_MakePoint(-1.5068, 54.8690), 4326)::GEOGRAPHY,
  'Herrington Colliery closed in 1986 after over 100 years of coal production. The land was landscaped in the 1990s and is now home to a lake, wetlands, and woodland — a complete transformation from industrial to natural.'
);

-- ============================================================
-- 12 species found at Herrington
-- ============================================================
INSERT INTO species (id, common_name, scientific_name, habitat_type, rarity, description, fun_fact, parks) VALUES
(
  'mute-swan',
  'Mute Swan',
  'Cygnus olor',
  ARRAY['wetland', 'lake'],
  1,
  'The mute swan is one of the UK''s largest birds. It lives on lakes and rivers and is famous for its pure white feathers and graceful swimming. It may look gentle, but it will defend its nest fiercely.',
  'A group of swans is called a ''bevy'' on water or a ''wedge'' when flying.',
  ARRAY['herrington', 'hetton-lyons', 'silksworth']
),
(
  'grey-heron',
  'Grey Heron',
  'Ardea cinerea',
  ARRAY['wetland', 'lake', 'riverbank'],
  1,
  'Grey herons stand perfectly still at the water''s edge, waiting to catch fish with a lightning-fast stab of their beak. They are tall — almost a metre high — and fly with slow, deep wingbeats.',
  'Herons can eat fish nearly half their own body length by swallowing them whole.',
  ARRAY['herrington', 'hetton-lyons', 'rainton-meadows', 'silksworth']
),
(
  'kingfisher',
  'Kingfisher',
  'Alcedo atthis',
  ARRAY['wetland', 'riverbank'],
  2,
  'The kingfisher is one of the most colourful birds in the UK. It dives into water at high speed to catch small fish. You are more likely to see a flash of electric blue than the bird itself.',
  'A kingfisher can spot a fish underwater while accounting for how light bends as it enters the water.',
  ARRAY['herrington', 'rainton-meadows']
),
(
  'great-crested-newt',
  'Great Crested Newt',
  'Triturus cristatus',
  ARRAY['wetland', 'pond'],
  3,
  'This is the UK''s largest newt and one of its most protected animals. Males grow a dramatic jagged crest along their back in spring. They spend the summer in grassland and return to ponds in winter.',
  'Great crested newts are sometimes called ''war newts'' due to the male''s fierce crest.',
  ARRAY['herrington', 'rainton-meadows']
),
(
  'common-pipistrelle',
  'Common Pipistrelle Bat',
  'Pipistrellus pipistrellus',
  ARRAY['woodland', 'wetland'],
  2,
  'Britain''s smallest and most common bat weighs about the same as a 2p coin. It emerges at dusk and hunts insects over water and along woodland edges using echolocation — a kind of natural sonar.',
  'One pipistrelle can eat 3,000 midges in a single night.',
  ARRAY['herrington', 'hetton-lyons', 'penshaw', 'rainton-meadows']
),
(
  'roe-deer',
  'Roe Deer',
  'Capreolus capreolus',
  ARRAY['woodland'],
  2,
  'Roe deer are Britain''s most common wild deer. They are shy animals that hide in woodland during the day and venture out at dawn and dusk to feed. Males grow small, pointed antlers each year.',
  'Roe deer can delay a pregnancy for months, allowing fawns to be born at the best time of year.',
  ARRAY['herrington', 'penshaw', 'moorsley']
),
(
  'peregrine-falcon',
  'Peregrine Falcon',
  'Falco peregrinus',
  ARRAY['open-land', 'woodland-edge'],
  3,
  'The peregrine is the fastest animal on Earth. It hunts other birds by diving from great height at over 180 mph. Once rare due to pesticides, it is now recovering and occasionally spotted over the former coalfield.',
  'The peregrine''s nostrils have small baffles to stop its lungs being damaged during high-speed dives.',
  ARRAY['herrington', 'penshaw']
),
(
  'lapwing',
  'Lapwing',
  'Vanellus vanellus',
  ARRAY['grassland', 'wetland'],
  4,
  'The lapwing has a distinctive looping, tumbling flight and a wavering call that sounds like ''pee-wit''. It nests on the ground in open grassland. Numbers have fallen sharply and it is now on the Red List of concern.',
  'Lapwings pretend to have a broken wing to lure predators away from their nest.',
  ARRAY['herrington', 'rainton-meadows']
),
(
  'water-vole',
  'Water Vole',
  'Arvicola amphibius',
  ARRAY['wetland', 'riverbank'],
  4,
  'Water voles are Britain''s fastest declining mammal. They dig burrows in riverbanks and feed on waterside plants. Famous as ''Ratty'' in Wind in the Willows, they are much rounder and friendlier-looking than rats.',
  'Water voles mark their territory with latrines — small piles of droppings — to signal to other voles.',
  ARRAY['herrington', 'rainton-meadows']
),
(
  'common-frog',
  'Common Frog',
  'Rana temporaria',
  ARRAY['wetland', 'pond', 'grassland'],
  1,
  'Britain''s most familiar amphibian. Common frogs spend winter buried in mud and emerge in spring to breed. The male holds on to the female in ponds until she lays spawn — the jelly-like clumps we see in spring.',
  'Frogs breathe partly through their skin, absorbing oxygen directly from the water.',
  ARRAY['herrington', 'hetton-lyons', 'rainton-meadows', 'silksworth', 'davison']
),
(
  'brown-hare',
  'Brown Hare',
  'Lepus europaeus',
  ARRAY['grassland', 'open-land'],
  3,
  'Much larger than a rabbit, the brown hare has long black-tipped ears and can run at 40mph. In early spring, males and females can be seen ''boxing'' — a courtship display that gave us the phrase ''mad as a March hare''.',
  'Hares do not burrow — they rest in a shallow depression called a ''form'' in long grass.',
  ARRAY['herrington', 'penshaw', 'moorsley']
),
(
  'common-blue-butterfly',
  'Common Blue Butterfly',
  'Polyommatus icarus',
  ARRAY['grassland', 'meadow'],
  2,
  'The male common blue is a vivid sky-blue colour while the female is mostly brown with blue near her body. They flutter low over grassland, feeding on bird''s-foot trefoil — a yellow wildflower that''s key to their survival.',
  'Common blue caterpillars are tended by ants, which ''milk'' them for a sweet secretion.',
  ARRAY['herrington', 'penshaw', 'moorsley', 'davison']
);
