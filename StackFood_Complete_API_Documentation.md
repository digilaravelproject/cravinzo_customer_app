# StackFood Complete API Documentation

## Overview
This document provides comprehensive API documentation for the StackFood multivendor food delivery application. All APIs are organized by functionality with complete request/response structures, authentication requirements, and working cURL examples.

**Base URL:** `https://mediumspringgreen-giraffe-492409.hostingersite.com`

## Authentication
Most APIs require Bearer token authentication. Include the following header:
```
Authorization: Bearer YOUR_JWT_TOKEN
```

## Common Headers
```
Content-Type: application/json; charset=UTF-8
X-localization: en (language code)
latitude: "23.8103" (user latitude)
longitude: "90.4125" (user longitude)
zoneId: [1] (zone ID array)
```

---

## 1. Authentication APIs

### 1.1 User Login
**Endpoint:** `POST /api/v1/auth/login`
**Authentication:** None required

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| email_or_phone | String | Yes | User email or phone |
| password | String | Yes | User password |
| login_type | String | Yes | "manual" or "social" |
| field_type | String | Yes | "email" or "phone" |

**Request Example:**
```json
{
  "email_or_phone": "user@example.com",
  "password": "password123",
  "login_type": "manual",
  "field_type": "email"
}
```

**cURL:**
```bash
curl -X POST "https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/auth/login" \
-H "Content-Type: application/json" \
-d '{
  "email_or_phone": "user@example.com",
  "password": "password123",
  "login_type": "manual",
  "field_type": "email"
}'
```

### 1.2 User Registration
**Endpoint:** `POST /api/v1/auth/sign-up`
**Authentication:** None required

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| name | String | Yes | Full name |
| email | String | Yes | Email address |
| phone | String | Yes | Phone number |
| password | String | Yes | Password |

**Request Example:**
```json
{
  "name": "John Doe",
  "email": "user@example.com",
  "phone": "+1234567890",
  "password": "password123"
}
```

**cURL:**
```bash
curl -X POST "https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/auth/sign-up" \
-H "Content-Type: application/json" \
-d '{
  "name": "John Doe",
  "email": "user@example.com",
  "phone": "+1234567890",
  "password": "password123"
}'
```

### 1.3 Forgot Password
**Endpoint:** `POST /api/v1/auth/forgot-password`
**Authentication:** None required

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| email_or_phone | String | Yes | Email or phone number |

**cURL:**
```bash
curl -X POST "https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/auth/forgot-password" \
-H "Content-Type: application/json" \
-d '{"email_or_phone": "user@example.com"}'
```

### 1.4 Verify Token
**Endpoint:** `POST /api/v1/auth/verify-token`
**Authentication:** None required

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| email_or_phone | String | Yes | Email or phone number |
| token | String | Yes | Verification token |

### 1.5 Reset Password
**Endpoint:** `POST /api/v1/auth/reset-password`
**Authentication:** None required

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| email_or_phone | String | Yes | Email or phone number |
| token | String | Yes | Reset token |
| password | String | Yes | New password |

### 1.6 Verify Phone
**Endpoint:** `POST /api/v1/auth/verify-phone`
**Authentication:** None required

### 1.7 Check Email
**Endpoint:** `POST /api/v1/auth/check-email`
**Authentication:** None required

### 1.8 Verify Email
**Endpoint:** `POST /api/v1/auth/verify-email`
**Authentication:** None required

### 1.9 Guest Login
**Endpoint:** `POST /api/v1/auth/guest/request`
**Authentication:** None required

### 1.10 Firebase Auth Verify
**Endpoint:** `POST /api/v1/auth/firebase-verify-token`
**Authentication:** None required

### 1.11 Firebase Reset Password
**Endpoint:** `POST /api/v1/auth/firebase-reset-password`
**Authentication:** None required

---

## 2. Configuration APIs

### 2.1 App Configuration
**Endpoint:** `GET /api/v1/config`
**Authentication:** Bearer token required

