#include "script_component.hpp"
params [["_unit", objNull, [objNull]], ["_icon", 0, [0]]];
diag_log format ["Setting override icon FOR %1 to %2", _unit, _this#2];
private _namespace = missionNamespace getVariable format[QEGVAR(main,icon_%1), diwako_dui_icon_style];
switch (_icon) do {
    case 0: {
        _unit setVariable [QGVAR(override_icon), "", true];
    };
    case 1: {
        _unit setVariable [QGVAR(override_icon), _namespace getVariable ["rifleman", DUI_RIFLEMAN], true];
    };
    case 2: {
        _unit setVariable [QGVAR(override_icon), _namespace getVariable ["auto_rifleman", DUI_AUTO_RIFLEMAN], true];
    };
    case 3: {
        _unit setVariable [QGVAR(override_icon), _namespace getVariable ["at_gunner", DUI_AT_GUNNER], true];
    };
    case 4: {
        _unit setVariable [QGVAR(override_icon), _namespace getVariable ["engineer", DUI_ENGINEER], true];
    };
    case 5: {
        _unit setVariable [QGVAR(override_icon), _namespace getVariable ["explosive_specialist", DUI_EXPLOSIVE_SPECIALIST], true];
    };
};