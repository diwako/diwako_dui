/**
Public: Yes
**/

params [["_code", {}, [{}]]];

if (_code isEqualTo {}) then {
    diwako_dui_custom_code = nil;
} else {
    diwako_dui_custom_code = _code;
};
