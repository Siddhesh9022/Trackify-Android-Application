# Trackify API Reference Guide

## Overview

This document provides a complete reference for all API endpoints used by the Trackify Flutter mobile app. The app communicates with a FastAPI backend server typically running at `http://localhost:8000`.

## Base Configuration

```dart
// In lib/services/api_service.dart
Base URL: http://localhost:8000
Timeout: 30 seconds
Content-Type: application/json
Authentication: Bearer Token (in Authorization header)
```

## Authentication Endpoints

### Login
```
POST /auth/login
```

**Request:**
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```

**Response (200 OK):**
```json
{
  "access_token": "eyJhbGciOiJIUzI1NiIs...",
  "token_type": "bearer",
  "user": {
    "id": 1,
    "email": "user@example.com",
    "name": "John Doe"
  }
}
```

**Error (401 Unauthorized):**
```json
{
  "detail": "Invalid credentials"
}
```

---

### Signup
```
POST /auth/signup
```

**Request:**
```json
{
  "email": "newuser@example.com",
  "password": "password123"
}
```

**Response (200 OK):**
```json
{
  "access_token": "eyJhbGciOiJIUzI1NiIs...",
  "token_type": "bearer",
  "user": {
    "id": 2,
    "email": "newuser@example.com"
  }
}
```

**Error (400 Bad Request):**
```json
{
  "detail": "User already exists"
}
```

---

## Expense Endpoints

### Add Expense
```
POST /expenses/add
```

**Headers:**
```
Authorization: Bearer {token}
```

**Request:**
```json
{
  "category": "Food",
  "day": 15,
  "month": 1,
  "year": 2024,
  "amount": 500.00,
  "payment_source": "cash",
  "description": "Lunch at restaurant"
}
```

**Response (201 Created):**
```json
{
  "id": 101,
  "user_id": 1,
  "category": "Food",
  "day": 15,
  "month": 1,
  "year": 2024,
  "amount": 500.0,
  "payment_source": "cash",
  "description": "Lunch at restaurant",
  "created_at": "2024-01-15T12:30:45"
}
```

---

### Get Monthly Expenses
```
GET /expenses/monthly?year=2024&month=1
```

**Headers:**
```
Authorization: Bearer {token}
```

**Response (200 OK):**
```json
{
  "expenses_list": [
    {
      "id": 101,
      "category": "Food",
      "day": 15,
      "amount": 500.0,
      "payment_source": "cash",
      "description": "Lunch"
    },
    {
      "id": 102,
      "category": "Travel",
      "day": 16,
      "amount": 200.0,
      "payment_source": "bank_1",
      "description": "Taxi"
    }
  ]
}
```

---

### Delete Expense
```
DELETE /expenses/{id}
```

**Headers:**
```
Authorization: Bearer {token}
```

**Response (200 OK):**
```json
{
  "message": "Expense deleted successfully"
}
```

---

## Income Endpoints

### Add Income
```
POST /income/add
```

**Headers:**
```
Authorization: Bearer {token}
```

**Request:**
```json
{
  "source": "Salary",
  "day": 1,
  "month": 1,
  "year": 2024,
  "amount": 50000.00,
  "description": "Monthly salary"
}
```

**Response (201 Created):**
```json
{
  "id": 201,
  "user_id": 1,
  "source": "Salary",
  "day": 1,
  "month": 1,
  "year": 2024,
  "amount": 50000.0,
  "description": "Monthly salary",
  "created_at": "2024-01-01T08:00:00"
}
```

---

### Get Monthly Income
```
GET /income/monthly?year=2024&month=1
```

**Headers:**
```
Authorization: Bearer {token}
```

**Response (200 OK):**
```json
{
  "income_list": [
    {
      "id": 201,
      "source": "Salary",
      "day": 1,
      "amount": 50000.0,
      "description": "Monthly salary"
    }
  ]
}
```

---

### Delete Income
```
DELETE /income/{id}
```

**Headers:**
```
Authorization: Bearer {token}
```

**Response (200 OK):**
```json
{
  "message": "Income deleted successfully"
}
```

---

## Bank Endpoints

### Get All Banks
```
GET /banks
```

**Headers:**
```
Authorization: Bearer {token}
```

**Response (200 OK):**
```json
{
  "banks_list": [
    {
      "id": 1,
      "user_id": 1,
      "bank_name": "HDFC Bank",
      "account_number": "1001223334445",
      "balance": 50000.0,
      "created_at": "2023-01-01T10:00:00"
    },
    {
      "id": 2,
      "user_id": 1,
      "bank_name": "ICICI Bank",
      "account_number": "2001223334445",
      "balance": 30000.0,
      "created_at": "2023-06-01T10:00:00"
    }
  ]
}
```

---

### Add Bank
```
POST /bank/add
```

**Headers:**
```
Authorization: Bearer {token}
```

**Request:**
```json
{
  "bank_name": "Axis Bank",
  "account_number": "3001223334445",
  "balance": 25000.00
}
```

**Response (201 Created):**
```json
{
  "id": 3,
  "user_id": 1,
  "bank_name": "Axis Bank",
  "account_number": "3001223334445",
  "balance": 25000.0,
  "created_at": "2024-01-20T15:30:00"
}
```

---

### Delete Bank
```
DELETE /bank/{id}
```

**Headers:**
```
Authorization: Bearer {token}
```

**Response (200 OK):**
```json
{
  "message": "Bank account deleted successfully"
}
```

---

## Savings Endpoints

### Get All Savings
```
GET /savings
```

**Headers:**
```
Authorization: Bearer {token}
```

**Response (200 OK):**
```json
{
  "savings_list": [
    {
      "id": 1,
      "user_id": 1,
      "saving_type": "SIP",
      "name": "Emergency Fund",
      "amount": 100000.0,
      "monthly_contribution": 5000.0,
      "bank_id": 1,
      "sip_day": 15,
      "purchase_date": "2023-01-01",
      "description": "Emergency savings",
      "created_at": "2023-01-01T10:00:00"
    }
  ]
}
```

---

### Add Saving
```
POST /savings/add
```

**Headers:**
```
Authorization: Bearer {token}
```

**Request:**
```json
{
  "saving_type": "SIP",
  "name": "Retirement Fund",
  "amount": 50000.0,
  "monthly_contribution": 10000.0,
  "bank_id": 1,
  "sip_day": 20,
  "description": "Long-term retirement savings"
}
```

**Response (201 Created):**
```json
{
  "id": 2,
  "user_id": 1,
  "saving_type": "SIP",
  "name": "Retirement Fund",
  "amount": 50000.0,
  "monthly_contribution": 10000.0,
  "bank_id": 1,
  "sip_day": 20,
  "purchase_date": "2024-01-20",
  "description": "Long-term retirement savings",
  "created_at": "2024-01-20T15:30:00"
}
```

---

### Update Saving
```
PUT /savings/{id}
```

**Headers:**
```
Authorization: Bearer {token}
```

**Request:**
```json
{
  "amount": 55000.0,
  "monthly_contribution": 12000.0,
  "description": "Updated retirement savings"
}
```

**Response (200 OK):**
```json
{
  "id": 2,
  "amount": 55000.0,
  "monthly_contribution": 12000.0,
  "description": "Updated retirement savings",
  "updated_at": "2024-01-21T10:00:00"
}
```

---

### Delete Saving
```
DELETE /savings/{id}
```

**Headers:**
```
Authorization: Bearer {token}
```

**Response (200 OK):**
```json
{
  "message": "Saving deleted successfully"
}
```

---

## SIP Payment Endpoints

### Record SIP Payment
```
POST /sip-payment/record
```

**Headers:**
```
Authorization: Bearer {token}
```

**Request:**
```json
{
  "saving_id": 1,
  "bank_id": 1,
  "amount": 5000.0,
  "description": "Monthly SIP contribution"
}
```

**Response (201 Created):**
```json
{
  "id": 1,
  "user_id": 1,
  "saving_id": 1,
  "bank_id": 1,
  "year": 2024,
  "month": 1,
  "date": 15,
  "amount": 5000.0,
  "status": "completed",
  "description": "Monthly SIP contribution",
  "created_at": "2024-01-15T10:00:00"
}
```

**Side Effects:**
- Bank balance decreased by amount
- Saving amount increased by amount
- Payment record created

---

### Get SIP Payment History
```
GET /sip-payment/history/{saving_id}
```

**Headers:**
```
Authorization: Bearer {token}
```

**Response (200 OK):**
```json
{
  "payments": [
    {
      "id": 1,
      "amount": 5000.0,
      "year": 2024,
      "month": 1,
      "date": 15,
      "status": "completed",
      "created_at": "2024-01-15T10:00:00"
    },
    {
      "id": 2,
      "amount": 5000.0,
      "year": 2024,
      "month": 2,
      "date": 15,
      "status": "completed",
      "created_at": "2024-02-15T10:00:00"
    }
  ]
}
```

---

## Summary Endpoints

### Get Monthly Summary
```
POST /summary
```

**Headers:**
```
Authorization: Bearer {token}
```

**Request:**
```json
{
  "year": 2024,
  "month": 1
}
```

**Response (200 OK):**
```json
{
  "year": 2024,
  "month": 1,
  "total_income": 50000.0,
  "total_expense": 15000.0,
  "balance": 35000.0,
  "category_wise_expense": {
    "Food": 3000.0,
    "Travel": 2000.0,
    "Rent": 10000.0
  }
}
```

---

## Error Responses

### 400 Bad Request
```json
{
  "detail": "Invalid input data"
}
```

### 401 Unauthorized
```json
{
  "detail": "Not authenticated"
}
```

### 403 Forbidden
```json
{
  "detail": "Not enough permissions"
}
```

### 404 Not Found
```json
{
  "detail": "Resource not found"
}
```

### 500 Server Error
```json
{
  "detail": "Internal server error"
}
```

---

## Rate Limiting

Currently: **No rate limiting implemented**

Recommended: Implement rate limiting in production
- 100 requests per minute per user
- 1000 requests per hour per user

---

## Authentication

All endpoints (except `/auth/login` and `/auth/signup`) require Bearer token authentication.

**Header Format:**
```
Authorization: Bearer {access_token}
```

**Token Example:**
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIxIiwiZXhwIjoxNzA0MDAwMDAwfQ.SflKxwRJSMeKKF2QT4fwpMeJf36POk6yJV_adQssw5c
```

