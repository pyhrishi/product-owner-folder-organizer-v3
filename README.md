# 📂 Elite Product Owner Downloads Organizer v3

**One command to turn your chaotic Downloads folder into a structured Product Workspace.**

Built for Product Owners, PMs, and anyone juggling PRDs, sprint sheets, architecture docs, presentations, and build artifacts across multiple products — all landing in the same messy Downloads folder.

---

## The Problem

Product Owners download *everything* — sprint PDFs, architecture docs, competitor research, invoices, mockups, code bundles, presentations. Windows dumps it all into one flat folder. Finding that one PRD from last week means scrolling through 200+ files.

## The Solution

Drop this script in your Downloads folder and run it. It scans every file, identifies what it is based on filename patterns and file type, and moves it into a clean, product-aware workspace:

```
Downloads/
├── Product_Workspace/
│   ├── Products/
│   │   ├── Fraud_Fighter/
│   │   │   ├── PRD/
│   │   │   ├── Architecture/
│   │   │   ├── Data/CSV/
│   │   │   ├── Data/Excel/
│   │   │   ├── UI/
│   │   │   ├── Presentations/
│   │   │   ├── Research/
│   │   │   ├── Docs/
│   │   │   ├── Working_Files/
│   │   │   └── Builds_Archives/
│   │   ├── Transact_Comply/
│   │   ├── PreScreening/
│   │   ├── EntityHero/
│   │   └── Adverse_Press_Coverage/
│   ├── Sprints/
│   │   ├── Sprint_01/Daily_Updates/
│   │   ├── Sprint_01/Sprint_Sheet/
│   │   └── Sprint_Master/
│   ├── Analytics/CSV/
│   ├── Analytics/Excel/
│   ├── UI_UX/Logos/
│   ├── UI_UX/Screenshots/
│   ├── UI_UX/Recordings/
│   ├── Presentations/Misc/
│   ├── Technical_Docs/
│   ├── Working_Files/
│   ├── Research/
│   ├── Admin/
│   ├── Installers/
│   ├── Archive/Compressed/
│   ├── Archive/Misc/
│   └── _Logs/
```

---

## Quick Start

### 1. Download the script

Place `advanced_organizer_v3.ps1` in your **Downloads** folder (or anywhere — it auto-targets `%USERPROFILE%\Downloads`).

### 2. Run it

Open **PowerShell** and execute:

```powershell
powershell -ExecutionPolicy Bypass -File advanced_organizer_v3.ps1
```

That's it. Check `Downloads\Product_Workspace\` for your organized files.

### 3. (Optional) Preview first with Dry Run

Want to see what *would* happen before moving anything? Open the script and set:

```powershell
$dryRun = $true
```

Run it again. The log will show every planned move without touching a single file.

---

## How It Works

### Smart File Routing

The organizer uses a **two-pass** approach:

1. **Pre-clean** — Strips Windows duplicate suffixes like `report (2).pdf` → `report.pdf` (with collision-safe renaming if the original already exists)
2. **Classify & Move** — Each file is routed based on a combination of:
   - **Product detection** — Filenames containing product names (e.g., `fraud_fighter`, `ff_`, `transact_comply`) are routed to the correct product subfolder
   - **Content type keywords** — Terms like `architecture`, `prd`, `blueprint`, `invoice`, `sprint` determine the specific subfolder
   - **File extension** — `.pdf`, `.docx`, `.pptx`, `.xlsx`, `.exe`, `.svg`, etc. each have smart default destinations
   - **Sprint parsing** — Files named `Sprint 3 Daily Update.pdf` are auto-sorted into `Sprints/Sprint_03/Daily_Updates/`

### Supported Products

| Keyword Pattern | Workspace Folder |
|---|---|
| `fraud fighter`, `ff_`, `fraudfighter` | `Products/Fraud_Fighter/` |
| `transact comply`, `transactcomply` | `Products/Transact_Comply/` |
| `prescreening` | `Products/PreScreening/` |
| `entityhero` | `Products/EntityHero/` |
| `adverse press` | `Products/Adverse_Press_Coverage/` |

### File Type Routing

| Extension | Default Destination | With Product Match |
|---|---|---|
| `.pdf` | `Research/` | `Products/{name}/Research/` |
| `.docx`, `.doc` | `Docs/Misc/` | `Products/{name}/Docs/` |
| `.pptx`, `.ppt` | `Presentations/Misc/` | `Products/{name}/Presentations/` |
| `.xlsx`, `.csv` | `Analytics/` | `Products/{name}/Data/` |
| `.png`, `.jpg`, `.webp` | `UI_UX/Screenshots/` | `Products/{name}/UI/` |
| `.svg`, `.eps` | `UI_UX/Logos/` | — |
| `.exe`, `.msi`, `.vsix` | `Installers/` | — |
| `.zip`, `.rar`, `.7z` | `Archive/Compressed/` | `Products/{name}/Builds_Archives/` |
| `.py`, `.js`, `.ts`, `.html`, `.json`, `.md` | `Working_Files/` | `Products/{name}/Working_Files/` |
| `.mp4`, `.mov`, `.avi` | `UI_UX/Recordings/` | — |

PDF and Word files with keywords like `architecture`, `prd`, `blueprint`, `invoice` are further sorted into specialized subfolders.

### Collision Safety

If a file with the same name already exists at the destination, the organizer appends an incrementing suffix (`report-2.pdf`, `report-3.pdf`) — no overwrites, no data loss.

### Logging

Every run generates a timestamped log at:

```
Product_Workspace/_Logs/organizer_2025-03-20_14-30-00.log
```

Each entry includes the action taken (`MOVED`, `RENAMED`, `SKIPPED`, `ERROR`) with full source and destination paths.

---

## Customization

### Add a new product

In the `Get-ProductKey` function, add a new regex block:

```powershell
if ($Name -match '(?i)your[\\s\\-_]?product') {
    return "Your_Product"
}
```

Then add the corresponding folder paths to the `$folders` array:

```powershell
"Products\\Your_Product\\PRD",
"Products\\Your_Product\\Docs",
"Products\\Your_Product\\Research",
# ... add whatever subfolders you need
```

### Change the workspace location

By default, the workspace is created inside Downloads. To change it, modify:

```powershell
$workspace = Join-Path $downloads "Product_Workspace"
```

### Add new file routing rules

The `Get-DestinationForFile` function is the single routing table. Add new conditions anywhere in the chain — product-specific overrides go near the top, generic fallbacks at the bottom.

---

## Requirements

- **OS**: Windows 10 / 11
- **PowerShell**: 5.1+ (ships with Windows)
- **Permissions**: No admin rights needed — the script only touches your Downloads folder

---

## FAQ

**Will it move files from subfolders inside Downloads?**
No. It processes only top-level files in the Downloads directory. Existing subfolders (other than `Product_Workspace`) are moved to `Archive/Misc/` or the matching product's `Working_Files/`.

**What if I run it twice?**
Safe to do. Files already inside `Product_Workspace` are skipped. The script itself is also excluded from processing.

**Can I undo a run?**
Check the log file — it records every move with full paths. You can trace any file back to its original location.

**Does it delete anything?**
Never. Files are only moved or renamed, never deleted.

---

## License

MIT

---

## Contributing

This tool was built for a specific Product Owner workflow. If you're adapting it for your own team or product suite, fork away. PRs that improve the core routing logic, add new file-type handling, or improve Windows compatibility are welcome.
