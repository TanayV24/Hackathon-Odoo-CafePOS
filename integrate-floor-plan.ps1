# Direct line insertion approach

$filePath = "c:\Users\vakha\Desktop\Project\OdooCafe-POS----Odoo\src\pages\Dashboard.tsx"
$lines = @(Get-Content $filePath -Encoding UTF8)

Write-Host "Original file has $($lines.Count) lines"

# Step 1: Add Settings button after line 612 (before line 613's </div>)
$settingsButton = @(
    '            <Button',
    '              variant="ghost"',
    '              size="icon"',
    '              className="h-8 w-8"',
    '              onClick={() => setShowSettingsModal(true)}',
    '            >',
    '              <Settings className="w-4 h-4" />',
    '            </Button>'
)

# Insert after line 612 (index 611)
$newLines = @()
$newLines += $lines[0..611]  # Lines 1-612
$newLines += $settingsButton
$newLines += $lines[612..($lines.Count - 1)]  # Lines 613 onwards

Write-Host "After adding button: $($newLines.Count) lines"

# Step 2: Add FloorPlanSettings component before line 1844 (which is now shifted)
# The original line 1844 is now at index 1844 + 8 = 1852
$floorPlanComponent = @(
    '',
    '      <FloorPlanSettings',
    '        open={showSettingsModal}',
    '        onOpenChange={setShowSettingsModal}',
    '        floorPlanEnabled={floorPlanEnabled}',
    '        setFloorPlanEnabled={setFloorPlanEnabled}',
    '        floors={floors}',
    '        tables={tables}',
    '        selectedTables={selectedTables}',
    '        setSelectedTables={setSelectedTables}',
    '        newTableRow={newTableRow}',
    '        setNewTableRow={setNewTableRow}',
    '        fetchFloors={fetchFloors}',
    '        fetchTables={fetchTables}',
    '        saveFloor={saveFloor}',
    '        saveTable={saveTable}',
    '        deleteTables={deleteTables}',
    '        duplicateTables={duplicateTables}',
    '      />'
)

# Insert before the shifted line 1844 (now at index 1851)
$finalLines = @()
$finalLines += $newLines[0..1850]  # Up to line 1851
$finalLines += $floorPlanComponent
$finalLines += $newLines[1851..($newLines.Count - 1)]  # Rest of the file

Write-Host "After adding component: $($finalLines.Count) lines"

# Save the file
Set-Content -Path $filePath -Value $finalLines -Encoding UTF8

Write-Host "`n✅ Successfully integrated Floor Plan Settings!"
Write-Host "Added Settings button after line 612"
Write-Host "Added FloorPlanSettings component before line 1844"