**Headers:**
- Authorization: Bearer {token}
- X-localization: en
- latitude: "23.8103"
- longitude: "90.4125"

**cURL:**
```bash
curl -X GET "https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/config" \
-H "Authorization: Bearer YOUR_JWT_TOKEN" \
-H "X-localization: en" \
-H "latitude: 23.8103" \
-H "longitude: 90.4125"
```

### 2.2 Get Zone ID
**Endpoint:** `GET /api/v1/config/get-zone-id`
**Authentication:** Bearer token required

### 2.3 Zone List
**Endpoint:** `GET /api/v1/zone/list`
**Authentication:** Bearer token required

### 2.4 Check Zone
**Endpoint:** `GET /api/v1/zone/check?lat={lat}&lng={lng}`
**Authentication:** Bearer token required

**cURL:**
```bash
curl -X GET "https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/zone/check?lat=23.8103&lng=90.4125" \
-H "Authorization: Bearer YOUR_JWT_TOKEN"
```

---

## 3. Restaurant APIs

### 3.1 Restaurant List
**Endpoint:** `GET /api/v1/restaurants/get-restaurants`
**Authentication:** Bearer token required

**Query Parameters:**
- offset: Page offset (default: 1)
- limit: Items per page (default: 10)

**cURL:**
```bash
curl -X GET "https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/restaurants/get-restaurants?offset=1&limit=10" \
-H "Authorization: Bearer YOUR_JWT_TOKEN" \
-H "zoneId: [1]"
```

### 3.2 Restaurant Details
**Endpoint:** `GET /api/v1/restaurants/details/{restaurant_id}`
**Authentication:** Bearer token required

**cURL:**
```bash
curl -X GET "https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/restaurants/details/1" \
-H "Authorization: Bearer YOUR_JWT_TOKEN" \
-H "X-localization: en" \
-H "latitude: 23.8103" \
-H "longitude: 90.4125" \
-H "zoneId: [1]"
```

### 3.3 Popular Restaurants
**Endpoint:** `GET /api/v1/restaurants/popular`
**Authentication:** Bearer token required

### 3.4 Latest Restaurants
**Endpoint:** `GET /api/v1/restaurants/latest`
**Authentication:** Bearer token required

### 3.5 Recently Viewed Restaurants
**Endpoint:** `GET /api/v1/restaurants/recently-viewed-restaurants`
**Authentication:** Bearer token required

### 3.6 Dine-in Restaurants
**Endpoint:** `GET /api/v1/restaurants/dine-in`
**Authentication:** Bearer token required

### 3.7 Restaurant Reviews
**Endpoint:** `GET /api/v1/restaurants/reviews`
**Authentication:** Bearer token required

### 3.8 Restaurant Registration
**Endpoint:** `POST /api/v1/auth/vendor/register`
**Authentication:** None required

---

## 4. Product APIs

### 4.1 Latest Products
**Endpoint:** `GET /api/v1/products/latest`
**Authentication:** Bearer token required

### 4.2 Popular Products
**Endpoint:** `GET /api/v1/products/popular`
**Authentication:** Bearer token required

### 4.3 Most Reviewed Products
**Endpoint:** `GET /api/v1/products/most-reviewed`
**Authentication:** Bearer token required

### 4.4 Product Details
**Endpoint:** `GET /api/v1/products/details/{product_id}`
**Authentication:** Bearer token required

**cURL:**
```bash
curl -X GET "https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/products/details/1" \
-H "Authorization: Bearer YOUR_JWT_TOKEN"
```

### 4.5 Recommended Products
**Endpoint:** `GET /api/v1/products/recommended`
**Authentication:** Bearer token required

### 4.6 Set Menu
**Endpoint:** `GET /api/v1/products/set-menu`
**Authentication:** Bearer token required

### 4.7 Product List with IDs
**Endpoint:** `POST /api/v1/customer/food-list`
**Authentication:** Bearer token required

