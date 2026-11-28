#include "..\script_component.hpp"

// Reset the cache
GVAR(lineAlphaCache) = GVAR(lineAlphaCache) apply {1};
GVAR(bearingAlphaCache) = GVAR(bearingAlphaCache) apply {1};
GVAR(CompassShown) = true;
// Show the compass and make sure it is not shown if the map is open
([QGVAR(Compass)] call BIS_fnc_rscLayer) cutRsc [QGVAR(Compass), "PLAIN", 0, false];
private _dialog = uiNamespace getVariable QGVAR(Compass);
if (!isNull _dialog) then {
    private _ctrl = _dialog displayCtrl BACKDROP_IDC;
    _ctrl ctrlSetTextColor GVAR(BackdropColor);
    _ctrl ctrlCommit 0;
};

GVAR(drawEh) = addMissionEventHandler ["Draw3D", {call FUNC(onDraw)}];
