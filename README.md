# 📂 Elite Product Owner Downloads Organizer v3

[![PowerShell](https://img.shields.io/badge/PowerShell-5.1+-blue.svg?logo=powershell&logoColor=white)](https://docs.microsoft.com/en-us/powershell/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Status](https://img.shields.io/badge/Status-Shipped-success.svg)]()
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)]()

> 💡 **Product Owner Portfolio Note:** This repository includes a full [Product Requirements Document (PRD)](PRD.md), an [Architecture Diagram](ARCHITECTURE.md), and [Agile Issue Templates](.github/ISSUE_TEMPLATE) to demonstrate end-to-end product lifecycle ownership.

---

**One command to turn your chaotic Downloads folder into a structured Product Workspace.**

Built for Product Owners, PMs, and anyone juggling PRDs, sprint sheets, architecture docs, presentations, and build artifacts across multiple products — all landing in the same messy Downloads folder.

## 📑 Table of Contents
- [🌍 Product Vision \& Value Proposition](#-product-vision--value-proposition)
- [🎯 Problem Statement \& Target Audience](#-problem-statement--target-audience)
- [✨ Key Product Features](#-key-product-features)
- [🗂️ Supported File Types](#️-supported-file-types)
- [🏗️ The Workspace Template](#️-the-workspace-template)
- [💻 Usage \& Getting Started](#-usage--getting-started)
- [🛡️ Trust \& Safety (Dry Run)](#️-trust--safety-dry-run)
- [🛣️ Product Strategy \& Roadmap](#️-product-strategy--roadmap)
- [📄 License](#-license)

---

## 🌍 Product Vision & Value Proposition

**The Vision:** To build the most effortless, zero-config local file orchestration tool that seamlessly identifies and categorizes a Product Owner's daily digital clutter into a perfectly structured, product-aware workspace.

**Value Proposition:** Product Management relies heavily on speed and organization. By automating the categorization of incoming downloads—such as PRDs, sprint daily sheets, code bundles, and invoices—this tool saves PMs hours of manual sorting per week, eliminating "search fatigue" and ensuring critical product artifacts are instantly routed to the correct project folder.

## 🎯 Problem Statement & Target Audience

**The Problem:** Modern day PM workflows involve continuously downloading diverse file types (PDFs, Excel sheets, videos, PPTXs) tailored across several simultaneous product lines. The native OS "Downloads" folder becomes a digital junkyard. Finding that one specific "Sprint 3 Architecture Review" from last week requires scrolling through hundreds of unrelated files.

**The Target Audience:**
- **The Scaled Agile PM:** Managing multiple products simultaneously (e.g., `Product1`, `Product2`) who needs rigorous separation of concerns.
- **The Execution Specialist:** Handling high volumes of sprint files, invoices, and analytics logs that require immediate routing to respective folders.

## ✨ Key Product Features

### 1. The Two-Pass Routing Engine (Classification Flow)
- **Pre-cleaning Protocol:** The engine first strips OS-generated duplicate suffixes (e.g., `report (2).pdf` drops to `report.pdf`) and calculates safe renaming collisions.
- **Intelligent Routing:** Files are routed based on a tripartite taxonomy layer:
  - **Product Detection:** Using RegEx (e.g., identifying `product1`, `p2_`, `product3`), the system bins files into the overarching product workspace.
  - **Contextual Intent Detection:** Using semantic keywords (`architecture`, `prd`, `invoice`, `sprint update`), the file is categorized internally (e.g., `Products/Product1/PRD/`).
  - **Type Inference Fallback:** Final sorting by extension (`.xlsx`, `.pdf`, `.mp4`) when intent keywords are absent.

### 2. Auto-Sprint Sheet Sorter (Agile Flow)
- Dynamic parsing of sprint increments (e.g., `Sprint 3 Daily Update.csv` is mapped perfectly to `/Sprints/Sprint_03/Daily_Updates/`).

### 3. Non-Destructive Operation Design (Trust & Safety)
- The script never executes a `Delete` operation natively. It utilizes an incremental suffixing engine for collisions (e.g., `report-2.pdf`), guaranteeing absolutely zero data loss. 

## 🗂️ Supported File Types

The engine automatically classifies and routes a wide variety of file formats:
- **Documents & Specs:** `.pdf`, `.docx`, `.doc`, `.txt`, `.md` (Routed to PRDs, Architecture, Research, or Admin based on semantics)
- **Data & Analytics:** `.xlsx`, `.csv`, `.ods` (Routed to Analytics, Data, or Sprint Sheets)
- **Presentations:** `.pptx`, `.ppt`
- **UI & Design:** `.png`, `.jpg`, `.svg`, `.eps`, `.mp4` (Routed to UI, Logos, Mockups, or Recordings)
- **Engineering:** Code files (`.py`, `.js`, `.json`), Archives (`.zip`, `.7z`), Installers (`.exe`, `.msi`)

## 🏗️ The Workspace Template

The script generates the following zero-clutter taxonomy in your Downloads folder:

```text
Downloads/
├── Product_Workspace/
│   ├── Products/
│   │   ├── Product1/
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
│   │   ├── Product2...5/
│   ├── Sprints/
│   │   ├── Sprint_01/Daily_Updates/
│   │   ├── Sprint_01/Sprint_Sheet/
│   │   └── Sprint_Master/
│   ├── Analytics/
│   ├── UI_UX/
│   ├── Presentations/Misc/
│   ├── Technical_Docs/
│   ├── Working_Files/
│   ├── Research/
│   ├── Admin/
│   ├── Installers/
│   ├── Archive/
│   └── _Logs/
```

## 💻 Usage & Getting Started

### 1. Download the script
Place `advanced_organizer_v3.ps1` in your **Downloads** folder (or anywhere — it auto-targets `%USERPROFILE%\Downloads`).

### 2. Run it
Open **PowerShell** and execute:

```powershell
powershell -ExecutionPolicy Bypass -File advanced_organizer_v3.ps1
```

That's it. Check `Downloads\Product_Workspace\` for your organized workspace.

### 3. (Optional) Customizing Products
In the script, find the `Get-ProductKey` method and insert your taxonomy:
```powershell
    if ($Name -match '(?i)your[\s\-_]?product') {
        return "Your_Product"
    }
```
Then, add your product's specific target paths to the `$folders` array to register the physical subfolders!

## 🛡️ Trust & Safety (Dry Run)

This automation is designed with **zero data-loss** in mind. If you want to preview what the script *would* do without actually moving any files, you can enable Dry Run mode.

1. Open `advanced_organizer_v3.ps1` in any text editor.
2. Change line 13 to: `$dryRun = $true`
3. Run the script. It will generate a detailed log in the `_Logs` folder outlining exactly where each file would be routed, providing enterprise-grade safety assurance.

## 🛣️ Product Strategy & Roadmap

| Phase | Theme | Key Features & Deliverables | Product Goal |
| :--- | :--- | :--- | :--- |
| **Phase 1: MVP & Utility (Current)** | Core File Routing | • RegEx File Inference<br>• Collision-Safe Moving<br>• Subfolder Bootstrapping | Prove the value proposition by eliminating 90%+ of manual sorting via a lightweight `.ps1` zero-install script. |
| **Phase 2: UI & Accessibility** | Cross-Platform Extensibility | • Electron or Tauri GUI App<br>• Drag-and-drop workspace definition<br>• Real-time file hooking (Watch mode) | Expand beyond technical Power Users to any product professional requiring organization without touching code. |
| **Phase 3: AI Integration** | Smart Categorization | • LLM-based PDF inspection to determine intent<br>• Auto-generating summarizations of dumped files | Evolve from structural routing to semantic triage for unmatched file discovery. |

---

## 📄 License

MIT
