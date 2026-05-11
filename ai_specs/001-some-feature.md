### Пример фичи. Не реализовать!


# Feature: Offer Map Screen (Customer App)

## Context
Read: ai_docs/ARCHITECTURE.md, ai_docs/FIRESTORE_SCHEMA.md, ai_docs/GEOLOCATION.md

## What
Map screen showing available offers near the customer's location.
This is the main discovery screen of the customer app.

## User Flow
1. Screen opens → request location permission
2. If granted → center map on user's location, load offers within 5km
3. If denied → center on Almaty (43.2380, 76.9450), show banner "Включите геолокацию"
4. Each offer = marker on map
5. Tap marker → show bottom sheet with offer preview (photo, store name, price, pickup window)
6. Tap bottom sheet → navigate to /offer/:offerId detail screen
7. Toggle button switches between Map and List views

## Technical Constraints
- Use google_maps_flutter (not Yandex Maps — Google works in KZ)
- Query offers via geoflutterfire_plus (see ai_docs/GEOLOCATION.md)
- Filter: status == "available", date == today
- State management: Riverpod
- Routing: GoRouter

## Data Source
Collection: /offers
Fields needed: offerId, storeName, storeAddress, discountedPrice, 
originalPrice, pickupStart, pickupEnd, quantityRemaining, 
location (GeoPoint), geohash, photoUrl

## Out of Scope (do NOT implement)
- Category filters (Phase 2)
- Favorites button (Phase 2)
- Search by store name
- Offer creation/editing (that's Business App)

## Acceptance Criteria
- Map renders with markers within 2 seconds on 4G
- Marker count badge shows quantityRemaining
- Bottom sheet shows strikethrough originalPrice and discountedPrice
- List view shows the same data as cards sorted by distance
- Location permission denial does not crash the app