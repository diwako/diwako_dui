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
        _unit setVariable [QGVAR(override_icon), "rifleman", true];
    };
    case 2: {
        _unit setVariable [QGVAR(override_icon), "auto_rifleman", true];
    };
    case 3: {
        _unit setVariable [QGVAR(override_icon), "at_gunner", true];
    };
    case 4: {
        _unit setVariable [QGVAR(override_icon), "engineer", true];
    };
    case 5: {
        _unit setVariable [QGVAR(override_icon), "explosive_specialist", true];
    };
    case 6: {
        _unit setVariable [QGVAR(override_icon), "grenadier", true];
    };
    case 7: {
        _unit setVariable [QGVAR(override_icon), "marksman", true];
    };
    case 8: {
        _unit setVariable [QGVAR(override_icon), "ftl", true];
    };
};