# PPTX to PDF Batch Converter

A simple and efficient Bash script to batch convert Microsoft PowerPoint (`.pptx`) files to PDF using LibreOffice's headless mode.

Designed for Linux environments, specifically tested on **Fedora 43 Workstation (GNOME 49.3)**.

## Features

- **Batch Processing:** Converts all `.pptx` files in the current directory at once.
- **Headless Mode:** Runs in the background without opening the LibreOffice GUI.
- **Error Handling:** Checks for LibreOffice installation and ensures files exist before processing.

## Prerequisites

You need to have `libreoffice` installed on your system.

**Fedora/RHEL:**
```bash
sudo dnf install libreoffice
```

**Debian/Ubuntu:**
```bash
sudo apt install libreoffice
```

## Usage

1. **Download the script** or clone this repository.
2. **Move the script** (`pptx_to_pdf_converter.sh`) into the directory containing the `.pptx` files you want to convert.
3. Open a terminal in that directory.
4. Grant execution permission to the script:
   ```bash
   chmod +x pptx_to_pdf_converter.sh
   ```
5. Run the script:
   ```bash
   ./pptx_to_pdf_converter.sh
   ```

The script will process each file and generate a corresponding PDF in the same directory.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Author

**Futhark1393**