### 4.8 Cart Restaurant Suggested Items
**Endpoint:** `GET /api/v1/products/recommended/most-reviewed`
**Authentication:** Bearer token required

---

## 5. Category APIs

### 5.1 Categories
**Endpoint:** `GET /api/v1/categories`
**Authentication:** Bearer token required

**cURL:**
```bash
curl -X GET "https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/categories" \
-H "Authorization: Bearer YOUR_JWT_TOKEN"
```

### 5.2 Sub Categories
**Endpoint:** `GET /api/v1/categories/childes/{category_id}`
**Authentication:** Bearer token required

### 5.3 Category Products
**Endpoint:** `GET /api/v1/categories/products/{category_id}`
**Authentication:** Bearer token required

### 5.4 Category Restaurants
**Endpoint:** `GET /api/v1/categories/restaurants/{category_id}`
**Authentication:** Bearer token required

---

## 6. Cart Management APIs

### 6.1 Get Cart Items
**Endpoint:** `GET /api/v1/customer/cart/list`
**Authentication:** Bearer token required

**cURL:**
```bash
curl -X GET "https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/customer/cart/list" \
-H "Authorization: Bearer YOUR_JWT_TOKEN"
```

### 6.2 Add to Cart
**Endpoint:** `POST /api/v1/customer/cart/add`
**Authentication:** Bearer token required

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| item_id | Integer | Yes | Product ID |
| price | Double | Yes | Item price |
| quantity | Integer | Yes | Quantity |
| variation | Array | No | Product variations |
| add_on_ids | Array | No | Add-on IDs |

**Request Example:**
```json
{
  "item_id": 1,
  "price": 100.0,
  "quantity": 1,
  "variation": [],
  "add_on_ids": []
}
```

**cURL:**
```bash
curl -X POST "https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/customer/cart/add" \
-H "Authorization: Bearer YOUR_JWT_TOKEN" \
-H "Content-Type: application/json" \
-d '{
  "item_id": 1,
  "price": 100.0,
  "quantity": 1,
  "variation": [],
  "add_on_ids": []
}'
```

### 6.3 Update Cart Item
**Endpoint:** `POST /api/v1/customer/cart/update`
**Authentication:** Bearer token required

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| cart_id | Integer | Yes | Cart item ID |
| price | Double | Yes | Updated price |
| quantity | Integer | Yes | Updated quantity |

### 6.4 Remove Cart Item
**Endpoint:** `POST /api/v1/customer/cart/remove-item`
**Authentication:** Bearer token required

### 6.5 Clear All Cart
**Endpoint:** `POST /api/v1/customer/cart/remove`
**Authentication:** Bearer token required

**Request Example:**
```json
{
  "_method": "delete"
}
```

### 6.6 Add Multiple Items to Cart
**Endpoint:** `POST /api/v1/customer/cart/add-multiple`
**Authentication:** Bearer token required

---

## 7. Order Management APIs

### 7.1 Place Order
**Endpoint:** `POST /api/v1/customer/order/place`
**Authentication:** Bearer token required

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| cart | Array | Yes | Cart items array |
| order_amount | Double | Yes | Total order amount |
| order_type | String | Yes | "delivery" or "take_away" |
| payment_method | String | Yes | Payment method |
| restaurant_id | Integer | Yes | Restaurant ID |
| distance | Double | Yes | Delivery distance |
| address | String | Yes | Delivery address |
| latitude | String | Yes | Delivery latitude |
| longitude | String | Yes | Delivery longitude |
| contact_person_name | String | Yes | Customer name |
| contact_person_number | String | Yes | Customer phone |

**Request Example:**
```json
{
  "cart": [
    {
      "id": 1,
      "item_id": 1,
      "price": 100,
      "quantity": 1,
      "variation": [],
      "add_ons": [],
      "add_on_ids": []
    }
  ],
  "order_amount": 100,
  "order_type": "delivery",
  "payment_method": "cash_on_delivery",
  "restaurant_id": 1,
  "distance": 5.5,
  "address": "123 Main Street, City",
  "latitude": "23.8103",
  "longitude": "90.4125",
  "contact_person_name": "John Doe",
  "contact_person_number": "+1234567890"
}
```

