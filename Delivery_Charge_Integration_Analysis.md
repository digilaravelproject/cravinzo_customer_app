# Delivery Charge Integration Analysis for New 6KM Business Rule

## Executive Summary

This document provides a comprehensive analysis of the current delivery charge calculation system in the StackFood Flutter app and outlines the integration strategy for the new business rule: **First 3km paid by Admin, next 3km by Restaurant, remaining by Customer**.

## Current Delivery Charge Calculation Flow

### 1. Key Components

#### **CheckoutController.getExtraCharge()**
- **Location**: `lib/features/checkout/controllers/checkout_controller.dart:getExtraCharge()`
- **Purpose**: Calls API to get vehicle-specific extra charges
- **API Endpoint**: `/api/v1/vehicle/extra_charge?distance={distance}`
- **Returns**: Additional charges based on distance and vehicle type

#### **CheckoutScreen._getDeliveryCharge()**
- **Location**: `lib/features/checkout/screens/checkout_screen.dart:_getDeliveryCharge()`
- **Purpose**: Main delivery charge calculation logic
- **Parameters**: 
  - `restaurant`: Restaurant object with delivery settings
  - `checkoutController`: Controller with distance and extra charge data
  - `returnDeliveryCharge`: Boolean to return delivery charge vs base charge
  - `returnMaxCodOrderAmount`: Boolean to return COD limit

### 2. Current Calculation Logic

```dart
// Base calculation
double perKmCharge = restaurant.selfDeliverySystem == 1 
    ? restaurant.perKmShippingCharge 
    : zoneData.perKmShippingCharge;

double minimumCharge = restaurant.selfDeliverySystem == 1 
    ? restaurant.minimumShippingCharge 
    : zoneData.minimumShippingCharge;

double maximumCharge = restaurant.selfDeliverySystem == 1 
    ? restaurant.maximumShippingCharge 
    : zoneData.maximumShippingCharge;

// Core calculation
double deliveryCharge = distance * perKmCharge;

// Apply minimum charge
if(deliveryCharge < minimumCharge) {
    deliveryCharge = minimumCharge;
}

// Add extra charges (vehicle-specific)
if(restaurant.selfDeliverySystem == 0 && extraCharge != null) {
    deliveryCharge = deliveryCharge + extraCharge;
}

// Apply maximum charge cap
if(maximumCharge != null && deliveryCharge > maximumCharge) {
    deliveryCharge = maximumCharge;
}

// Add bad weather charges
if(restaurant.selfDeliverySystem == 0 && zoneData.increasedDeliveryFeeStatus == 1) {
    deliveryCharge = deliveryCharge + (deliveryCharge * (zoneData.increasedDeliveryFee/100));
}

// Apply free delivery rules
if(various_free_delivery_conditions) {
    deliveryCharge = 0;
}
```

### 3. Distance Calculation

#### **CheckoutController.getDistanceInKM()**
- **Location**: `lib/features/checkout/controllers/checkout_controller.dart:getDistanceInKM()`
- **API Call**: `/api/v1/distance-matrix?origin_lat={lat}&origin_lng={lng}&destination_lat={lat}&destination_lng={lng}&mode=WALK`
- **Fallback**: Uses `Geolocator.distanceBetween()` if API fails
- **Returns**: Distance in kilometers (Restaurant → Customer distance = B distance)

## Integration Strategy for New 6KM Business Rule

### 1. Recommended Integration Point

**Primary Integration Location**: `CheckoutScreen._getDeliveryCharge()` method

**Rationale**:
- Central location for all delivery charge calculations
- Already has access to distance, restaurant, and zone data
- Maintains existing architecture patterns
- Easy to test and validate

### 2. Integration Approach

#### **Option A: Direct Integration (Recommended)**

Add the new logic as a separate calculation step in `_getDeliveryCharge()`:

```dart
// Add after existing calculation but before free delivery checks
double customerChargeOnly = _calculateCustomerPortionOnly(
    distance: checkoutController.distance!,
    perKmCharge: perKmCharge,
    minimumCharge: minimumCharge,
    maximumCharge: maximumCharge
);

// Use customerChargeOnly instead of deliveryCharge for customer billing
```

#### **Option B: Helper Method Integration**

Create a new helper method in `CheckoutHelper` class:

```dart
// lib/helper/checkout_helper.dart
class CheckoutHelper {
    static double calculateCustomerDeliveryPortion({
        required double totalDistance,
        required double perKmRate,
        required double minimumCharge,
        double? maximumCharge,
    }) {
        // Implementation of 6km rule logic
    }
}
```

### 3. Detailed Implementation Strategy

