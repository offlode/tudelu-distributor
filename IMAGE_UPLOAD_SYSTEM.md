# Image Upload System - Complete Documentation

## Overview
This document explains how the image upload system works across the entire application.

## ⚠️ CRITICAL FIXES APPLIED (2026-01-05)

### Fix #1: Authentication Check (Resolved)
**Problem**: Image upload failed with "You must be logged in to upload images" even when logged in.

**Root Cause**: Upload function called `supabase.auth.getUser()` which returned null even when session existed.

**Solution**: Changed upload function to use session from `useAuth()` hook instead.

### Fix #2: Database Save Failure (Resolved)
**Problem**: Images uploaded to storage successfully, but the database UPDATE silently failed. The `image_url` field was not being updated.

**Root Cause**: The Supabase client lost the session between login and the database update call. When the UPDATE query ran, `auth.uid()` returned NULL, causing the RLS policy to block the update (returning 0 rows instead of 1).

**Solution Applied**:
1. **Session Verification**: Added `supabase.auth.getSession()` check before database operations
2. **Automatic Session Restoration**: If Supabase client has no session but AuthContext does, automatically restore it using `supabase.auth.setSession()`
3. **Detailed Logging**: Added comprehensive logging to track session state, database state, and update results
4. **Update Validation**: Added `.select()` to the update query to verify rows were actually updated

### How to Test After These Fixes
1. **Hard refresh** the browser (Ctrl+Shift+F5) to get the latest code
2. **Log out completely** if currently logged in
3. **Log back in**: `demo@tudelu.com` / `password123`
4. **Wait 3-5 seconds** for auth to fully initialize
5. **Navigate to**: Calculator Content → Cut-to-Size Calculator
6. **Edit any option** and upload an image

**Expected Console Output**:
```
📤 Starting image upload... {hasSession: true, hasUser: true}
✅ User authenticated: demo@tudelu.com | Session valid: true
🔐 Session check before database update: {hasActiveSession: true, userId: "..."}
📝 Update response: {success: true, updatedRows: 1}
✅ Database updated successfully
🎉 Image upload complete!
```

## Storage Configuration

### Bucket: `calculator-content-images`
- **Public**: Yes (images are publicly accessible)
- **File Size Limit**: Unlimited
- **Allowed MIME Types**: All image types allowed
- **Location**: Supabase Storage

### Storage Policies
1. **Public Read Access**: Anyone can view images
2. **Authenticated Insert**: Logged-in users can upload images
3. **Authenticated Update**: Logged-in users can replace images
4. **Authenticated Delete**: Logged-in users can delete images
5. **Admin Full Access**: Admin users have complete control

## How Image Upload Works

### Step 1: User Authentication Check
```typescript
// Verify user is authenticated before upload
const { data: { user }, error: authError } = await supabase.auth.getUser();
if (authError || !user) {
  throw new Error('You must be logged in to upload images.');
}
```

### Step 2: File Preparation
```typescript
const extension = file.name.split('.').pop() || 'jpg';
const filename = `option-${editingOption.id}-${Date.now()}.${extension}`;
```

### Step 3: Upload to Storage
```typescript
const { data: uploadData, error: uploadError } = await supabase.storage
  .from('calculator-content-images')
  .upload(filename, file, {
    contentType: file.type,
    cacheControl: '3600',
    upsert: true
  });
```

### Step 4: Get Public URL
```typescript
const { data: { publicUrl } } = supabase.storage
  .from('calculator-content-images')
  .getPublicUrl(uploadData.path);
```

### Step 5: Update Database
```typescript
const { error: updateError } = await supabase
  .from('calculator_step_options')
  .update({
    image_url: publicUrl,
    updated_at: new Date().toISOString()
  })
  .eq('id', editingOption.id);
```

## Database Tables with Image URLs

### `calculator_step_options`
- **Column**: `image_url` (text, nullable)
- **Purpose**: Stores images for calculator step options
- **RLS**: Admin users can modify, public can read active options

