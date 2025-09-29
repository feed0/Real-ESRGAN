#!/bin/bash

# Script to fix the torchvision import issue in basicsr
# This replaces the deprecated functional_tensor import with the correct functional import

TARGET_FILE="/home/codespace/.local/lib/python3.12/site-packages/basicsr/data/degradations.py"
OLD_LINE="from torchvision.transforms.functional_tensor import rgb_to_grayscale"
NEW_LINE="from torchvision.transforms.functional import rgb_to_grayscale"

echo "Fixing torchvision import in basicsr..."
echo "Target file: $TARGET_FILE"

# Check if the file exists
if [ ! -f "$TARGET_FILE" ]; then
    echo "Error: File $TARGET_FILE not found!"
    exit 1
fi

# Create a backup of the original file
echo "Creating backup..."
cp "$TARGET_FILE" "${TARGET_FILE}.backup"

# Replace the line
echo "Replacing the import line..."
sed -i "s|$OLD_LINE|$NEW_LINE|g" "$TARGET_FILE"

# Verify the change was made
if grep -q "$NEW_LINE" "$TARGET_FILE"; then
    echo "✅ Successfully replaced the import line!"
    echo "Old line: $OLD_LINE"
    echo "New line: $NEW_LINE"
else
    echo "❌ Failed to replace the import line. Restoring backup..."
    cp "${TARGET_FILE}.backup" "$TARGET_FILE"
    exit 1
fi

echo "Done! The file has been updated."