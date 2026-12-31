#!/bin/bash

set -euo pipefail

CERT_PATH="${1:-/etc/nginx/ssl/certs/gateway.crt}"

if [[ ! -f "$CERT_PATH" ]]; then
    echo "ERROR: Certificate not found: $CERT_PATH"
    exit 1
fi

echo "======================================"
echo " Project 8 - SSL Certificate Checker"
echo "======================================"

echo
echo "Certificate Subject:"
openssl x509 -in "$CERT_PATH" -noout -subject

echo
echo "Certificate Issuer:"
openssl x509 -in "$CERT_PATH" -noout -issuer

echo
echo "Valid From:"
openssl x509 -in "$CERT_PATH" -noout -startdate

echo
echo "Expires On:"
openssl x509 -in "$CERT_PATH" -noout -enddate

echo

EXPIRY_DATE=$(openssl x509 -in "$CERT_PATH" -noout -enddate | cut -d= -f2)

EXPIRY_TIMESTAMP=$(date -d "$EXPIRY_DATE" +%s)
CURRENT_TIMESTAMP=$(date +%s)

REMAINING_DAYS=$(( (EXPIRY_TIMESTAMP - CURRENT_TIMESTAMP) / 86400 ))

echo "Days Remaining: $REMAINING_DAYS"

if (( REMAINING_DAYS <= 0 )); then
    echo "STATUS: EXPIRED"
    exit 2
elif (( REMAINING_DAYS <= 7 )); then
    echo "STATUS: EXPIRING SOON - ROTATION REQUIRED"
else
    echo "STATUS: VALID"
fi