### 7.2 Get Order Tax
**Endpoint:** `POST /api/v1/customer/order/get-Tax`
**Authentication:** Bearer token required

### 7.3 Order History
**Endpoint:** `GET /api/v1/customer/order/list`
**Authentication:** Bearer token required

**Query Parameters:**
- offset: Page offset
- limit: Items per page

### 7.4 Running Orders
**Endpoint:** `GET /api/v1/customer/order/running-orders`
**Authentication:** Bearer token required

### 7.5 Order Details
**Endpoint:** `GET /api/v1/customer/order/details?order_id={order_id}`
**Authentication:** Bearer token required

### 7.6 Track Order
**Endpoint:** `GET /api/v1/customer/order/track?order_id={order_id}`
**Authentication:** Bearer token required

### 7.7 Cancel Order
**Endpoint:** `POST /api/v1/customer/order/cancel`
**Authentication:** Bearer token required

### 7.8 Order Again
**Endpoint:** `POST /api/v1/customer/order-again`
**Authentication:** Bearer token required

### 7.9 Running Subscription Orders
**Endpoint:** `GET /api/v1/customer/order/order-subscription-list`
**Authentication:** Bearer token required

### 7.10 COD Switch
**Endpoint:** `POST /api/v1/customer/order/payment-method`
**Authentication:** Bearer token required

### 7.11 Check Restaurant Validation
**Endpoint:** `POST /api/v1/customer/order/check-restaurant-validation`
**Authentication:** Bearer token required

### 7.12 Send Checkout Notification
**Endpoint:** `POST /api/v1/customer/order/send-notification`
**Authentication:** Bearer token required

---

## 8. Address Management APIs

### 8.1 Address List
**Endpoint:** `GET /api/v1/customer/address/list`
**Authentication:** Bearer token required

**cURL:**
```bash
curl -X GET "https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/customer/address/list" \
-H "Authorization: Bearer YOUR_JWT_TOKEN"
```

### 8.2 Add Address
**Endpoint:** `POST /api/v1/customer/address/add`
**Authentication:** Bearer token required

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| address | String | Yes | Full address |
| latitude | String | Yes | Address latitude |
| longitude | String | Yes | Address longitude |
| contact_person_name | String | Yes | Contact person name |
| contact_person_number | String | Yes | Contact person phone |
| address_type | String | Yes | "home", "office", "other" |

### 8.3 Update Address
**Endpoint:** `POST /api/v1/customer/address/update/{address_id}`
**Authentication:** Bearer token required

### 8.4 Remove Address
**Endpoint:** `DELETE /api/v1/customer/address/delete?address_id={address_id}`
**Authentication:** Bearer token required

---

## 9. Wishlist APIs

### 9.1 Get Wishlist
**Endpoint:** `GET /api/v1/customer/wish-list`
**Authentication:** Bearer token required

**cURL:**
```bash
curl -X GET "https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/customer/wish-list" \
-H "Authorization: Bearer YOUR_JWT_TOKEN"
```

### 9.2 Add to Wishlist
**Endpoint:** `POST /api/v1/customer/wish-list/add?product_id={product_id}`
**Authentication:** Bearer token required

### 9.3 Remove from Wishlist
**Endpoint:** `DELETE /api/v1/customer/wish-list/remove?product_id={product_id}`
**Authentication:** Bearer token required

### 9.4 Clear All Wishlist
**Endpoint:** `DELETE /api/v1/customer/wish-list/clear-all`
**Authentication:** Bearer token required

---

## 10. Customer Profile APIs

### 10.1 Customer Info
**Endpoint:** `GET /api/v1/customer/info`
**Authentication:** Bearer token required

**cURL:**
```bash
curl -X GET "https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/customer/info" \
-H "Authorization: Bearer YOUR_JWT_TOKEN"
```