### `raw_materials`
- **Column**: `image_url` (text, nullable)
- **Purpose**: Stores product images for raw materials
- **RLS**: Admin users can modify, public can read

## Components Using Image Upload

### 1. CTSCalculatorContentManager.tsx
- **Purpose**: Manage Cut-to-Size calculator content
- **Upload Method**: Direct file input with authentication check
- **Storage Bucket**: `calculator-content-images`
- **UI**: Large upload button with progress indicator

### 2. CalculatorContentManagement.tsx
- **Purpose**: Manage Fully Assembled calculator content
- **Upload Method**: ImageUploader component
- **Storage Bucket**: `calculator-images`

### 3. RawMaterialsManagement.tsx
- **Purpose**: Manage raw material product images
- **Upload Method**: ImageUploader component
- **Storage Bucket**: `raw-materials-images`

### 4. MarketingMaterialsManagement.tsx
- **Purpose**: Upload marketing assets
- **Upload Method**: ImageUploader component
- **Storage Bucket**: `marketing-materials`

### 5. TrainingMaterialsManagement.tsx
- **Purpose**: Upload training resources
- **Upload Method**: ImageUploader component
- **Storage Bucket**: `training-materials`

## Authentication Flow

### Initial Load
1. Component mounts
2. Wait 100ms for auth to initialize
3. Check `supabase.auth.getUser()`
4. Verify admin status in `admin_users` table
5. Load data with proper RLS context

### During Upload
1. Verify authentication immediately before upload
2. Check if user exists and is logged in
3. Proceed with upload if authenticated
4. Show error message if not authenticated

## Troubleshooting

### Issue: "No authenticated user found"
**Cause**: Component loads before AuthContext initializes
**Solution**: Added 100ms delay in `checkUserAndLoadSteps()`

### Issue: Upload fails silently
**Cause**: Missing authentication check before storage operation
**Solution**: Added explicit `getUser()` check with error handling

### Issue: Image doesn't appear after upload
**Cause**: State not updated after upload completes
**Solution**: Update all state variables and reload data from database

### Issue: Console warnings about authentication
**Cause**: Multiple components checking auth simultaneously
**Solution**: These warnings are informational and don't affect functionality

## Image URL Format
```
https://[supabase-project].supabase.co/storage/v1/object/public/calculator-content-images/option-[id]-[timestamp].[ext]
```

## Best Practices

1. **Always check authentication** before attempting uploads
2. **Use descriptive filenames** with IDs and timestamps
3. **Set appropriate cache headers** (3600 seconds = 1 hour)
4. **Update database immediately** after successful upload
5. **Reload fresh data** from database to verify changes
6. **Show loading states** during upload process
7. **Provide clear error messages** when uploads fail
8. **Log all steps** for debugging purposes

## Security Considerations

1. **RLS Enabled**: All tables have Row Level Security enabled
2. **Admin-Only Writes**: Only admin users can upload/modify images
3. **Public Read**: Images are publicly viewable (required for calculator)
4. **File Type Validation**: Client-side validation for image types
5. **Authentication Required**: Must be logged in to upload

## Testing Checklist

- [ ] User is logged in as admin
- [ ] Can select image file
- [ ] Upload progress indicator appears
- [ ] Image uploads to storage successfully
- [ ] Database updates with correct URL
- [ ] Image appears in UI immediately
- [ ] Can replace existing image
- [ ] Can delete image
- [ ] Error messages appear for failures
- [ ] Console logs show detailed progress

## Console Log Format

```
📤 Starting image upload... { fileName, fileSize, fileType, optionId }
✅ User authenticated: user@example.com
📁 Uploading to storage: filename.jpg
✅ Upload successful, getting public URL...
🔗 Public URL: https://...
💾 Updating database with new image URL...
✅ Database updated successfully
🎉 Image upload complete!
```

## Support

If image uploads are still not working:
1. Check browser console for detailed error logs
2. Verify user is logged in (check "Logged in as" in header)
3. Verify admin status in `admin_users` table
4. Check storage bucket policies
5. Verify RLS policies on tables
6. Try hard refresh (Ctrl+Shift+R)