#### **Step 1: Create New Calculation Method**

```dart
double _calculateCustomerPortionOnly({
    required double distance,
    required double perKmCharge,
    required double minimumCharge,
    double? maximumCharge,
}) {
    const double ADMIN_COVERS_KM = 3.0;
    const double RESTAURANT_COVERS_KM = 3.0;
    const double TOTAL_COVERED_KM = ADMIN_COVERS_KM + RESTAURANT_COVERS_KM;
    
    double customerDistance = 0.0;
    
    if (distance > TOTAL_COVERED_KM) {
        customerDistance = distance - TOTAL_COVERED_KM;
    }
    
    double customerCharge = customerDistance * perKmCharge;
    
    // Apply minimum charge logic (may need business rule clarification)
    if (customerCharge > 0 && customerCharge < minimumCharge) {
        customerCharge = minimumCharge;
    }
    
    // Apply maximum charge cap
    if (maximumCharge != null && customerCharge > maximumCharge) {
        customerCharge = maximumCharge;
    }
    
    return customerCharge;
}
```

#### **Step 2: Integration Points**

**Primary Integration**: In `_getDeliveryCharge()` method:

```dart
// Replace existing calculation with:
double deliveryCharge;
double charge;

if (USE_NEW_6KM_RULE) { // Feature flag
    deliveryCharge = _calculateCustomerPortionOnly(
        distance: checkoutController.distance!,
        perKmCharge: perKmCharge,
        minimumCharge: minimumCharge,
        maximumCharge: maximumCharge,
    );
    charge = deliveryCharge;
} else {
    // Existing logic
    deliveryCharge = checkoutController.distance! * perKmCharge;
    charge = checkoutController.distance! * perKmCharge;
    
    if(deliveryCharge < minimumCharge) {
        deliveryCharge = minimumCharge;
        charge = minimumCharge;
    }
}

// Continue with existing extra charges, bad weather, etc.
```

### 4. Files Requiring Modification

#### **Primary Files**:
1. **`lib/features/checkout/screens/checkout_screen.dart`**
   - Modify `_getDeliveryCharge()` method
   - Add new `_calculateCustomerPortionOnly()` method

#### **Secondary Files** (if using helper approach):
2. **`lib/helper/checkout_helper.dart`** (create if doesn't exist)
   - Add static helper methods for 6km rule calculations

#### **Configuration Files**:
3. **`lib/util/app_constants.dart`**
   - Add feature flag: `static const bool USE_NEW_6KM_DELIVERY_RULE = false;`
   - Add constants: `static const double ADMIN_COVERS_KM = 3.0;`

### 5. Testing Strategy

#### **Unit Tests**:
- Test `_calculateCustomerPortionOnly()` with various distance scenarios:
  - Distance < 3km (customer pays 0)
  - Distance = 3km (customer pays 0)  
  - Distance = 6km (customer pays 0)
  - Distance = 7km (customer pays for 1km)
  - Distance = 10km (customer pays for 4km)

#### **Integration Tests**:
- Test complete checkout flow with new calculation
- Verify UI displays correct customer charges
- Test with different restaurant delivery settings

### 6. Business Logic Clarifications Needed

1. **Minimum Charge Application**: 
   - Should minimum charge apply to customer portion only?
   - Or should it apply to the total delivery charge?

2. **Maximum Charge Application**:
   - Should maximum charge cap the customer portion?
   - Or should it cap the total delivery charge?

3. **Extra Charges (Vehicle/Weather)**:
   - Should these be added to customer portion?
   - Or should they be covered by admin/restaurant?

4. **Free Delivery Rules**:
   - How do existing free delivery rules interact with 6km rule?
   - Should free delivery override the 6km rule?

### 7. Implementation Phases

#### **Phase 1: Core Logic Implementation**
- Add `_calculateCustomerPortionOnly()` method
- Implement feature flag
- Add unit tests

#### **Phase 2: Integration**
- Modify `_getDeliveryCharge()` method
- Add integration tests
- Test with existing checkout flow

#### **Phase 3: Validation & Rollout**
- Test with real restaurant data
- Validate against business requirements
- Gradual rollout with feature flag

## Conclusion

The integration of the new 6km delivery charge rule can be cleanly implemented within the existing architecture. The recommended approach maintains code clarity, testability, and allows for easy rollback through feature flags. The primary integration point in `_getDeliveryCharge()` provides the necessary access to all required data while preserving the existing calculation flow for other scenarios.

**Next Steps**:
1. Clarify business logic questions above
2. Implement core calculation method
3. Add comprehensive tests
4. Integrate with existing checkout flow
5. Validate with stakeholders before production deployment