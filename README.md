# 📂 Elite Product Owner Downloads Organizer v3

> 💡 **Product Owner Portfolio Note:** This repository includes a full [Product Requirements Document (PRD)](PRD.md), an [Architecture Diagram](ARCHITECTURE.md), and [Agile Issue Templates](.github/ISSUE_TEMPLATE) to demonstrate end-to-end product lifecycle ownership.

*(⬇️ **Action Required:** Replace the link below with your actual 60-second Loom recording of the script in action ⬇️)*

[![Watch the Demo](https://img.shields.io/badge/🎥_Watch_Product_Demo-Click_Here-blue?style=for-the-badge)](https://www.loom.com/share/your-loom-video-id-here) 

---

**One command to turn your chaotic Downloads folder into a structured Product Workspace.**

Built for Product Owners, PMs, and anyone juggling PRDs, sprint sheets, architecture docs, presentations, and build artifacts across multiple products — all landing in the same messy Downloads folder.

### The Workspace Template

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
│   │   ├── Product2/
│   │   ├── Product3/
│   │   ├── Product4/
│   │   └── Product5/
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


## 🌍 Product Vision & Value Proposition

**The Vision:** To build the most effortless, zero-config local file orchestration tool that seamlessly identifies and categorizes a Product Owner's daily digital clutter into a perfectly structured, product-aware workspace.

**Value Proposition:** Product Management relies heavily on speed and organization. By automating the categorization of incoming downloads—such as PRDs, sprint daily sheets, code bundles, and invoices—this tool saves PMs hours of manual sorting per week, eliminating "search fatigue" and ensuring critical product artifacts are instantly routed to the correct project folder.

## 🎯 Problem Statement & Target Audience

**The Problem:** Modern day PM workflows involve continuously downloading diverse file types (PDFs, Excel sheets, videos, PPTXs) tailored across several simultaneous product lines. The native OS "Downloads" folder becomes a digital junkyard. Finding that one specific "Sprint 3 Architecture Review" from last week requires scrolling through hundreds of unrelated files.

**The Target Audience:**
- **The Scaled Agile PM:** Managing multiple products simultaneously (e.g., `Product1`, `Product2`) who needs rigorous separation of concerns.
- **The Execution Specialist:** Handling high volumes of sprint files, invoices, and analytics logs that require immediate routing to respective folders.

## ✨ Key Product Features & User Journeys

### 1. The Two-Pass Routing Engine (Classification Flow)
- **Pre-cleaning Protocol:** The engine first strips OS-generated duplicate suffixes (e.g., `report (2).pdf` drops to `report.pdf`) and calculates safe renaming collisions.
- **Intelligent Routing:** Files are routed based on a tripartite taxonomy layer:
  - **Product Detection:** Using RegEx (e.g., identifying `product1`, `p2_`, `product3`), the system bins files into the overarching product workspace.
  - **Contextual Intent Detection:** Using semantic keywords (`architecture`, `prd`, `invoice`, `sprint update`), the file is categorized internally (e.g., `Products/Product1/PRD/`).
  - **Type Inference Fallback:** Final sorting by extension (`.xlsx`, `.pdf`, `.mp4`) when intent keywords are absent.

### 2. Auto-Sprint Sheet Sorter (Agile Flow)
- Dynamic parsing of sprint increments (e.g., `Sprint 3 Daily Update.csv` is mapped perfectly to `/Sprints/Sprint_03/Daily_Updates/`).

### 3. Non-Destructive Operation Design (Trust & Safety)
- The script never executes a `Delete` operation natively. It utilizes an incremental suffixing engine for collisons (e.g., `report-2.pdf`), guaranteeing absolutely zero data loss. 

## 🛣️ Product Strategy & Roadmap

| Phase | Theme | Key Features & Deliverables | Product Goal |
| :--- | :--- | :--- | :--- |
| **Phase 1: MVP & Utility (Current)** | Core File Routing | • RegEx File Inference<br>• Collision-Safe Moving<br>• Subfolder Bootstrapping | Prove the value proposition by eliminating 90%+ of manual sorting via a lightweight `.ps1` zero-install script. |
| **Phase 2: UI & Accessibility** | Cross-Platform Extensibility | • Electron or Tauri GUI App<br>• Drag-and-drop workspace definition<br>• Real-time file hooking (Watch mode) | Expand beyond technical Power Users to any product professional requiring organization without touching code. |
| **Phase 3: AI Integration** | Smart Categorization | • LLM-based PDF inspection to determine intent<br>• Auto-generating summarizations of dumped files | Evolve from structural routing to semantic triage for unmatched file discovery. |

## 🛠️ Technical Architecture & UX Highlights

From a product management perspective, PowerShell was chosen specifically to reduce friction:
- **Zero-Dependency Core:** Using raw Windows PowerShell means `0` install time. No Node.js runtimes or Python pip requirements. Run out of the box on 99% of corporate enterprise Windows laptops.
- **Dry-Run Validations:** Provides a built-in `-dryRun` boolean toggle allowing users to simulate the entire sorting log without a single byte of data shifting—crucial for enterprise trust.
- **Extensible Dictionary State:** Adding new product funnels only requires a one-line addition to the core `$folders` state map.

---

## 💻 Developer Getting Started

### 1. Download the script

Place `advanced_organizer_v3.ps1` in your **Downloads** folder (or anywhere — it auto-targets `%USERPROFILE%\Downloads`).

### 2. Run it

Open **PowerShell** and execute:

```powershell
powershell -ExecutionPolicy Bypass -File advanced_organizer_v3.ps1
```

That's it. Check `Downloads\Product_Workspace\` for your organized files.

### 3. (Optional) Customizing Products

In the script, find the `Get-ProductKey` method and insert your taxonomy:
```powershell
    if ($Name -match '(?i)your[\s\-_]?product') {
        return "Your_Product"
    }
```
Add the target to `$folders` array to register the physical subfolders!

---

## 📄 License

MIT
