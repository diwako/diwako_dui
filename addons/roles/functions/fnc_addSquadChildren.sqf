#include "..\script_component.hpp"
/*
 * Author: PabstMirror, cplhardcore
 * Gets the squad child actions
 *
 * Arguments:
 * 0: Target (not used) <OBJECT>
 * 1: Player <OBJECT>
 *
 * Return Value:
 * Children actions <ARRAY>
 *
 * Example:
 * [player, player] call dui_radar_fnc_addSquadChildren
 *
 * Public: No
 */

params ["", "_player"];

private _fnc_color = {
    (switch (toUpper _this) do {
        case "RED": {missionNamespace getVariable ["ace_nametags_nametagColorRed", [221, 0, 0]]};
        case "GREEN": {missionNamespace getVariable ["ace_nametags_nametagColorGreen", [0, 221, 0]]};
        case "BLUE": {missionNamespace getVariable ["ace_nametags_nametagColorBlue", [0, 0, 221]]};
        case "YELLOW": {missionNamespace getVariable ["ace_nametags_nametagColorYellow", [221, 221, 0]]};
        default {missionNamespace getVariable ["ace_nametags_nametagColorMain", [255, 255, 255]]};
    }) call BIS_fnc_colorRGBtoHTML
};
private _namespace = missionNamespace getVariable format[QEGVAR(main,icon_%1), diwako_dui_icon_style];
private _units = (units group _player) - [_player];

private _dropAction = ["drop", localize "str_a3_endgame_notifications_title_drop", "\a3\ui_f\data\igui\cfg\actions\ico_off_ca.paa",
    {[_target] joinSilent grpNull}, {true}] call ace_interact_menu_fnc_createAction;

private _colorActions = ["RED", "GREEN", "BLUE", "YELLOW", "MAIN"] apply {
    private _icon = ["\z\ace\addons\interaction\UI\team\team_white_ca.paa", _x call _fnc_color];
    [_x, localize format ["str_assign_%1", _x], _icon,
        {[_target, _this#2] call ace_interaction_fnc_joinTeam}, {assignedTeam _target != _this#2}, {}, _x] call ace_interact_menu_fnc_createAction
};


private _config = configFile >> "Cfg3DEN" >> "Object">> "AttributeCategories" >> "dui_attributes" >> "Attributes" >> "unitType" >> "Values";
private _roleActions = configProperties [_config,"isClass _x && {getNumber (_x >> 'isSettable') == 1}", true] apply {
    private _roleConfig = _x;

    private _role = getText (_roleConfig >> "value");
    private _icon = _namespace getVariable [_role, DUI_RIFLEMAN];

    [
        format ["dui_roles_squadManagement_%1", _role],
        localize format ["str_diwako_dui_roles_action_%1", _role],
        _icon,
        {
            [_target, _this#2] call FUNC(setOverrideIcon);
        },
        {true},
        {},
        _role
    ] call ace_interact_menu_fnc_createAction
};

private _resetAction = ["dui_roles_squadManagement_resetIcon",
        localize "STR_diwako_dui_roles_ResetIcon",
    "", {
        [_target, ""] call FUNC(setOverrideIcon);
    }, {true}, {}, ""] call ace_interact_menu_fnc_createAction;
_roleActions pushBack _resetAction;
private _colorMenu = ["colorMenu", LLSTRING(Colormanagement), "", {}, {true}] call ace_interact_menu_fnc_createAction;
private _roleMenu = ["roleMenu", LLSTRING(Iconmanagement), "", {}, {true}] call ace_interact_menu_fnc_createAction;

_units apply {
    private _unit = _x;
    private _icon = [(_unit getVariable [QEGVAR(radar,compass_icon), DUI_RIFLEMAN]), (assignedTeam _unit) call _fnc_color];
    private _actionUnit = [hashValue _unit, [_unit, true] call ace_common_fnc_getName, _icon, {}, {true}] call ace_interact_menu_fnc_createAction;

    [
        _actionUnit,
        [
            [_colorMenu, _colorActions apply {[_x, [], _unit]}],
            [_roleMenu, _roleActions apply {[_x, [], _unit]}],
            [_dropAction, []]
        ],
        _unit
    ]
}