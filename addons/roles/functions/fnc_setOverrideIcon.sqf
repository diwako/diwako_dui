#include "script_component.hpp"
params [["_unit", objNull, [objNull]], ["_icon", 0, [0]], ["_override", false, [false]]];
private _namespace = missionNamespace getVariable format[QEGVAR(main,icon_%1), diwako_dui_icon_style];
if (!_override && (_unit getVariable [QGVAR(override_locked), false])) exitWith {
    [LLSTRING(Iconlocked), 1.5, _unit] call ace_common_fnc_displayTextStructured
};
if (_override && (_icon == 0)) then {
    _unit setVariable [QGVAR(override_locked), false, true];
};
if (_override && (_icon != 0)) then {
    _unit setVariable [QGVAR(override_locked), true, true];
};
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
    case 6: {
        _unit setVariable [QGVAR(override_icon), _namespace getVariable ["grenadier", DUI_GRENADIER], true];
    };
    case 7: {
        _unit setVariable [QGVAR(override_icon), _namespace getVariable ["marksman", DUI_MARKSMAN], true];
    };
    case 8: {
        _unit setVariable [QGVAR(override_icon), _namespace getVariable ["AlphaFTL", DUI_AFTL], true];
    };
    case 9: {
        _unit setVariable [QGVAR(override_icon), _namespace getVariable ["BravoFTL", DUI_BFTL], true];
    };
    case 10: {
        _unit setVariable [QGVAR(override_icon), _namespace getVariable ["CharlieFTL", DUI_CFTL], true];
    };
    case 11: {
        _unit setVariable [QGVAR(override_icon), _namespace getVariable ["DeltaFTL", DUI_DFTL], true];
    };
};