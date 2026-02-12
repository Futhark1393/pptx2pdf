#!/bin/bash
# ==============================================================================
# Script Name: pptx_to_pdf_converter.sh
# Description: Batch converts .pptx to .pdf. Optionally deletes original files.
# Author: Futhark
# System: Fedora 43 / GNOME 49.3
# Usage: ./pptx2pdf.sh [-d|--delete]
# ==============================================================================

# Define colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check for delete flag
DELETE_ORIGINAL=false
if [[ "$1" == "-d" || "$1" == "--delete" ]]; then
    DELETE_ORIGINAL=true
    echo -e "${YELLOW}[WARNING] Delete mode enabled. Original .pptx files will be removed after successful conversion.${NC}"
    echo "Waiting 3 seconds before starting... (Press Ctrl+C to cancel)"
    sleep 3
fi

# Check if LibreOffice is installed
if ! command -v libreoffice &> /dev/null; then
    echo -e "${RED}[ERROR] LibreOffice could not be found.${NC}"
    exit 1
fi

# Count pptx files
count=$(ls -1 *.pptx 2>/dev/null | wc -l)

if [ "$count" -eq 0 ]; then
    echo -e "${RED}[ERROR] No .pptx files found.${NC}"
    exit 1
fi

echo -e "${GREEN}[INFO] Found $count PowerPoint file(s). Starting conversion...${NC}"
echo "----------------------------------------------------------------"

OUT_DIR="" 

for file in *.pptx; do
    echo -e "Processing: ${file}..."
    
    # Convert
    libreoffice --headless --convert-to pdf "$file" $OUT_DIR
    
    # Check success
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}[SUCCESS] Converted: $file${NC}"
        
        # Delete original if flag is set
        if [ "$DELETE_ORIGINAL" = true ]; then
            rm "$file"
            echo -e "${YELLOW}[DELETED] Removed original file: $file${NC}"
        fi
    else
        echo -e "${RED}[FAILURE] Could not convert: $file${NC}"
        # Never delete if conversion failed
    fi
done

echo "----------------------------------------------------------------"
echo -e "${GREEN}[DONE] All operations completed.${NC}"
