# ==========================================
# Elite Product Owner Downloads Organizer v3
# ==========================================

$ErrorActionPreference = "Stop"

$downloads = Join-Path $env:USERPROFILE "Downloads"
$workspace = Join-Path $downloads "Product_Workspace"
$logDir = Join-Path $workspace "_Logs"
$logFile = Join-Path $logDir ("organizer_" + (Get-Date -Format "yyyy-MM-dd_HH-mm-ss") + ".log")

# Toggle this to $true if you want to preview without moving files
$dryRun = $false

# -----------------------------
# Helpers
# -----------------------------

function Ensure-Dir {
    param([string]$Path)
    if (-not (Test-Path -LiteralPath $Path)) {
        New-Item -ItemType Directory -Path $Path -Force | Out-Null
    }
}

function Write-Log {
    param([string]$Message)
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $line = "$timestamp  $Message"
    Write-Host $line
    Add-Content -LiteralPath $logFile -Value $line
}

function Get-SafeDestinationPath {
    param(
        [string]$DestinationFolder,
        [string]$FileName
    )

    $baseName = [System.IO.Path]::GetFileNameWithoutExtension($FileName)
    $ext = [System.IO.Path]::GetExtension($FileName)
    $candidate = Join-Path $DestinationFolder $FileName
    $counter = 2

    while (Test-Path -LiteralPath $candidate) {
        $candidate = Join-Path $DestinationFolder ("{0}-{1}{2}" -f $baseName, $counter, $ext)
        $counter++
    }

    return $candidate
}

function Safe-Rename {
    param([System.IO.FileInfo]$File)

    $newName = $File.Name -replace " \((\d+)\)", ""

    if ($newName -eq $File.Name) {
        return
    }

    $targetPath = Join-Path $File.DirectoryName $newName

    if (-not (Test-Path -LiteralPath $targetPath)) {
        if (-not $dryRun) {
            Rename-Item -LiteralPath $File.FullName -NewName $newName
        }
        Write-Log ("RENAMED: {0} -> {1}" -f $File.Name, $newName)
        return
    }

    $safePath = Get-SafeDestinationPath -DestinationFolder $File.DirectoryName -FileName $newName
    $safeName = Split-Path -Leaf $safePath

    if (-not $dryRun) {
        Rename-Item -LiteralPath $File.FullName -NewName $safeName
    }
    Write-Log ("RENAMED: {0} -> {1}" -f $File.Name, $safeName)
}

function Safe-Move {
    param(
        [System.IO.FileInfo]$File,
        [string]$DestinationFolder
    )

    Ensure-Dir $DestinationFolder
    $targetPath = Get-SafeDestinationPath -DestinationFolder $DestinationFolder -FileName $File.Name

    if ($dryRun) {
        Write-Log ("DRYRUN MOVE: {0} -> {1}" -f $File.FullName, $targetPath)
    }
    else {
        Move-Item -LiteralPath $File.FullName -Destination $targetPath -Force
        Write-Log ("MOVED: {0} -> {1}" -f $File.FullName, $targetPath)
    }
}

function Normalize-SprintNumber {
    param([string]$SprintRaw)
    try {
        return "{0:D2}" -f [int]$SprintRaw
    }
    catch {
        return $SprintRaw
    }
}

function Get-ProductKey {
    param([string]$Name)

    if ($Name -match '(?i)fraud[\s\-_]?fighter|^ff[\s\-_]| fraud fighter |^ff\b|^fraudfighter') {
        return "Fraud_Fighter"
    }

    if ($Name -match '(?i)transact[\s\-_]?comply|transactcomply') {
        return "Transact_Comply"
    }

    if ($Name -match '(?i)prescreening') {
        return "PreScreening"
    }

    if ($Name -match '(?i)entityhero') {
        return "EntityHero"
    }

    if ($Name -match '(?i)adverse[\s\-_]?press') {
        return "Adverse_Press_Coverage"
    }

    return $null
}

