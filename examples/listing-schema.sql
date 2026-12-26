-- Simplified demonstration schema, not the production database.
-- Based on FCF's original listing and review constraints.
CREATE TABLE listing_example (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  category TEXT NOT NULL,
  admission TEXT NOT NULL CHECK(admission IN
    ('free_general', 'free_window', 'eligible_only', 'unknown')),
  source_url TEXT NOT NULL,
  checked_on TEXT,
  review_state TEXT NOT NULL CHECK(review_state IN
    ('draft', 'verified', 'needs_review')),
  CHECK(review_state <> 'verified' OR
    (checked_on IS NOT NULL AND admission <> 'unknown'))
);

-- Fictional record to demonstrate the constraint; not an actual listing.
INSERT INTO listing_example
VALUES (1, 'Example community workshop', 'Learn', 'unknown',
        'https://example.invalid/workshop', NULL, 'draft');
