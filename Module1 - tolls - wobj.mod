MODULE Module1

    VAR bool do1_sim := FALSE;
    VAR num cycle_count := 0;
    CONST num max_cycles := 5;

    ! ?????????? ? 80 mm ?????????? ?? Z ?????? ??????
    PERS tooldata tool_sim := [TRUE, [[0,0,80],[1,0,0,0]], [0.5,[0,0,40],[1,0,0,0],0,0,0]];

    ! ????????????? workobject ?????? wobj0
    PERS wobjdata wobj_sim := [FALSE, TRUE, "", [[0,0,0],[1,0,0,0]], [[0,0,0],[1,0,0,0]]];

    CONST robtarget Target_10 := [[350,0,400],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
    CONST robtarget Target_20 := [[350,150,400],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
    CONST robtarget Target_30 := [[350,150,250],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
    CONST robtarget Target_40 := [[250,-150,350],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];

    PROC main()
        cycle_count := 0;

        WHILE cycle_count < max_cycles DO
            Path_10;
            Run_Cycle_Logic;
        ENDWHILE

        do1_sim := FALSE;
        MoveJ Target_10, v300, fine, tool_sim\WObj:=wobj_sim;
        Stop;
    ENDPROC

    PROC Path_10()
        do1_sim := FALSE;
        MoveJ Target_10, v300, fine, tool_sim\WObj:=wobj_sim;
        MoveL Target_20, v150, z5, tool_sim\WObj:=wobj_sim;

        do1_sim := TRUE;
        MoveL Target_30, v150, fine, tool_sim\WObj:=wobj_sim;

        IF do1_sim = TRUE THEN
            WaitTime 0.2;
        ENDIF

        MoveL Target_40, v150, z5, tool_sim\WObj:=wobj_sim;
        do1_sim := FALSE;

        MoveJ Target_10, v300, fine, tool_sim\WObj:=wobj_sim;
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