# 📈 Company CSV Shell Script

![Bash](https://img.shields.io/badge/Language-Bash-4EAA25?style=flat-square&logo=gnu-bash)
![Platform](https://img.shields.io/badge/Platform-Linux%20%7C%20macOS%20%7C%20Windows-blue?style=flat-square)

A production-quality Bash shell script designed to download, process, and present the S&P 500 constituents CSV dataset. It reliably extracts company names, their headquarters locations, and founding years, then sorts and outputs the data both to the console as a formatted table and to a clean CSV file.

## ✨ Features
- **Robust CSV Parsing:** Implements a custom character-by-character `awk` parser to accurately handle quoted CSV fields containing commas (e.g., `"Saint Paul, Minnesota"`).
- **Error Handling:** Validates the presence of required tools, verifies download success, and checks for empty or malformed dataset files.
- **Cross-Platform:** Uses standard POSIX utilities making it fully compatible with Linux, macOS, and Windows (via Git Bash or WSL).
- **Clean Formatting:** Utilizes `column` for beautiful terminal alignment while keeping the `output.csv` file perfectly formatted.

## 🚀 Installation

Clone this repository or download the source code directly to your local machine:

```bash
git clone https://github.com/yourusername/company-csv-shell-script.git
cd company-csv-shell-script
```

## 💻 Usage

### On Linux / macOS
1. Make the script executable:
   ```bash
   chmod +x company_sort.sh
   ```
2. Run the script:
   ```bash
   ./company_sort.sh
   ```

### On Windows
If you are using Windows, it's recommended to run this script using **Git Bash** or **WSL (Windows Subsystem for Linux)** since standard Command Prompt/PowerShell does not natively support standard Unix tools:
1. Open Git Bash or WSL.
2. Navigate to the project directory.
3. Run the script:
   ```bash
   ./company_sort.sh
   ```

## 📋 Example Output

```text
===============================================================================
                            S&P 500 COMPANIES                                  
===============================================================================
Company Name                               Headquarters Location                  Founded Year
BNY                                        New York City, New York                1784
State Street Corporation                   Boston, Massachusetts                  1792
...
===============================================================================

Summary:
- Total companies processed: 503
- Output file saved to: /path/to/output.csv
- Execution completed successfully.
===============================================================================
```

## 🛠️ Dependencies

This project is built using universally available standard Unix utilities, eliminating the need for third-party tools like `csvkit` or `Python`:
- `bash`: Core script interpreter
- `curl`: Dataset retrieval
- `awk`: Custom CSV parsing and data extraction
- `sort`: Ordering entries chronologically
- `column`: Terminal table formatting
- `mktemp`: Safe temporary file allocation
