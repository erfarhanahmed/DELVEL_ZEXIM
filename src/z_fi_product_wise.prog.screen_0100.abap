
PROCESS BEFORE OUTPUT.
  MODULE status_0100.
  MODULE ztabstrip_active_tab_set.
  CALL SUBSCREEN sub1 INCLUDING wa_tabstrip-prog wa_tabstrip-subscreen.
  CALL SUBSCREEN sub2 INCLUDING wa_tabstrip-prog wa_tabstrip-subscreen.
  CALL SUBSCREEN sub3 INCLUDING wa_tabstrip-prog wa_tabstrip-subscreen.
  CALL SUBSCREEN sub4 INCLUDING wa_tabstrip-prog wa_tabstrip-subscreen.

PROCESS AFTER INPUT.
  CALL SUBSCREEN sub1.
  CALL SUBSCREEN sub2.
  CALL SUBSCREEN sub3.
  CALL SUBSCREEN sub4.
  MODULE ztabstrip_active_tab_get.
  MODULE user_command_0100.
