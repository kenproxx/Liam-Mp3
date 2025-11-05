#!/bin/bash

# Generate translations script
echo "Generating translations..."

# This script would typically use intl_utils or similar to generate translation files
# For now, it's a placeholder

flutter pub get
flutter pub run intl_utils:generate

echo "Translations generated successfully!"
