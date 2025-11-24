# 📦 MongoDB Collections - Auto-Creation Guide

## ✅ Automatic Collection Creation

**Good News!** MongoDB **automatically creates collections** when you insert the first document. You **DO NOT need to create them manually**.

### How It Works:

1. **Collections are created automatically** when the first document is inserted
2. **Database is created automatically** when the first collection is created
3. **No manual setup required!**

---

## 📊 Collections Created Automatically

### When Collections Are Created:

| Collection | Created When | Example |
|------------|--------------|---------|
| `field_events` | User logs first field visit/inspection | `POST /api/events` |
| `points_history` | User earns first points | After event validation |
| `rewards` | Admin creates first reward | `POST /api/admin/rewards` |
| `reward_redemptions` | User redeems first reward | `POST /api/rewards/redeem` |
| `users` | **NOT automatically created** | Only if backend syncs from Supabase |
| `fields` | User registers first field | When field polygon is saved |

---

## 🔍 Check Collections in MongoDB Compass

### Step 1: Open MongoDB Compass
- Connect to: `mongodb://localhost:27017`

### Step 2: View Database
- Database: `farmpulse`
- Collections will appear as they're created

### Step 3: First Time Setup
When you first start using the app:
- **No collections exist yet** (this is normal!)
- Collections are created when:
  - User logs a field visit → `field_events` created
  - User earns points → `points_history` created
  - Admin creates reward → `rewards` created

---

## ⚠️ Important Notes

### User Registration:
- **User data is stored in Supabase** (not MongoDB)
- **MongoDB `users` collection is NOT automatically created**
- User profiles in MongoDB are only created if:
  - Backend syncs user from Supabase
  - User performs an action that requires MongoDB storage

### Current Implementation:
- Registration → **Supabase only** ✅
- Field Visit → Creates `field_events` collection ✅
- Points Earned → Creates `points_history` collection ✅
- Rewards → Creates `rewards` collection (when admin creates) ✅

---

## 🎯 Testing Collection Creation

### Test 1: Create a Field Event
1. Register and login
2. Log a field visit
3. Check MongoDB Compass → `field_events` collection appears!

### Test 2: Earn Points
1. After logging field visit
2. Check MongoDB Compass → `points_history` collection appears!

### Test 3: Create Reward (Admin)
1. Login as admin
2. Create a reward
3. Check MongoDB Compass → `rewards` collection appears!

---

## 📝 Summary

✅ **Collections are created automatically** - No manual setup needed!
✅ **Database is created automatically** - Just start using the app!
❌ **User profiles in MongoDB** - Not automatically synced (only in Supabase)

**Just use the app and MongoDB will create everything automatically!** 🎉

