#!/bin/bash

# Replace these values with actual test data
QR_RESULT="sample_qr_123"
AUTH_TOKEN="your_auth_token_here"

# Test the checkin upnext endpoint
curl -X GET \
  "http://localhost:3000/programs/check-in-upnext/${QR_RESULT}" \
  -H "Authorization: Bearer ${AUTH_TOKEN}" \
  -H "Content-Type: application/json" \
  -w "\nStatus code: %{http_code}\n"
