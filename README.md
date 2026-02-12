# PPTX to PDF Batch Converter

A simple and efficient Bash script to batch convert Microsoft PowerPoint (`.pptx`) files to PDF using LibreOffice's headless mode.

Designed for Linux environments, specifically tested on **Fedora 43 Workstation (GNOME 49.3)**.

## Features

- **Batch Processing:** Converts all `.pptx` files in the current directory at once.
- **Headless Mode:** Runs in the background without opening the LibreOffice GUI.
- **Smart Safety:** Checks for LibreOffice installation before running.
- **Optional Cleanup:** Can automatically delete original files after successful conversion.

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

## Installation

1. Clone this repository or download the script.
2. Move the script (`pptx2pdf.sh`) into the directory containing your `.pptx` files.
3. Open a terminal in that directory.
4. Grant execution permission:
   ```bash
   chmod +x pptx2pdf.sh
   ```

## Usage

### 1. Standard Conversion (Keep Original Files)
Run the script without arguments to convert files and **keep** the source `.pptx` files:

```bash
./pptx2pdf.sh
```

### 2. Conversion with Deletion (Remove Original Files)
Use the `-d` or `--delete` flag to **permanently delete** the source `.pptx` files after a successful conversion.
*Note: The script waits 3 seconds before starting in delete mode to allow cancellation.*

```bash
./pptx2pdf.sh -d
```

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Author

**Futhark1393**
