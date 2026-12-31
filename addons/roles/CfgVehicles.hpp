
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
                    class DUI_BecomeFTL {
                        displayName = CSTRING(action_ftl);
                        condition = "true";
                        exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                        statement = QUOTE([ARR_2(_player,""ftl"")] call FUNC(setOverrideIcon));
                        showDisabled = 1;
                        icon = QPATHTOEF(main,UI\icon_styles\standard\iconFTL_ca.paa);
                    };
                    class DUI_BecomeMG {
                        displayName = CSTRING(action_auto_rifleman);
                        condition = "true";
                        exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                        statement = QUOTE([ARR_2(_player,""auto_rifleman"")] call FUNC(setOverrideIcon));
                        showDisabled = 1;
                        icon = "a3\ui_f\data\map\vehicleicons\iconManMG_ca.paa";
                    };
                    class DUI_BecomeAT {
                        displayName = CSTRING(action_at_gunner);
                        condition = "true";
                        exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                        statement = QUOTE([ARR_2(_player,""at_gunner"")] call FUNC(setOverrideIcon));
                        showDisabled = 1;
                        icon = "a3\ui_f\data\map\vehicleicons\iconManAT_ca.paa";
                    };
                    class DUI_BecomeGrenadier {
                        displayName = CSTRING(action_Grenadier);
                        condition = "true";
                        exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                        statement = QUOTE([ARR_2(_player,""grenadier"")] call FUNC(setOverrideIcon));
                        showDisabled = 1;
                        icon = QPATHTOEF(main,UI\icon_styles\standard\iconGrenadier_ca.paa);
                    };
                    class DUI_BecomeMarksman {
                        displayName = CSTRING(action_Marksman);
                        condition = "true";
                        exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                        statement = QUOTE([ARR_2(_player,""marksman"")] call FUNC(setOverrideIcon));
                        showDisabled = 1;
                        icon = QPATHTOEF(main,UI\icon_styles\standard\iconMarksman_ca.paa);
                    };
                    class DUI_BecomeEngineer {
                        displayName = CSTRING(action_Engineer);
                        condition = "true";
                        exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                        statement = QUOTE([ARR_2(_player,""engineer"")] call FUNC(setOverrideIcon));
                        showDisabled = 1;
                        icon = "a3\ui_f\data\map\vehicleicons\iconManEngineer_ca.paa";
                    };
                    class DUI_BecomeEOD {
                        displayName = CSTRING(action_explosive_specialist);
                        condition = "true";
                        exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                        statement = QUOTE([ARR_2(_player,""explosive_specialist"")] call FUNC(setOverrideIcon));
                        showDisabled = 1;
                        icon = "a3\ui_f\data\map\vehicleicons\iconManExplosive_ca.paa";
                    };
                    class DUI_BecomeRifleman {
                        displayName = CSTRING(action_Rifleman);
                        condition = "true";
                        exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                        statement = QUOTE([ARR_2(_player,""rifleman"")] call FUNC(setOverrideIcon));
                        showDisabled = 1;
                        icon = "a3\ui_f\data\map\vehicleicons\iconMan_ca.paa";
                    };
                    class DUI_ResetIcon {
                        displayName = CSTRING(ResetIcon);
                        condition = "true";
                        exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                        statement = QUOTE([ARR_2(_player,"""")] call FUNC(setOverrideIcon));
                        showDisabled = 1;
                        icon = "a3\ui_f\data\map\vehicleicons\iconMan_ca.paa";
                    };
                };
            };
        };
    };
};
