#Requires AutoHotkey v2.0
#MaxThreadsPerHotkey 2

; ============================================================
; FORCE SCRIPT TO RUN AS ADMINISTRATOR
; ============================================================

if !A_IsAdmin {
    Run('*RunAs "' A_ScriptFullPath '"')
    ExitApp()
}

global toggled := false

; ============================================================
; F6 = START / STOP MACRO
; ============================================================

$F6::
{
    global toggled

    ; Toggle ON / OFF
    toggled := !toggled

    ; ========================================================
    ; TURN OFF
    ; ========================================================

    if (!toggled) {
        ToolTip("Skill Point Macro OFF")
        Sleep(1000)
        ToolTip()
        return
    }

    ; ========================================================
    ; START
    ; ========================================================

    ToolTip("Skill Point Macro ON")

    ; ========================================================
    ; INITIAL SETUP
    ;
    ; This setup vehicle does NOT count as Vehicle 1.
    ; ========================================================

    ; 1. Press Enter
    Send("{Enter}")
    Sleep(1000)

    if (!toggled)
        return

    ; 2. Press Down 7 times
    Loop 7
    {
        Send("{Down}")
        Sleep(100)

        if (!toggled)
            return
    }

    ; 3. Press Enter
    Send("{Enter}")
    Sleep(1000)

    if (!toggled)
        return

    ; 4. Press Backspace
    Send("{Backspace}")
    Sleep(1000)

    if (!toggled)
        return

    ; 5. Press Up 11 times
    Loop 11
    {
        Send("{Up}")
        Sleep(100)

        if (!toggled)
            return
    }

    ; 6. Press Right 2 times
    Loop 2
    {
        Send("{Right}")
        Sleep(400)

        if (!toggled)
            return
    }

    ; 7. Press Enter
    Send("{Enter}")
    Sleep(1000)

    if (!toggled)
        return

    ; 8. Initial positioning
    ; This vehicle is NOT Vehicle 1.

    ; 9. Press Right 5 times
    Loop 5
    {
        Send("{Right}")
        Sleep(400)

        if (!toggled)
            return
    }

    ; 10. Press Enter
    Send("{Enter}")
    Sleep(2500)

    if (!toggled)
        return

    ; Press Right
    Send("{Right}")
    Sleep(3000)

    if (!toggled)
        return

    ; Press Escape
    Send("{Esc}")
    Sleep(5000)

    if (!toggled)
        return

    ; ========================================================
    ; ACTUAL 47-VEHICLE LOOP STARTS HERE
    ;
    ; Vehicle 1 = Down 0 / Right 5
    ; Vehicle 2 = Down 1 / Right 5
    ; Vehicle 3 = Down 2 / Right 5
    ; Vehicle 4 = Down 0 / Right 6
    ;
    ; DO NOT CHANGE THE VEHICLE COUNTER LOGIC.
    ; ========================================================

    right_multiply := 5
    down_multiply := 0

    ToolTip("47-Vehicle Loop Active")

    Loop 47
    {
        if (!toggled)
            break

        ; ====================================================
        ; 1. Press Enter
        ; ====================================================

        Send("{Enter}")
        Sleep(1000)

        if (!toggled)
            break

        ; ====================================================
        ; 2. Press Down 7 times
        ; ====================================================

        Loop 7
        {
            Send("{Down}")
            Sleep(100)

            if (!toggled)
                break
        }

        if (!toggled)
            break

        ; ====================================================
        ; 3. Press Enter
        ; ====================================================

        Send("{Enter}")
        Sleep(1000)

        if (!toggled)
            break

        ; ====================================================
        ; 4. Press Backspace
        ; ====================================================

        Send("{Backspace}")
        Sleep(1000)

        if (!toggled)
            break

        ; ====================================================
        ; 5. Press Up 11 times
        ; ====================================================

        Loop 11
        {
            Send("{Up}")
            Sleep(100)

            if (!toggled)
                break
        }

        if (!toggled)
            break

        ; ====================================================
        ; 6. Press Right 2 times
        ; ====================================================

        Loop 2
        {
            Send("{Right}")
            Sleep(400)

            if (!toggled)
                break
        }

        if (!toggled)
            break

        ; ====================================================
        ; 7. Press Enter
        ; ====================================================

        Send("{Enter}")
        Sleep(1000)

        if (!toggled)
            break

        ; ====================================================
        ; 8. MOVE TO VEHICLE
        ;
        ; Vehicle 1 = Down 0
        ; Vehicle 2 = Down 1
        ; Vehicle 3 = Down 2
        ;
        ; DO NOT CHANGE.
        ; ====================================================

        if (down_multiply = 0)
        {
            ; Vehicle 1
            ; No Down press
        }
        else if (down_multiply = 1)
        {
            ; Vehicle 2
            Send("{Down}")
            Sleep(1000)

            if (!toggled)
                break
        }
        else if (down_multiply = 2)
        {
            ; Vehicle 3
            Send("{Down}")
            Sleep(1000)

            if (!toggled)
                break

            Send("{Down}")
            Sleep(1000)

            if (!toggled)
                break
        }

        if (!toggled)
            break

        ; ====================================================
        ; 9. PRESS RIGHT [X] TIMES
        ; ====================================================

        Loop right_multiply
        {
            Send("{Right}")
            Sleep(400)

            if (!toggled)
                break
        }

        if (!toggled)
            break

        ; ====================================================
        ; UPDATE VEHICLE COUNTERS
        ; ====================================================

        down_multiply += 1

        if (down_multiply > 2)
        {
            down_multiply := 0
            right_multiply += 1
        }

        ; ====================================================
        ; 10. Press Enter
        ; ====================================================

        Send("{Enter}")
        Sleep(2500)

        if (!toggled)
            break

        ; Press Right
        Send("{Right}")
        Sleep(3000)

        if (!toggled)
            break

        ; ====================================================
        ; 11. Press Esc
        ; ====================================================

        Send("{Esc}")
        Sleep(5000)

        if (!toggled)
            break

        ; ====================================================
        ; 12. Press Up
        ; ====================================================

        Send("{Up}")
        Sleep(1000)

        if (!toggled)
            break

        ; ====================================================
        ; 13. Press Enter
        ; ====================================================

        Send("{Enter}")
        Sleep(1000)

        if (!toggled)
            break

        ; ====================================================
        ; 14. Press Down 7 times
        ; ====================================================

        Loop 7
        {
            Send("{Down}")
            Sleep(100)

            if (!toggled)
                break
        }

        if (!toggled)
            break

        ; ====================================================
        ; 15. Press Enter
        ; ====================================================

        Send("{Enter}")
        Sleep(1500)

        if (!toggled)
            break

        ; ====================================================
        ; 16. Press Enter
        ; ====================================================

        Send("{Enter}")
        Sleep(1500)

        if (!toggled)
            break

        ; ====================================================
        ; 17. Press Right
        ; ====================================================

        Send("{Right}")
        Sleep(1000)

        if (!toggled)
            break

        ; ====================================================
        ; 18. Press Enter
        ; ====================================================

        Send("{Enter}")
        Sleep(1500)

        if (!toggled)
            break

        ; ====================================================
        ; 19. Press Right
        ; ====================================================

        Send("{Right}")
        Sleep(1000)

        if (!toggled)
            break

        ; ====================================================
        ; 20. Press Enter
        ; ====================================================

        Send("{Enter}")
        Sleep(1500)

        if (!toggled)
            break

        ; ====================================================
        ; 21. Press Up
        ; ====================================================

        Send("{Up}")
        Sleep(1000)

        if (!toggled)
            break

        ; ====================================================
        ; 22. Press Enter
        ; ====================================================

        Send("{Enter}")
        Sleep(1500)

        if (!toggled)
            break

        ; ====================================================
        ; 23. Press Up
        ; ====================================================

        Send("{Up}")
        Sleep(1000)

        if (!toggled)
            break

        ; ====================================================
        ; 24. Press Enter
        ; ====================================================

        Send("{Enter}")
        Sleep(1500)

        if (!toggled)
            break

        ; ====================================================
        ; 25. Press Up
        ; ====================================================

        Send("{Up}")
        Sleep(1000)

        if (!toggled)
            break

        ; ====================================================
        ; 26. Press Enter
        ; ====================================================

        Send("{Enter}")
        Sleep(1500)

        if (!toggled)
            break

        ; ====================================================
        ; 27. Press Esc
        ; ====================================================

        Send("{Esc}")
        Sleep(5000)

        if (!toggled)
            break

        ; ====================================================
        ; 28. Press Esc
        ; ====================================================

        Send("{Esc}")
        Sleep(5000)

        if (!toggled)
            break

        ; ====================================================
        ; 29. Press Down 1 time
        ; Return to starting position
        ; ====================================================

        Send("{Down}")
        Sleep(1000)

        if (!toggled)
            break
    }

    ; ========================================================
    ; MACRO FINISHED
    ; ========================================================

    toggled := false

    ToolTip("Skill Point Macro OFF")
    Sleep(1000)
    ToolTip()
}