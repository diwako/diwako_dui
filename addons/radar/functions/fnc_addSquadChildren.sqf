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

private _units = (units group _player) - [_player];

private _dropAction = ["drop", localize "str_a3_endgame_notifications_title_drop", "\a3\ui_f\data\igui\cfg\actions\ico_off_ca.paa",
    {[_target] joinSilent grpNull}, {true}] call ace_interact_menu_fnc_createAction;

private _colorActions = ["RED", "GREEN", "BLUE", "YELLOW", "MAIN"] apply {
    private _icon = [QPATHTOF(UI\team_white_ca.paa), _x call _fnc_color];
    [_x, localize format ["str_assign_%1", _x], _icon,
        {[_target, _this#2] call ace_interaction_fnc_joinTeam}, {assignedTeam _target != _this#2}, {}, _x] call ace_interact_menu_fnc_createAction
};

private _roleActions = [0,1,2,3,4,5] apply {
    private _icon = switch _x do {
        case 0: {""};
        case 1: {QPATHTOEF(main,UI\icon_styles\Everlight\Everlight_iconMan_ca.paa)};
        case 2: {QPATHTOEF(main,UI\icon_styles\Everlight\Everlight_iconManMG_ca.paa)};
        case 3: {QPATHTOEF(main,UI\icon_styles\Everlight\Everlight_iconManAT_ca.paa)};
        case 4: {QPATHTOEF(main,UI\icon_styles\Everlight\Everlight_iconManEngineer_ca.paa)};
        case 5: {QPATHTOEF(main,UI\icon_styles\Everlight\Everlight_iconManExplosive_ca.paa)};
    };
    [format ["dui_radar_squadManagement_%1", _x],
        localize format ["STR_diwako_dui_radar_%1", ["ResetIcon","BecomeRifleman","BecomeMG","BecomeAT","BecomeEngineer","BecomeEOD"] # _x],
    _icon, {
        diag_log format ["DUI: Role action triggered. Target: %1, ID: %2", _target, _this#2];
        [_target, _this#2] call FUNC(setOverrideIcon);
    }, {true}, {}, _x] call ace_interact_menu_fnc_createAction
};

private _colorMenu = ["colorMenu", LLSTRING(Colormanagement), "", {}, {true}] call ace_interact_menu_fnc_createAction;
private _roleMenu = ["roleMenu", LLSTRING(Iconmanagement), "", {}, {true}] call ace_interact_menu_fnc_createAction;

private _actions = _units apply {
    private _unit = _x;
    private _icon = [QPATHTOF(UI\team_white_ca.paa), (assignedTeam _unit) call _fnc_color];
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
};

_actions