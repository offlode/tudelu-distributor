# Tudelü Distributor Portal - Setup Guide

## Quick Start

The portal is ready to use. Follow these steps to get started:

### 1. Database is Already Configured

The database schema has been automatically created with all necessary tables:
- Companies
- Users
- Projects
- Quotes
- Tickets
- Files
- Training Items
- Notifications

### 2. Load Test Data (Optional)

To populate the database with sample data for testing:

1. Open the Supabase SQL Editor
2. Copy the contents of `seed-data.sql`
3. Execute the SQL to create three test companies:
   - **Type 1**: Premier Spec Solutions (Spec/Sales Distributor)
   - **Type 2**: Elite Awning & Canopy Co (Awning/Canopy Shop)
   - **Type 3**: Retail Building Supply Inc (Retail Distributor)

### 3. Create Test Users

Since users must be authenticated via Supabase Auth, create test accounts manually:

#### For Type 1 Company (Premier Spec Solutions):
1. Use the signup feature or Supabase Auth UI
2. Create user with email: `test1@example.com`
3. After user is created in `auth.users`, add to the `users` table:

```sql
INSERT INTO users (id, company_id, role, name, email, phone)
VALUES
  ('[auth_user_id]', '11111111-1111-1111-1111-111111111111', 'OWNER', 'John Smith', 'test1@example.com', '555-0101')
ON CONFLICT (id) DO NOTHING;
```

#### For Type 2 Company (Elite Awning & Canopy Co):
```sql
INSERT INTO users (id, company_id, role, name, email, phone)
VALUES
  ('[auth_user_id]', '22222222-2222-2222-2222-222222222222', 'OWNER', 'Jane Doe', 'test2@example.com', '555-0102')
ON CONFLICT (id) DO NOTHING;
```

#### For Type 3 Company (Retail Building Supply Inc):
```sql
INSERT INTO users (id, company_id, role, name, email, phone)
VALUES
  ('[auth_user_id]', '33333333-3333-3333-3333-333333333333', 'OWNER', 'Mike Johnson', 'test3@example.com', '555-0103')
ON CONFLICT (id) DO NOTHING;
```

### 4. Test the Portal

Log in with any test account to see:

- **Type 1 users** see: Dashboard, Quotes, Projects, Installation Hub, Marketing, Training, Support
- **Type 2 users** see: All Type 1 pages PLUS Engineering module
- **Type 3 users** see: Dashboard, Retail Catalog, Projects, Installation Hub, Support

## Key Features to Test

### Dashboard
- View KPI cards showing open quotes, active projects, pending closeouts, and open tickets
- Check "My Actions" section for pending items
- Review recent activity feed

### Projects
- Browse project list
- Click on a project to see detailed timeline
- Note installation closeout status

### Installation Hub
- View projects requiring closeout
- Click "Complete Closeout" on a shipped project
- Fill out installation checklist
- Upload required photos (simulated)
- Submit closeout to mark project complete

### Support Tickets
- Create a new support ticket
- Select ticket type (Support, Engineering, Shipping, Installation)
- Add messages to existing tickets
- View ticket status

### Marketing Assets
- Browse available marketing materials
- Filter by type
- Search for specific assets
- Download assets (simulated)

### Settings
- View company information
- Update user profile
- Manage notification preferences

## Distributor Type Differences

### Type 1 - Spec/Sales Distributor
- Focus on selling and installing Tudelü systems
- Cannot access raw material ordering
- Must complete installation closeout for all projects

### Type 2 - Awning/Canopy Shop
- Can choose supply mode per order
- Access to fabrication documentation
- Engineering module available
- Still requires installation closeout

### Type 3 - Retail Distributor
- Limited to retail catalog only
- No custom quotes or engineering
- Simplified workflow
- Installation closeout still mandatory

## Installation Closeout Flow

This is a critical feature ensuring quality:

1. Project ships (status changes to SHIPPED)
2. Installation Hub shows project as "Closeout Required"
3. Distributor schedules installation
4. Before marking complete, must:
   - Complete 5-item checklist
   - Upload 3 required photo sets
   - Verify customer sign-off
5. Only then can project be marked COMPLETED
6. This triggers warranty activation

## Troubleshooting

### Can't see any data
- Make sure you've run the seed data SQL
- Verify your user is linked to a company
- Check that RLS policies are working correctly

### Getting permission errors
- Ensure user's `company_id` matches the company in test data
- Verify RLS policies are enabled
- Check user role has appropriate permissions

### Pages showing "Coming Soon"
- Quotes builder, Engineering workflows, and Training are Phase 2/3 features
- They're placeholders showing future functionality

## Next Steps

After testing the MVP, future phases will add:

**Phase 2**:
- Full quote builder with pricing
- Engineering request workflow
- Real-time notifications

**Phase 3**:
- Type 2 supply mode pricing comparison
- Retail catalog with inventory
- Training completion tracking
- Certification enforcement

## Support

For questions or issues, refer to the main README.md or contact the development team.
