// Instructions for adding Floor Plan Settings to Dashboard.tsx

/**
 * STEP 1: Add Settings button next to "Odoo Cafe POS" title
 * 
 * Find line ~612 with: <h1 className="text-xl font-bold">Odoo Cafe POS</h1>
 * 
 * Replace the closing </div> on line ~613 with:
 */

<h1 className="text-xl font-bold">Odoo Cafe POS</h1>
<Button
  variant="ghost"
  size="icon"
  className="h-8 w-8"
  onClick={() => setShowSettingsModal(true)}
>
  <Settings className="w-4 h-4" />
</Button>
</div >

    /**
     * STEP 2: Add FloorPlanSettings component before the final closing tags
     * 
     * Find the end of the component (around line ~1845), just before:
     *   </div>
     * );
     * }
     * 
     * Add this BEFORE the closing </div>:
     */

    <FloorPlanSettings
        open={showSettingsModal}
        onOpenChange={setShowSettingsModal}
        floorPlanEnabled={floorPlanEnabled}
        setFloorPlanEnabled={setFloorPlanEnabled}
        floors={floors}
        tables={tables}
        selectedTables={selectedTables}
        setSelectedTables={setSelectedTables}
        newTableRow={newTableRow}
        setNewTableRow={setNewTableRow}
        fetchFloors={fetchFloors}
        fetchTables={fetchTables}
        saveFloor={saveFloor}
        saveTable={saveTable}
        deleteTables={deleteTables}
        duplicateTables={duplicateTables}
    />
