# High-Level Architecture

The technical architecture of the Elite Downloads Organizer prioritizes zero-configuration deployment by leveraging native Windows PowerShell components natively.

## System Diagram

```mermaid
graph TD
    classDef os fill:#f9f9f9,stroke:#333,stroke-width:2px;
    classDef core fill:#e2f0cb,stroke:#333,stroke-width:2px;
    classDef IO fill:#cce5df,stroke:#333,stroke-width:2px;

    subgraph Operation System [Local Windows Environment]
        DL_Folder[OS Downloads Folder]
        Workspace[Target /Product_Workspace/]
    end

    subgraph Script Execution [PowerShell Core]
        Scan[File Scanner / Pre-cleaner]
        Classifier[Tripartite Regex Classifier]
        Mover[Non-Destructive IO Mover]
        Logger[Timestamp Logging Engine]
    end

    DL_Folder -->|In-memory FileInfo Array| Scan
    Scan --> Classifier
    
    Classifier <-->|Queries| ProductKeys[Product Regex Dictionary]
    Classifier <-->|Queries| SemanticMatch[Keyword & Ext Mappings]

    Classifier -->|Calculates Target Path| Mover
    
    Mover -->|Executes IO via Safe-Move| Workspace
    Mover --> Logger
```

## Technical Product Decisions
1. **Zero-Dependency PowerShell (`.ps1`):** Chosen specifically because corporate environments often lock down binary executions (`.exe`), restrict Node.JS runtimes, or limit Python `pip` installs over VPNs. The OS-native script allows high usage rates natively.
2. **Tripartite Classification:** Uses three escalating safety layers: 1) Product RegEx grouping, 2) Semantic keyword intent grouping, and 3) Extension-based categorization mapping natively. This prevents flat sub-directories.
3. **Collision Safety (`Safe-Move` vs Raw `Move-Item`):** Rather than standard overwriting behavior natively built into IO APIs, an algorithmic loop verifies destination paths and dynamically injects `filename-2.ext` logic to ensure NO DATA LOSS occurs even across thousands of files.