function Get-ProductBasePath {
    param([string]$ProductKey)
    return (Join-Path $workspace ("Products\" + $ProductKey))
}

function Get-DestinationForFile {
    param([System.IO.FileInfo]$File)

    $name = $File.Name
    $ext = $File.Extension.ToLowerInvariant()
    $productKey = Get-ProductKey -Name $name
    $lowerName = $name.ToLowerInvariant()

    # Skip the script itself and anything already in Product_Workspace
    if ($File.FullName -like "$workspace*") { return $null }
    if ($name -match '^advanced_organizer_.*\.ps1$') { return $null }
    if ($name -eq "folder_structure.txt") { return (Join-Path $workspace "_Input_Reference") }

    # Sprint handling
    if ($name -match '(?i)^Sprint\s+(\d{1,2}).*\.pdf$') {
        $sprintNo = Normalize-SprintNumber -SprintRaw $matches[1]
        return (Join-Path $workspace ("Sprints\Sprint_{0}\Daily_Updates" -f $sprintNo))
    }

    if ($name -match '(?i)^Sprint\s+(\d{1,2}).*\.(xlsx|xls|csv|pdf)$') {
        $sprintNo = Normalize-SprintNumber -SprintRaw $matches[1]
        return (Join-Path $workspace ("Sprints\Sprint_{0}\Sprint_Sheet" -f $sprintNo))
    }

    if ($name -match '(?i)sprint master') {
        return (Join-Path $workspace "Sprints\Sprint_Master")
    }

    # Installers / extensions
    if ($ext -in @(".exe", ".msi", ".msix", ".vsix")) {
        return (Join-Path $workspace "Installers")
    }

    # Archives / code bundles
    if ($ext -in @(".zip", ".rar", ".7z")) {
        if ($productKey) {
            return (Join-Path (Get-ProductBasePath $productKey) "Builds_Archives")
        }
        return (Join-Path $workspace "Archive\Compressed")
    }

    # Code / markup / scripts
    if ($ext -in @(".md", ".json", ".html", ".py", ".js", ".ts", ".tsx", ".jsx", ".txt")) {
        if ($productKey) {
            return (Join-Path (Get-ProductBasePath $productKey) "Working_Files")
        }
        return (Join-Path $workspace "Working_Files")
    }

    # Logos
    if ($ext -in @(".svg", ".eps")) {
        return (Join-Path $workspace "UI_UX\Logos")
    }

    # Screenshots / mockups / media
    if ($ext -in @(".png", ".jpg", ".jpeg", ".webp", ".gif")) {
        if ($lowerName -match 'logo|icon') {
            return (Join-Path $workspace "UI_UX\Logos")
        }
        if ($productKey) {
            return (Join-Path (Get-ProductBasePath $productKey) "UI")
        }
        return (Join-Path $workspace "UI_UX\Screenshots")
    }

    if ($ext -in @(".mp4", ".mov", ".avi", ".mkv")) {
        return (Join-Path $workspace "UI_UX\Recordings")
    }

    # Presentations
    if ($ext -in @(".ppt", ".pptx")) {
        if ($productKey) {
            return (Join-Path (Get-ProductBasePath $productKey) "Presentations")
        }
        return (Join-Path $workspace "Presentations\Misc")
    }

    # Spreadsheets / analytics
    if ($ext -in @(".csv")) {
        if ($productKey) {
            return (Join-Path (Get-ProductBasePath $productKey) "Data\CSV")
        }
        if ($lowerName -match 'alert|report|listing|monitoring|rules|data|batch|sample') {
            return (Join-Path $workspace "Analytics\CSV")
        }
        return (Join-Path $workspace "Analytics\CSV")
    }

    if ($ext -in @(".xlsx", ".xls", ".ods")) {
        if ($productKey) {
            return (Join-Path (Get-ProductBasePath $productKey) "Data\Excel")
        }
        if ($lowerName -match 'invoice|reimbursement|declaration|training plan') {
            return (Join-Path $workspace "Admin")
        }
        return (Join-Path $workspace "Analytics\Excel")
    }

    # Word docs
    if ($ext -in @(".doc", ".docx")) {
        if ($lowerName -match 'invoice|declaration|reimbursement|employee|qandle') {
            return (Join-Path $workspace "Admin")
        }

        if ($productKey) {
            if ($lowerName -match 'architecture') {
                return (Join-Path (Get-ProductBasePath $productKey) "Architecture")
            }
            if ($lowerName -match 'prd|requirement|scope|blueprint') {
                return (Join-Path (Get-ProductBasePath $productKey) "PRD")
            }
            return (Join-Path (Get-ProductBasePath $productKey) "Docs")
        }

        return (Join-Path $workspace "Docs\Misc")
    }

    # PDFs
    if ($ext -eq ".pdf") {
        if ($lowerName -match 'invoice|tax invoice|commercial proposal|declaration|reimbursement') {
            return (Join-Path $workspace "Admin")
        }

        if ($productKey) {
            if ($lowerName -match 'architecture') {
                return (Join-Path (Get-ProductBasePath $productKey) "Architecture")
            }
            if ($lowerName -match 'prd|requirement|scope|blueprint|functional overview') {
                return (Join-Path (Get-ProductBasePath $productKey) "PRD")
            }
            if ($lowerName -match 'intro|presentation') {
                return (Join-Path (Get-ProductBasePath $productKey) "Presentations")
            }
            return (Join-Path (Get-ProductBasePath $productKey) "Research")
        }

        if ($lowerName -match 'api|db|standards|frontend_ui_api|saas|vibecoding|enterprise_application') {
            return (Join-Path $workspace "Technical_Docs")
        }

        return (Join-Path $workspace "Research")
    }

    return (Join-Path $workspace "Archive\Misc")
}

# -----------------------------
# Create Folder Structure
# -----------------------------

$folders = @(
    "_Logs",
    "_Input_Reference",
    "Products\Fraud_Fighter\PRD",
    "Products\Fraud_Fighter\Architecture",
    "Products\Fraud_Fighter\Data\CSV",
    "Products\Fraud_Fighter\Data\Excel",
    "Products\Fraud_Fighter\UI",
    "Products\Fraud_Fighter\Presentations",
    "Products\Fraud_Fighter\Research",
    "Products\Fraud_Fighter\Docs",
    "Products\Fraud_Fighter\Working_Files",
    "Products\Fraud_Fighter\Builds_Archives",

    "Products\Transact_Comply\PRD",
    "Products\Transact_Comply\Data\CSV",
    "Products\Transact_Comply\Data\Excel",
    "Products\Transact_Comply\Presentations",
    "Products\Transact_Comply\Research",
    "Products\Transact_Comply\Docs",
    "Products\Transact_Comply\Builds_Archives",

    "Products\PreScreening\Presentations",
    "Products\PreScreening\Research",
    "Products\PreScreening\Docs",

    "Products\EntityHero\Presentations",
    "Products\EntityHero\Research",

    "Products\Adverse_Press_Coverage\Working_Files",
    "Products\Adverse_Press_Coverage\Builds_Archives",

    "Sprints",
    "Analytics\CSV",
    "Analytics\Excel",
    "UI_UX\Logos",
    "UI_UX\Screenshots",
    "UI_UX\Recordings",
    "Presentations\Misc",
    "Technical_Docs",
    "Working_Files",
    "Docs\Misc",
    "Research",
    "Admin",
    "Installers",
    "Archive\Compressed",
    "Archive\Misc"
)

Ensure-Dir $workspace
foreach ($folder in $folders) {
    Ensure-Dir (Join-Path $workspace $folder)
}

Ensure-Dir $logDir
New-Item -ItemType File -Path $logFile -Force | Out-Null

Write-Log "=========================================="
Write-Log "Elite Organizer v3 started"
Write-Log ("Downloads path: " + $downloads)
Write-Log ("Workspace path: " + $workspace)
Write-Log ("DryRun: " + $dryRun)
Write-Log "=========================================="

# -----------------------------
# Pre-clean duplicate names
# -----------------------------

Get-ChildItem -LiteralPath $downloads -File -Force |
Where-Object {
    $_.DirectoryName -ne $workspace -and
    $_.Name -notmatch '^advanced_organizer_.*\.ps1$'
} |
ForEach-Object {
    Safe-Rename $_
}

# Re-read top-level files after renaming
$files = Get-ChildItem -LiteralPath $downloads -File -Force |
Where-Object {
    $_.DirectoryName -ne $workspace -and
    $_.Name -notmatch '^advanced_organizer_.*\.ps1$'
}

# -----------------------------
# Move files
# -----------------------------

foreach ($file in $files) {
    try {
        $destination = Get-DestinationForFile -File $file

        if ([string]::IsNullOrWhiteSpace($destination)) {
            Write-Log ("SKIPPED: " + $file.FullName)
            continue
        }

        Safe-Move -File $file -DestinationFolder $destination
    }
    catch {
        Write-Log ("ERROR moving {0} :: {1}" -f $file.FullName, $_.Exception.Message)
    }
}

# -----------------------------
# Optional: move top-level extracted folders
# -----------------------------

Get-ChildItem -LiteralPath $downloads -Directory -Force |
Where-Object {
    $_.FullName -ne $workspace
} |
ForEach-Object {
    try {
        $folderName = $_.Name
        $productKey = Get-ProductKey -Name $folderName

        if ($productKey) {
            $dest = Join-Path (Get-ProductBasePath $productKey) "Working_Files"
        }
        else {
            $dest = Join-Path $workspace "Archive\Misc"
        }

        Ensure-Dir $dest

        $targetPath = Join-Path $dest $folderName
        $counter = 2
        while (Test-Path -LiteralPath $targetPath) {
            $targetPath = Join-Path $dest ("{0}-{1}" -f $folderName, $counter)
            $counter++
        }

        if ($dryRun) {
            Write-Log ("DRYRUN MOVE DIR: {0} -> {1}" -f $_.FullName, $targetPath)
        }
        else {
            Move-Item -LiteralPath $_.FullName -Destination $targetPath -Force
            Write-Log ("MOVED DIR: {0} -> {1}" -f $_.FullName, $targetPath)
        }
    }
    catch {
        Write-Log ("ERROR moving folder {0} :: {1}" -f $_.FullName, $_.Exception.Message)
    }
}

Write-Log "=========================================="
Write-Log "Elite Organizer v3 completed"
Write-Log "=========================================="

Write-Host ""
Write-Host "Done."
Write-Host ("Workspace: " + $workspace)
Write-Host ("Log file : " + $logFile)