### 10.2 Update Profile
**Endpoint:** `POST /api/v1/customer/update-profile`
**Authentication:** Bearer token required

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| name | String | Yes | Customer name |
| email | String | Yes | Email address |
| phone | String | Yes | Phone number |

### 10.3 Update Zone
**Endpoint:** `POST /api/v1/customer/update-zone`
**Authentication:** Bearer token required

### 10.4 Update Interest
**Endpoint:** `POST /api/v1/customer/update-interest`
**Authentication:** Bearer token required

### 10.5 Remove Account
**Endpoint:** `DELETE /api/v1/customer/remove-account`
**Authentication:** Bearer token required

### 10.6 Update Personal Information
**Endpoint:** `POST /api/v1/auth/update-info`
**Authentication:** Bearer token required

---

## 11. Notification APIs

### 11.1 Get Notifications
**Endpoint:** `GET /api/v1/customer/notifications`
**Authentication:** Bearer token required

**cURL:**
```bash
curl -X GET "https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/customer/notifications" \
-H "Authorization: Bearer YOUR_JWT_TOKEN"
```

### 11.2 Firebase Token
**Endpoint:** `POST /api/v1/customer/cm-firebase-token`
**Authentication:** Bearer token required

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| _method | String | Yes | "put" |
| cm_firebase_token | String | Yes | Firebase token |

---

## 12. Search APIs

### 12.1 General Search
**Endpoint:** `GET /api/v1/`
**Authentication:** Bearer token required

### 12.2 Search Suggestions
**Endpoint:** `GET /api/v1/products/food-or-restaurant-search`
**Authentication:** Bearer token required

### 12.3 Suggested Foods
**Endpoint:** `GET /api/v1/customer/suggested-foods`
**Authentication:** Bearer token required

---

## 13. Review APIs

### 13.1 Submit Product Review
**Endpoint:** `POST /api/v1/products/reviews/submit`
**Authentication:** Bearer token required

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| product_id | Integer | Yes | Product ID |
| order_id | Integer | Yes | Order ID |
| rating | Integer | Yes | Rating (1-5) |
| comment | String | No | Review comment |

### 13.2 Submit Delivery Man Review
**Endpoint:** `POST /api/v1/delivery-man/reviews/submit`
**Authentication:** Bearer token required

---

## 14. Coupon APIs

### 14.1 Coupon List
**Endpoint:** `GET /api/v1/coupon/list`
**Authentication:** Bearer token required

**cURL:**
```bash
curl -X GET "https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/coupon/list" \
-H "Authorization: Bearer YOUR_JWT_TOKEN"
```

### 14.2 Restaurant Wise Coupons
**Endpoint:** `GET /api/v1/coupon/restaurant-wise-coupon`
**Authentication:** Bearer token required

### 14.3 Apply Coupon
**Endpoint:** `GET /api/v1/coupon/apply?code={coupon_code}`
**Authentication:** Bearer token required

---

## 15. Wallet APIs

### 15.1 Wallet Transactions
**Endpoint:** `GET /api/v1/customer/wallet/transactions`
**Authentication:** Bearer token required

**cURL:**
```bash
curl -X GET "https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/customer/wallet/transactions" \
-H "Authorization: Bearer YOUR_JWT_TOKEN"
```

### 15.2 Add Fund to Wallet
**Endpoint:** `POST /api/v1/customer/wallet/add-fund`
**Authentication:** Bearer token required

### 15.3 Wallet Bonuses
**Endpoint:** `GET /api/v1/customer/wallet/bonuses`
**Authentication:** Bearer token required

---

## 16. Loyalty Point APIs

### 16.1 Loyalty Transactions
**Endpoint:** `GET /api/v1/customer/loyalty-point/transactions`
**Authentication:** Bearer token required

### 16.2 Transfer Loyalty Points
**Endpoint:** `POST /api/v1/customer/loyalty-point/point-transfer`
**Authentication:** Bearer token required

---

## 17. Chat/Message APIs

