#Requires AutoHotkey v2.0
#MaxThreadsPerHotkey 2
#Warn All, Off

; Force the script to run as Administrator automatically
if !A_IsAdmin {
    Run('*RunAs "' A_ScriptFullPath '"')
    ExitApp()
}

global toggled := false

$F6::
{
    global toggled
    toggled := !toggled

    ; ============================================================
    ; TURN OFF
    ; ============================================================
    if (!toggled) {
        ToolTip("Showroom Test Macro Stopped")
        Sleep(1000)
        ToolTip()
        return
    }

    ; ============================================================
    ; IMPORTANT:
    ; Wait for the physical F6 key to be released before starting.
    ; ============================================================
    KeyWait("F6")

    if (!toggled)
        return

    ToolTip("TESTING: Showroom Navigation & 47x Buy Active")

    ; ============================================================
    ; SHOWROOM NAVIGATION + 47 CAR PURCHASES
    ; ============================================================
    Loop 1
    {
        if (!toggled)
            break

        ; ========================================================
        ; 1. BACK OUT AND NAVIGATE TO SHOWROOM
        ; ========================================================
        Send("{Up}")
        Sleep(600)
        if (!toggled)
            break

        Send("{Up}")
        Sleep(900)
        if (!toggled)
            break

        Send("{Left}")
        Sleep(900)
        if (!toggled)
            break

        Send("{Left}")
        Sleep(900)
        if (!toggled)
            break

        Send("{Down}")
        Sleep(300)
        if (!toggled)
            break

        Send("{Enter}")
        Sleep(1500)
        if (!toggled)
            break

        ; ========================================================
        ; 2. MOVE RIGHT + ENTER
        ; ========================================================
        Send("{Right}")
        Sleep(300)
        if (!toggled)
            break

        Send("{Enter}")
        Sleep(1500)
        if (!toggled)
            break

        ; ========================================================
        ; 3. MOVE DOWN + ENTER
        ; ========================================================
        Send("{Down}")
        Sleep(300)
        if (!toggled)
            break

        Send("{Enter}")
        Sleep(2500)
        if (!toggled)
            break

        ; ========================================================
        ; 4. OPEN MANUFACTURER FILTER
        ; ========================================================
        Send("{Backspace}")
        Sleep(1500)
        if (!toggled)
            break

        ; ========================================================
        ; 5. MOVE UP 11 TIMES
        ; ========================================================
        Loop 11
        {
            Send("{Up}")
            Sleep(200)
            if (!toggled)
                break
        }
        if (!toggled)
            break

        ; ========================================================
        ; 6. MOVE RIGHT 2 TIMES
        ; ========================================================
        Loop 2
        {
            Send("{Right}")
            Sleep(300)
            if (!toggled)
                break
        }
        if (!toggled)
            break

        ; ========================================================
        ; 7. ENTER - SORTING
        ; ========================================================
        Send("{Enter}")
        Sleep(2000)
        if (!toggled)
            break

        ; ========================================================
        ; 8. POSITION AT TARGET VEHICLE SLOT
        ; ========================================================
        Send("{Down}")
        Sleep(300)
        if (!toggled)
            break

        Send("{Left}")
        Sleep(300)
        if (!toggled)
            break

        Send("{Left}")
        Sleep(300)
        if (!toggled)
            break

        Send("{Enter}")
        Sleep(2000)
        if (!toggled)
            break

        ; ========================================================
        ; 9. 47x CAR PURCHASE LOOP
        ; ========================================================
        ToolTip("Showroom Aligned: Executing 47x Car Purchase...")
        Sleep(1000)

        Loop 47
        {
            if (!toggled)
                break

            ; Open purchase/color menu
            Send("{Space}")
            Sleep(1000)
            if (!toggled)
                break

            ; Skip default design
            Send("{Down}")
            Sleep(300)
            if (!toggled)
                break

            ; Buy / confirm
            Loop 3
            {
                if (!toggled)
                    break

                Send("{Enter}")
                Sleep(1500)
            }
            if (!toggled)
                break

            ; Pause before next vehicle
            Sleep(1000)
        }
        if (!toggled)
            break

        ; ========================================================
        ; 10. POST-BUY CLEANUP: ESCAPE 5 TIMES
        ; ========================================================
        ToolTip("Purchases Complete: Escaping back to Main Menu...")

        Loop 5
        {
            if (!toggled)
                break

            Send("{Esc Down}")
            Sleep(50)
            Send("{Esc Up}")
            Sleep(1500)
        }
    }

    ; ============================================================
    ; MACRO FINISHED CLEANLY
    ; ============================================================
    toggled := false
    ToolTip("Showroom Purchase Macro Finished")
    Sleep(1500)
    ToolTip()
}
