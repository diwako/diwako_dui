#include "script_component.hpp"
params [["_unit", objNull, [objNull]], ["_icon", "", [""]], ["_override", false, [false]]];
if (!_override && (_unit getVariable [QGVAR(override_locked), false])) exitWith {
    [LLSTRING(Iconlocked), 1.5, _unit] call ace_common_fnc_displayTextStructured
};
if (_override && (_icon == "")) then {
    _unit setVariable [QGVAR(override_locked), false, true];
};
if (_override && (_icon != "")) then {
    _unit setVariable [QGVAR(override_locked), true, true];
};
_unit setVariable [QGVAR(override_icon), _icon, true];
