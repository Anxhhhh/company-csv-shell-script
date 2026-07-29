# company-csv-shell-script

## Overview
A production-quality Bash shell script that downloads the S&P 500 CSV dataset and extracts the Company Name, Headquarters Location, and Founded Year. The script sorts the companies by their founded year and displays them in a neatly formatted table. It also generates an `output.csv` containing the extracted data.

## Installation
Clone or download this repository to your local machine.

## Usage
1. Make the script executable:
   ```bash
   chmod +x company_sort.sh
   ```
2. Run the script:
   ```bash
   ./company_sort.sh
   ```

## Example Output
```text
===============================================================================
                            S&P 500 COMPANIES                                  
===============================================================================
Company Name                     Headquarters Location                  Founded Year
BNY                              New York City, New York                1784
State Street Corporation         Boston, Massachusetts                  1792
...
===============================================================================

Summary:
- Total companies processed: 503
- Output file saved to: /path/to/output.csv
- Execution completed successfully.
===============================================================================
```

## Dependencies
- `bash` (Unix shell)
- `curl` (to download the dataset)
- `awk` (for robust CSV parsing)
- `sort` (to order companies by founded year)
- `column` (for table formatting)
- `mktemp` (for safe temporary file creation)
# company-csv-shell-script
