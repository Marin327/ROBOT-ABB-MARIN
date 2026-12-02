MODULE Module1

    CONST robtarget Target_10:=[[350,0,400],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
    CONST robtarget Target_20:=[[350,150,400],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
    CONST robtarget Target_30:=[[350,150,250],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
    CONST robtarget Target_40:=[[250,-150,350],[0,0,1,0],[0,0,0,0],[9E9,9E9,9E9,9E9,9E9,9E9]];

    PROC main()
        WHILE TRUE DO
            Path_10;
            WaitTime 0.5;
        ENDWHILE
    ENDPROC

    PROC Path_10()
        MoveJ Target_10, v300, fine, tool0;
        MoveL Target_20, v150, z10, tool0;
        MoveL Target_30, v150, z10, tool0;
        MoveL Target_40, v150, z10, tool0;
        MoveJ Target_10, v300, fine, tool0;
    ENDPROC

ENDMODULE