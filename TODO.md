# TODO: Fix Snackbar Crashing App

## Issue Analysis
- App crashes when snackbar appears
- Likely due to Get.snackbar being called after navigation (Get.offAllNamed)
- BuildContext becomes invalid after navigation

## Files to Fix
- [ ] lib/controllers/HomeController.dart - logout() method
- [ ] lib/controllers/LoginApiController.dart - signOut() method
- [ ] lib/controllers/RegisterApiController.dart - register() method (after navigation)
- [ ] lib/components/showcard.dart - toggleBookmark snackbar
- [ ] lib/components/favoriteshow.dart - remove favorite snackbar

## Solution
- Show snackbar BEFORE navigation
- Use Future.delayed for timing
- Ensure proper context availability