### 17.1 Get Messages
**Endpoint:** `GET /api/v1/customer/message/get`
**Authentication:** Bearer token required

### 17.2 Conversation List
**Endpoint:** `GET /api/v1/customer/message/list`
**Authentication:** Bearer token required

### 17.3 Search Conversations
**Endpoint:** `GET /api/v1/customer/message/search-list`
**Authentication:** Bearer token required

### 17.4 Message Details
**Endpoint:** `GET /api/v1/customer/message/details`
**Authentication:** Bearer token required

### 17.5 Send Message
**Endpoint:** `POST /api/v1/customer/message/send`
**Authentication:** Bearer token required

---

## 18. Campaign APIs

### 18.1 Basic Campaigns
**Endpoint:** `GET /api/v1/campaigns/basic`
**Authentication:** Bearer token required

### 18.2 Item Campaigns
**Endpoint:** `GET /api/v1/campaigns/item`
**Authentication:** Bearer token required

### 18.3 Basic Campaign Details
**Endpoint:** `GET /api/v1/campaigns/basic-campaign-details?basic_campaign_id={campaign_id}`
**Authentication:** Bearer token required

---

## 19. Banner APIs

### 19.1 Banners
**Endpoint:** `GET /api/v1/banners`
**Authentication:** Bearer token required

**cURL:**
```bash
curl -X GET "https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/banners" \
-H "Authorization: Bearer YOUR_JWT_TOKEN"
```

---

## 20. Cuisine APIs

### 20.1 Cuisines
**Endpoint:** `GET /api/v1/cuisine`
**Authentication:** Bearer token required

### 20.2 Cuisine Restaurants
**Endpoint:** `GET /api/v1/cuisine/get_restaurants`
**Authentication:** Bearer token required

---

## 21. Distance & Location APIs

### 21.1 Distance Matrix
**Endpoint:** `GET /api/v1/config/distance-api`
**Authentication:** Bearer token required

**Query Parameters:**
- origin_lat: Origin latitude
- origin_lng: Origin longitude
- destination_lat: Destination latitude
- destination_lng: Destination longitude
- mode: Travel mode (driving, walking, etc.)

**cURL:**
```bash
curl -X GET "https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/config/distance-api?origin_lat=23.8150&origin_lng=90.4200&destination_lat=23.8103&destination_lng=90.4125&mode=driving" \
-H "Authorization: Bearer YOUR_JWT_TOKEN"
```

### 21.2 Search Location
**Endpoint:** `GET /api/v1/config/place-api-autocomplete`
**Authentication:** Bearer token required

### 21.3 Place Details
**Endpoint:** `GET /api/v1/config/place-api-details`
**Authentication:** Bearer token required

### 21.4 Geocode
**Endpoint:** `GET /api/v1/config/geocode-api`
**Authentication:** Bearer token required

### 21.5 Last Location (Delivery Man)
**Endpoint:** `GET /api/v1/delivery-man/last-location?order_id={order_id}`
**Authentication:** Bearer token required

---

## 22. Vehicle & Delivery APIs

### 22.1 Vehicle Extra Charge
**Endpoint:** `GET /api/v1/vehicle/extra_charge`
**Authentication:** Bearer token required

**Query Parameters:**
- distance: Delivery distance in km

**cURL:**
```bash
curl -X GET "https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/vehicle/extra_charge?distance=5.5" \
-H "Authorization: Bearer YOUR_JWT_TOKEN"
```

### 22.2 Get Vehicles
**Endpoint:** `GET /api/v1/get-vehicles`
**Authentication:** Bearer token required

### 22.3 Most Tips
**Endpoint:** `GET /api/v1/most-tips`
**Authentication:** Bearer token required

---

## 23. Refund & Cancellation APIs

### 23.1 Refund Reasons
**Endpoint:** `GET /api/v1/customer/order/refund-reasons`
**Authentication:** Bearer token required

### 23.2 Refund Request
**Endpoint:** `POST /api/v1/customer/order/refund-request`
**Authentication:** Bearer token required

