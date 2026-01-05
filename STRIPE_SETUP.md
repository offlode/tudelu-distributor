# Stripe Payment Integration Setup

This document explains how to configure Stripe for payment processing in the application.

## Overview

The application has been set up with a complete invoice and payment system that:
- Automatically creates a 50% deposit invoice when a quote is signed
- Allows customers to pay invoices via credit card (and other payment methods once configured)
- Automatically moves projects to "In Production" status when the deposit is paid
- Tracks all payments and invoice status

## What's Already Implemented

1. **Database Schema**
   - `invoices` table - stores all invoices with amounts, status, and relationships to projects
   - `payments` table - tracks all payment transactions with Stripe metadata
   - Automatic triggers that update project status when payments are completed

2. **Edge Functions**
   - `create-payment-intent` - Creates Stripe payment intents for invoices
   - `process-payment` - Processes payments and updates database records

3. **User Interface**
   - Invoice display on project detail pages
   - Payment modal with card input (currently demo UI)
   - Payment history and status tracking
   - Automatic invoice creation on quote signature

## Required Configuration

### Step 1: Get Your Stripe API Keys

1. Go to [Stripe Dashboard](https://dashboard.stripe.com)
2. Navigate to **Developers** > **API Keys**
3. Copy your **Secret Key** (starts with `sk_test_` for test mode or `sk_live_` for production)

### Step 2: Add Stripe Secret Key to Supabase

You need to add the Stripe secret key as an environment variable in your Supabase project:

1. Go to your [Supabase Dashboard](https://app.supabase.com)
2. Select your project
3. Go to **Settings** > **Edge Functions** > **Environment Variables**
4. Add a new secret:
   - **Name**: `STRIPE_SECRET_KEY`
   - **Value**: Your Stripe secret key (e.g., `sk_test_...`)
5. Save the configuration

### Step 3: (Optional) Integrate Stripe Elements for Production

The current payment UI is a demo interface. For production, you should:

1. Install Stripe's official libraries:
   ```bash
   npm install @stripe/stripe-js @stripe/react-stripe-js
   ```

2. Update the `PaymentModal` component in `src/components/pages/ProjectDetailPage.tsx` to use Stripe Elements instead of the demo card inputs.

3. Example integration:
   ```typescript
   import { loadStripe } from '@stripe/stripe-js';
   import { Elements, CardElement, useStripe, useElements } from '@stripe/react-stripe-js';

   const stripePromise = loadStripe('your_publishable_key');
   ```

## Testing

### Test Card Numbers

Stripe provides test card numbers for development:

- **Success**: `4242 4242 4242 4242`
- **Decline**: `4000 0000 0000 0002`
- **Requires Authentication**: `4000 0025 0000 3155`

Use any future expiration date and any 3-digit CVC.

## How It Works

1. **Quote Signed**: When a customer signs a quote, the system automatically:
   - Creates a deposit invoice for 50% of the quote total
   - Sets invoice status to "PENDING"
   - Updates project payment status to "DEPOSIT_PENDING"

2. **Payment Processing**: When customer clicks "Pay":
   - Frontend calls `create-payment-intent` edge function
   - Edge function creates a Stripe PaymentIntent
   - Frontend displays payment UI (will use Stripe Elements in production)
   - On successful payment, `process-payment` edge function is called
   - Payment record is created in database with status "COMPLETED"

3. **Automatic Status Updates**: Database triggers automatically:
   - Update invoice `amount_paid` and `amount_due`
   - Change invoice status to "PAID" when fully paid
   - Update project `payment_status` to "DEPOSIT_PAID"
   - Change project `production_status` to "IN_PRODUCTION"
   - Update project `status` to "IN_PRODUCTION"

4. **Balance Invoice**: After production is complete, create a balance invoice for the remaining 50%

## Security Notes

- Never commit Stripe secret keys to version control
- Use test mode keys during development
- Switch to live mode keys only in production
- All payment processing happens server-side via Edge Functions
- RLS policies ensure users can only access their own invoices and payments

## Support

For issues with Stripe integration:
- [Stripe Documentation](https://stripe.com/docs)
- [Stripe Support](https://support.stripe.com/)
- [Supabase Edge Functions Docs](https://supabase.com/docs/guides/functions)
