#!/bin/bash
# ==============================================================================
# Script Name: pptx_to_pdf_converter.sh
# Description: Batch converts .pptx files to .pdf using LibreOffice headless mode.
# Author: Futhark
# System: Fedora 43 / GNOME 49.3
# ==============================================================================

# Define colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if LibreOffice is installed
if ! command -v libreoffice &> /dev/null; then
    echo -e "${RED}[ERROR] LibreOffice could not be found.${NC}"
    echo "Please install it using: sudo dnf install libreoffice"
    exit 1
fi

# Count pptx files
count=$(ls -1 *.pptx 2>/dev/null | wc -l)

if [ "$count" -eq 0 ]; then
    echo -e "${RED}[ERROR] No .pptx files found in the current directory.${NC}"
    exit 1
fi

echo -e "${GREEN}[INFO] Found $count PowerPoint file(s). Starting conversion...${NC}"
echo "----------------------------------------------------------------"

# Create a directory for PDFs to keep things organized (optional, currently saves in same folder)
# If you want a separate folder, uncomment the next two lines:
# mkdir -p converted_pdfs
# OUT_DIR="--outdir converted_pdfs"
OUT_DIR="" 

# Loop through all pptx files and convert them
for file in *.pptx; do
    echo -e "Processing: ${file}..."
    
    # Run LibreOffice conversion
    # --headless: Starts without user interface
    # --convert-to pdf: Specifies the target format
    libreoffice --headless --convert-to pdf "$file" $OUT_DIR
    
    # Check if the command was successful
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}[SUCCESS] Converted: $file${NC}"
    else
        echo -e "${RED}[FAILURE] Could not convert: $file${NC}"
    fi
done

echo "----------------------------------------------------------------"
echo -e "${GREEN}[DONE] All operations completed.${NC}"
