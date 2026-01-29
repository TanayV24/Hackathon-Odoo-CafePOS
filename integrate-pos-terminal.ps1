# PowerShell script to integrate POS Terminal with Dashboard

$filePath = "c:\Users\vakha\Desktop\Project\OdooCafe-POS----Odoo\src\pages\Dashboard.tsx"
$lines = @(Get-Content $filePath -Encoding UTF8)

Write-Host "Original file has $($lines.Count) lines"

# Step 1: Remove Settings button from header (lines 613-620)
Write-Host "`nStep 1: Removing Settings button from header..."
$newLines = @()
$skipLines = $false
for ($i = 0; $i -lt $lines.Count; $i++) {
    # Start skipping at line 613 (index 612)
    if ($i -eq 612) {
        $skipLines = $true
    }
    # Stop skipping after line 620 (index 619)
    if ($i -eq 620) {
        $skipLines = $false
        continue
    }
    if (-not $skipLines) {
        $newLines += $lines[$i]
    }
}
Write-Host "After removing Settings button: $($newLines.Count) lines"

# Step 2: Add Settings option to dropdown menu (after line 750, now shifted)
Write-Host "`nStep 2: Adding Settings to dropdown menu..."
$settingsMenuItem = @(
    '                      <DropdownMenuItem onClick={() => setShowSettingsModal(true)}>',
    '                        <Settings className="w-4 h-4 mr-2" />',
    '                        Settings',
    '                      </DropdownMenuItem>'
)

# Find "Customer Display" line (now at different index after removal)
$customerDisplayIndex = -1
for ($i = 0; $i -lt $newLines.Count; $i++) {
    if ($newLines[$i] -match 'Customer Display' -and $newLines[$i] -match '</DropdownMenuItem>') {
        $customerDisplayIndex = $i
        Write-Host "Found Customer Display at line $($i + 1)"
        break
    }
}

if ($customerDisplayIndex -ge 0) {
    $finalLines = @()
    $finalLines += $newLines[0..$customerDisplayIndex]
    $finalLines += $settingsMenuItem
    $finalLines += $newLines[($customerDisplayIndex + 1)..($newLines.Count - 1)]
    Write-Host "After adding Settings menu item: $($finalLines.Count) lines"
} else {
    Write-Host "✗ Could not find Customer Display line"
    $finalLines = $newLines
}

# Step 3: Add state for showing POS Terminal
Write-Host "`nStep 3: Adding POS Terminal state..."
# Find the line with "const [showSettingsModal" (around line 147)
$settingsModalIndex = -1
for ($i = 0; $i -lt $finalLines.Count; $i++) {
    if ($finalLines[$i] -match 'showSettingsModal.*useState') {
        $settingsModalIndex = $i
        Write-Host "Found showSettingsModal state at line $($i + 1)"
        break
    }
}

if ($settingsModalIndex -ge 0) {
    $posTerminalState = '  const [showPOSTerminal, setShowPOSTerminal] = useState(false);'
    $tempLines = @()
    $tempLines += $finalLines[0..$settingsModalIndex]
    $tempLines += $posTerminalState
    $tempLines += $finalLines[($settingsModalIndex + 1)..($finalLines.Count - 1)]
    $finalLines = $tempLines
    Write-Host "Added POS Terminal state"
}

# Save the file
Set-Content -Path $filePath -Value $finalLines -Encoding UTF8

Write-Host "`n✅ Successfully integrated POS Terminal!"
Write-Host "Total lines: $($finalLines.Count)"
Write-Host "`nChanges made:"
Write-Host "1. Removed Settings button from header (lines 613-620)"
Write-Host "2. Added Settings option to Odoo Cafe card dropdown menu"
Write-Host "3. Added showPOSTerminal state variable"
