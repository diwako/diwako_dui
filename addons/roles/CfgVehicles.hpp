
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
                        icon = "a3\ui_f\data\map\vehicleicons\iconManMG_ca.paa";
                    };
                    class DUI_BecomeAT {
                        displayName = CSTRING(BecomeAT);
                        condition = "true";
                        exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                        statement = QUOTE([ARR_2(_player,3)] call FUNC(setOverrideIcon));
                        showDisabled = 1;
                        icon = "a3\ui_f\data\map\vehicleicons\iconManAT_ca.paa";
                    };
                    class DUI_BecomeEngineer {
                        displayName = CSTRING(BecomeEngineer);
                        condition = "true";
                        exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                        statement = QUOTE([ARR_2(_player,4)] call FUNC(setOverrideIcon));
                        showDisabled = 1;
                        icon = "a3\ui_f\data\map\vehicleicons\iconManEngineer_ca.paa";
                    };
                    class DUI_BecomeEOD {
                        displayName = CSTRING(BecomeEOD);
                        condition = "true";
                        exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                        statement = QUOTE([ARR_2(_player,5)] call FUNC(setOverrideIcon));
                        showDisabled = 1;
                        icon = "a3\ui_f\data\map\vehicleicons\iconManExplosive_ca.paa";
                    };
                    class DUI_BecomeGrenadier {
                        displayName = CSTRING(BecomeGrenadier);
                        condition = "true";
                        exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                        statement = QUOTE([ARR_2(_player,6)] call FUNC(setOverrideIcon));
                        showDisabled = 1;
                        icon = QPATHTOEF(main,UI\icon_styles\standard\iconGrenadier_ca.paa);
                    };
                    class DUI_BecomeMarksman {
                        displayName = CSTRING(BecomeMarksman);
                        condition = "true";
                        exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                        statement = QUOTE([ARR_2(_player,7)] call FUNC(setOverrideIcon));
                        showDisabled = 1;
                        icon = QPATHTOEF(main,UI\icon_styles\standard\iconMarksman_ca.paa);
                    };
                    class DUI_BecomeRifleman {
                        displayName = CSTRING(BecomeRifleman);
                        condition = "true";
                        exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                        statement = QUOTE([ARR_2(_player,1)] call FUNC(setOverrideIcon));
                        showDisabled = 1;
                        icon = "a3\ui_f\data\map\vehicleicons\iconMan_ca.paa";
                    };
                    class DUI_ResetIcon {
                        displayName = CSTRING(ResetIcon);
                        condition = "true";
                        exceptions[] = {"isNotSwimming", "isNotInside", "isNotSitting", "isNotOnLadder", "isNotRefueling"};
                        statement = QUOTE([ARR_2(_player,0)] call FUNC(setOverrideIcon));
                        showDisabled = 1;
                        icon = "a3\ui_f\data\map\vehicleicons\iconMan_ca.paa";
                    };
                };
            };
        };
    };
};