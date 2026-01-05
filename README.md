# Tudelü Distributor Portal

A comprehensive distributor management portal built for Tudelü, featuring role-based access control, project tracking, installation management, and support ticketing.

## Features

### Phase 1 (MVP - Completed)

- **Authentication System** - Email/password authentication with Supabase
- **Role-Based Access Control** - Three distributor types with specific permissions
- **Dashboard** - KPI cards, action items, and activity feed
- **Projects Management** - Track projects through complete lifecycle
- **Installation Hub** - Mandatory closeout workflow with checklists and photo uploads
- **Support Tickets** - Create and manage support tickets with threaded messaging
- **Marketing Assets** - Browse and download marketing materials
- **Account Settings** - Manage profile and notification preferences

## Distributor Types

### Type 1 - Spec/Sales Distributor
- Tudelü fabricates, distributor installs
- Access to quotes, projects, installation docs
- Cannot access raw material purchasing

### Type 2 - Awning/Canopy Shop
- Flexible supply mode (raw materials, cut kits, assembled systems)
- Full access to fabrication details
- Can view margin opportunities
- Always includes installation

### Type 3 - Retail Distributor
- Orders from set sizes and stock SKUs
- Limited to retail catalog
- No custom engineering or quotes
- Still requires installation closeout

## Tech Stack

- **Frontend**: React 18 + TypeScript
- **Styling**: Tailwind CSS
- **Database**: Supabase (PostgreSQL)
- **Authentication**: Supabase Auth
- **Icons**: Lucide React

## Getting Started

### Prerequisites

- Node.js 18+
- Supabase account

### Installation

1. Clone the repository
2. Install dependencies:
   ```bash
   npm install
   ```

3. Environment variables are pre-configured in `.env`

4. Apply database migrations:
   - Migrations are automatically applied via Supabase MCP tools
   - See `seed-data.sql` for test data

5. Run the development server:
   ```bash
   npm run dev
   ```

## Database Schema

### Core Tables

- `companies` - Distributor companies with type classification
- `users` - Portal users with role-based permissions
- `projects` - Project lifecycle management
- `quotes` - Quote management with supply mode support
- `tickets` - Support ticket system
- `files` - File management with categorization
- `training_items` - Training and certifications
- `notifications` - User notification system

### Security

- Row Level Security (RLS) enabled on all tables
- Company-based data isolation
- Authentication required for all operations

## Testing

### Test Accounts

Three test companies are available (see `seed-data.sql`):

1. **Type 1**: Premier Spec Solutions
2. **Type 2**: Elite Awning & Canopy Co
3. **Type 3**: Retail Building Supply Inc

Create test users via the signup flow and link to these companies.

## Design System

The portal follows Tudelü's brand guidelines:

- **Primary Color**: #FF6B35 (Tudelü Orange)
- **Background**: Clean white with subtle gray tones
- **Typography**: System font stack for optimal readability
- **Style**: Minimalist, architectural, premium feel

## Future Phases

### Phase 2
- Quote builder with pricing
- Engineering request workflow
- Notification system

### Phase 3
- Type 2 supply mode pricing comparison
- Retail catalog ordering (Type 3)
- Training enforcement and certifications

## Key Requirements

### Installation Closeout (Mandatory)

All projects require installation closeout:
- Pre-installation checklist
- Site measurements
- Anchoring verification
- Required photos (before, during, after)
- Customer sign-off

Projects cannot be marked complete without closeout.

## Build

```bash
npm run build
```

## License

Proprietary - Tudelü Inc.
