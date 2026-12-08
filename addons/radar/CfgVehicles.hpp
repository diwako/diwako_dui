
class CfgVehicles {
    class Man;
    class CAManBase: Man {
        class ACE_SelfActions {
            class ACE_TeamManagement {
                class DUI_IconManagement {
                    displayName = CSTRING(IconManagement);
                    statement = "";
                    exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                    showDisabled = 0;
                    class DUI_BecomeMG {
                        displayName = CSTRING(BecomeMG);
                        condition = "true";
                        exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                        statement = QUOTE([ARR_2(_player,2)] call FUNC(setOverrideIcon));
                        showDisabled = 1;
                        icon = QPATHTOEF(main,UI\icon_styles\Everlight\Everlight_iconManMG_ca.paa);
                    };
                    class DUI_BecomeAT {
                        displayName = CSTRING(BecomeAT);
                        condition = "true";
                        exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                        statement = QUOTE([ARR_2(_player,3)] call FUNC(setOverrideIcon));
                        showDisabled = 1;
                        icon = QPATHTOEF(main,UI\icon_styles\Everlight\Everlight_iconManAT_ca.paa);
                    };
                    class DUI_BecomeEngineer {
                        displayName = CSTRING(BecomeEngineer);
                        condition = "true";
                        exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                        statement = QUOTE([ARR_2(_player,4)] call FUNC(setOverrideIcon));
                        showDisabled = 1;
                        icon = QPATHTOEF(main,UI\icon_styles\Everlight\Everlight_iconManEngineer_ca.paa);
                    };
                    class DUI_BecomeEOD {
                        displayName = CSTRING(BecomeEOD);
                        condition = "true";
                        exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                        statement = QUOTE([ARR_2(_player,5)] call FUNC(setOverrideIcon));
                        showDisabled = 1;
                        icon = QPATHTOEF(main,UI\icon_styles\Everlight\Everlight_iconManExplosive_ca.paa);
                    };
                    class DUI_BecomeRifleman {
                        displayName = CSTRING(BecomeRifleman);
                        condition = "true";
                        exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                        statement = QUOTE([ARR_2(_player,1)] call FUNC(setOverrideIcon));
                        showDisabled = 1;
                        icon = QPATHTOEF(main,UI\icon_styles\Everlight\Everlight_iconMan_ca.paa);
                    };
                    class DUI_ResetIcon {
                        displayName = CSTRING(ResetIcon);
                        condition = "true";
                        exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                        statement = QUOTE([ARR_2(_player,0)] call FUNC(setOverrideIcon));
                        showDisabled = 1;
                    };
                };
                class ACE_remoteTeamManagement {
                    condition = "false";
                };
                class DUI_remoteTeamManagement {
                    displayName = CSTRING(SquadManagement);
                    condition = QUOTE((ace_interaction_remoteTeamManagement) && {_player == leader _player});
                    exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                    insertChildren = QUOTE(call FUNC(addSquadChildren));
                };
            };
        };
    };
};