---

## Data Types

### DateTime Format
- ISO 8601 format: `2024-01-15T12:30:45`
- Used for: `created_at`, `updated_at`

### Currency
- Type: Float (decimal)
- Precision: 2 decimal places
- Example: `5000.00`

### Dates
- Format: Date fields (`day`, `month`, `year`)
- Day: 1-31
- Month: 1-12
- Year: 4 digits

---

## Field Validations

| Field | Type | Min | Max | Pattern |
|-------|------|-----|-----|---------|
| email | string | 5 | 255 | valid email |
| password | string | 6 | 255 | any |
| amount | float | 0 | unlimited | > 0 |
| day | integer | 1 | 31 | 1-31 |
| month | integer | 1 | 12 | 1-12 |
| year | integer | 1900 | 2100 | 4 digits |
| sip_day | integer | 1 | 28 | 1-28 |

---

## Example Workflows

### Complete Expense Recording
```
1. POST /expenses/add
   → Create expense record
   → Return expense object

2. GET /expenses/monthly
   → Fetch all expenses for month
   → Display in UI

3. POST /summary
   → Calculate totals
   → Display dashboard
```

### SIP Payment Workflow
```
1. POST /sip-payment/record
   → Deduct from bank balance
   → Add to savings amount
   → Create payment record

2. GET /banks
   → Verify bank balance decreased

3. GET /savings
   → Verify saving amount increased

4. GET /sip-payment/history/{saving_id}
   → View payment records
```

---

## Testing Endpoints

### Using cURL
```bash
# Login
curl -X POST http://localhost:8000/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@test.com","password":"password"}'

# Add expense
curl -X POST http://localhost:8000/expenses/add \
  -H "Authorization: Bearer {token}" \
  -H "Content-Type: application/json" \
  -d '{"category":"Food","day":15,"amount":500,"payment_source":"cash"}'
```

### Using Postman
1. Create collection "Money Tracker"
2. Create environment with variables: `base_url`, `token`
3. Add requests for each endpoint
4. Test authentication flow first
5. Then test CRUD operations

---

## Changelog

### Version 1.0.0
- Initial API release
- 15 endpoints
- Basic authentication
- CRUD for expenses, income, banks

### Version 1.1.0
- Added SIP payment tracking
- Added savings endpoints
- Added summary endpoint
- Bank-linked SIP support

### Version 1.2.0 (Current)
- Extended validation
- Better error messages
- Improved performance
- Additional filters

---

## Support & Contact

For API issues:
1. Check endpoint documentation
2. Verify request format
3. Check authentication token
4. Review error message
5. Contact backend team

---

**Last Updated**: January 2024  
**API Version**: 1.2.0  
**Backend**: FastAPI on Railway
