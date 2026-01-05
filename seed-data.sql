-- Seed data for testing the Tudelü Distributor Portal
-- This creates test companies, users, and sample data for development

-- Create test companies (one of each type)
INSERT INTO companies (id, name, address, distributor_type, territory, billing_profile)
VALUES
  ('11111111-1111-1111-1111-111111111111', 'Premier Spec Solutions', '{"street": "123 Main St", "city": "Portland", "state": "OR", "zip": "97201"}', 'TYPE_1', 'Pacific Northwest', '{}'),
  ('22222222-2222-2222-2222-222222222222', 'Elite Awning & Canopy Co', '{"street": "456 Oak Ave", "city": "Denver", "state": "CO", "zip": "80202"}', 'TYPE_2', 'Rocky Mountain Region', '{}'),
  ('33333333-3333-3333-3333-333333333333', 'Retail Building Supply Inc', '{"street": "789 Pine Rd", "city": "Austin", "state": "TX", "zip": "78701"}', 'TYPE_3', 'Central Texas', '{}')
ON CONFLICT (id) DO NOTHING;

-- Note: Users must be created after auth.users are created via Supabase Auth
-- For testing, create test accounts through the signup flow:
-- Type 1: test1@example.com / password123 (Premier Spec Solutions)
-- Type 2: test2@example.com / password123 (Elite Awning & Canopy Co)
-- Type 3: test3@example.com / password123 (Retail Building Supply Inc)

-- Sample projects for TYPE_1 company
INSERT INTO projects (id, company_id, name, status, product_type, install_closeout_status, milestones, shipping_info)
VALUES
  ('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '11111111-1111-1111-1111-111111111111', 'Downtown Office Canopy', 'SHIPPED', 'Canopy System', 'PENDING', '{"engineering": "2024-11-15", "fabrication": "2024-12-01", "shipped": "2024-12-15"}', '{"carrier": "XYZ Freight", "tracking": "1Z999AA10123456784"}'),
  ('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb', '11111111-1111-1111-1111-111111111111', 'Riverside Pergola Installation', 'IN_FAB', 'Pergola', 'PENDING', '{"engineering": "2024-12-01", "fabrication": "2024-12-10"}', '{}'),
  ('cccccccc-cccc-cccc-cccc-cccccccccccc', '11111111-1111-1111-1111-111111111111', 'Corporate Campus Partition', 'ENGINEERING', 'Partition System', 'PENDING', '{}', '{}')
ON CONFLICT (id) DO NOTHING;

-- Sample projects for TYPE_2 company
INSERT INTO projects (id, company_id, name, status, product_type, install_closeout_status, milestones, shipping_info)
VALUES
  ('dddddddd-dddd-dddd-dddd-dddddddddddd', '22222222-2222-2222-2222-222222222222', 'Mountain View Restaurant Canopy', 'INSTALL_SCHEDULED', 'Canopy System', 'PENDING', '{"engineering": "2024-11-20", "fabrication": "2024-12-05", "shipped": "2024-12-18", "install_scheduled": "2024-12-28"}', '{"carrier": "ABC Transport", "tracking": "1ZABCD123456789"}'),
  ('eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeee', '22222222-2222-2222-2222-222222222222', 'Hotel Entrance Pergola', 'READY_TO_SHIP', 'Pergola', 'PENDING', '{"engineering": "2024-12-05", "fabrication": "2024-12-20"}', '{}')
ON CONFLICT (id) DO NOTHING;

-- Sample quotes for TYPE_1
INSERT INTO quotes (id, company_id, status, product_family, scope, pricing, revision_number)
VALUES
  ('q1111111-1111-1111-1111-111111111111', '11111111-1111-1111-1111-111111111111', 'SENT', 'Canopy', '{"dimensions": "20x30", "color": "Bronze", "style": "Modern"}', '{"subtotal": 15000, "shipping": 500, "total": 15500}', 1),
  ('q2222222-2222-2222-2222-222222222222', '11111111-1111-1111-1111-111111111111', 'DRAFT', 'Pergola', '{"dimensions": "15x25", "color": "Black", "style": "Contemporary"}', '{"subtotal": 12000, "shipping": 400, "total": 12400}', 1)
ON CONFLICT (id) DO NOTHING;

-- Sample quotes for TYPE_2 (with supply_mode)
INSERT INTO quotes (id, company_id, status, product_family, scope, supply_mode, pricing, revision_number)
VALUES
  ('q3333333-3333-3333-3333-333333333333', '22222222-2222-2222-2222-222222222222', 'APPROVED', 'Canopy', '{"dimensions": "25x35", "color": "White", "style": "Classic"}', 'CUT_KIT', '{"subtotal": 13000, "shipping": 450, "total": 13450}', 1)
ON CONFLICT (id) DO NOTHING;

-- Sample support tickets
INSERT INTO tickets (id, company_id, project_id, type, status, subject)
VALUES
  ('t1111111-1111-1111-1111-111111111111', '11111111-1111-1111-1111-111111111111', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'SHIPPING', 'IN_PROGRESS', 'Question about delivery timeline'),
  ('t2222222-2222-2222-2222-222222222222', '22222222-2222-2222-2222-222222222222', NULL, 'SUPPORT', 'OPEN', 'How to access training materials')
ON CONFLICT (id) DO NOTHING;

-- Sample training items
INSERT INTO training_items (id, track, title, description, required_for)
VALUES
  ('tr111111-1111-1111-1111-111111111111', 'SALES', 'Product Knowledge Basics', 'Introduction to Tudelü product lines and specifications', ARRAY['TYPE_1', 'TYPE_2', 'TYPE_3']),
  ('tr222222-2222-2222-2222-222222222222', 'INSTALL', 'Installation Best Practices', 'Complete guide to professional installation techniques', ARRAY['TYPE_1', 'TYPE_2']),
  ('tr333333-3333-3333-3333-333333333333', 'FAB_ASSEMBLY', 'Fabrication & Assembly Training', 'Advanced fabrication and assembly procedures', ARRAY['TYPE_2'])
ON CONFLICT (id) DO NOTHING;