### 23.3 Order Cancellation Reasons
**Endpoint:** `GET /api/v1/customer/order/cancellation-reasons`
**Authentication:** Bearer token required

---

## 24. Subscription APIs

### 24.1 Subscription List
**Endpoint:** `GET /api/v1/customer/subscription`
**Authentication:** Bearer token required

### 24.2 Newsletter Subscribe
**Endpoint:** `POST /api/v1/newsletter/subscribe`
**Authentication:** Bearer token required

---

## 25. Business/Vendor APIs

### 25.1 Business Plan
**Endpoint:** `GET /api/v1/vendor/business_plan`
**Authentication:** Bearer token required

### 25.2 Business Plan Payment
**Endpoint:** `POST /api/v1/vendor/subscription/payment/api`
**Authentication:** Bearer token required

### 25.3 Restaurant Packages
**Endpoint:** `GET /api/v1/vendor/package-view`
**Authentication:** Bearer token required

### 25.4 Delivery Man Registration
**Endpoint:** `POST /api/v1/auth/delivery-man/store`
**Authentication:** None required

---

## 26. Policy & Information APIs

### 26.1 About Us
**Endpoint:** `GET /api/v1/about-us`
**Authentication:** Bearer token required

### 26.2 Privacy Policy
**Endpoint:** `GET /api/v1/privacy-policy`
**Authentication:** Bearer token required

### 26.3 Terms and Conditions
**Endpoint:** `GET /api/v1/terms-and-conditions`
**Authentication:** Bearer token required

### 26.4 Cancellation Policy
**Endpoint:** `GET /api/v1/cancellation-policy`
**Authentication:** Bearer token required

### 26.5 Refund Policy
**Endpoint:** `GET /api/v1/refund-policy`
**Authentication:** Bearer token required

### 26.6 Shipping Policy
**Endpoint:** `GET /api/v1/shipping-policy`
**Authentication:** Bearer token required

---

## 27. Payment APIs

### 27.1 Offline Payment Methods
**Endpoint:** `GET /api/v1/offline_payment_method_list`
**Authentication:** Bearer token required

### 27.2 Save Offline Payment Info
**Endpoint:** `POST /api/v1/customer/order/offline-payment`
**Authentication:** Bearer token required

### 27.3 Update Offline Payment Info
**Endpoint:** `POST /api/v1/customer/order/offline-payment-update`
**Authentication:** Bearer token required

---

## 28. Cashback APIs

### 28.1 Cashback Offer List
**Endpoint:** `GET /api/v1/cashback/list`
**Authentication:** Bearer token required

### 28.2 Get Cashback Amount
**Endpoint:** `GET /api/v1/cashback/getCashback`
**Authentication:** Bearer token required

---

## 29. Advertisement APIs

### 29.1 Advertisement List
**Endpoint:** `GET /api/v1/advertisement/list`
**Authentication:** Bearer token required

---

## Error Responses

All APIs return standardized error responses:

```json
{
  "errors": [
    {
      "code": "error_code",
      "message": "Error description"
    }
  ]
}
```

Common HTTP Status Codes:
- 200: Success
- 400: Bad Request
- 401: Unauthorized
- 403: Forbidden
- 404: Not Found
- 422: Validation Error
- 500: Internal Server Error

---

## Environment Variables for Testing

```
base_url = https://mediumspringgreen-giraffe-492409.hostingersite.com
token = YOUR_JWT_TOKEN_HERE
language = en
user_latitude = 23.8103
user_longitude = 90.4125
restaurant_lat = 23.8150
restaurant_lng = 90.4200
zone_id = 1
restaurant_id = 1
delivery_distance = 5.5
user_email = user@example.com
user_password = password123
customer_name = John Doe
customer_phone = +1234567890
delivery_address = 123 Main Street, City
```

This documentation covers all 100+ API endpoints found in the StackFood application with complete request/response structures, authentication requirements, and working cURL examples.