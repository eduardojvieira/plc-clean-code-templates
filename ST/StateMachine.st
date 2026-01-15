(*
    FUNCTION_BLOCK FB_MachineControl
    Professional CASE-based State Machine template.
*)
VAR_INPUT
    xStart      : BOOL;    (* Start command *)
    xStop       : BOOL;    (* Stop command *)
    xReset      : BOOL;    (* Reset fault *)
    xEmergency  : BOOL;    (* Emergency stop (Active Low) *)
END_VAR

VAR_OUTPUT
    xRunning    : BOOL;
    xFaulted    : BOOL;
    iState      : INT;     (* Current State ID *)
END_VAR

VAR
    iNextState  : INT := 0;
END_VAR

(* ---------------- Lógica de Estados ---------------- *)

(* Emergency Stop Handling *)
IF NOT xEmergency THEN
    iNextState := 999; (* Fault State *)
END_IF

CASE iNextState OF
    0: (* IDLE *)
        xRunning := FALSE;
        xFaulted := FALSE;
        IF xStart THEN
            iNextState := 10;
        END_IF

    10: (* INITIALIZING *)
        (* Perform checks here *)
        iNextState := 20;

    20: (* RUNNING *)
        xRunning := TRUE;
        IF xStop THEN
            iNextState := 0;
        END_IF

    999: (* FAULT *)
        xRunning := FALSE;
        xFaulted := TRUE;
        IF xReset THEN
            iNextState := 0;
        END_IF
END_CASE

iState := iNextState;
