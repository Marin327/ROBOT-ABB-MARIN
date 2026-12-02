MODULE Module1

    VAR bool do1_sim := FALSE;
    VAR num cycle_count := 0;

    CONST robtarget Target_10:=[[350,0,400],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
    CONST robtarget Target_20:=[[350,150,400],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
    CONST robtarget Target_30:=[[350,150,250],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
    CONST robtarget Target_40:=[[250,-150,350],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];

    PROC main()
        WHILE TRUE DO
            Path_10;
            Run_Cycle_Logic;
        ENDWHILE
    ENDPROC

    PROC Path_10()
        do1_sim := FALSE;
        MoveJ Target_10, v300, fine, tool0;
        MoveL Target_20, v150, z5, tool0;

        do1_sim := TRUE;
        MoveL Target_30, v150, fine, tool0;

        IF do1_sim = TRUE THEN
            WaitTime 0.2;
        ENDIF

        MoveL Target_40, v150, z5, tool0;
        do1_sim := FALSE;

        MoveJ Target_10, v300, fine, tool0;
    ENDPROC

    PROC Run_Cycle_Logic()
        Incr cycle_count;

        IF cycle_count MOD 4 = 0 THEN
            WaitTime 1.5;
        ELSE
            WaitTime 0.5;
        ENDIF
    ENDPROC

ENDMODULE