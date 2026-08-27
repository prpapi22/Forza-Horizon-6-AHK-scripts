#Requires AutoHotkey v2.0
#MaxThreadsPerHotkey 2
#Warn All, Off

; Force the script to run as Administrator automatically
if !A_IsAdmin {
    Run('*RunAs "' A_ScriptFullPath '"')
    ExitApp()
}

global toggled := false

$F6:: {
    global toggled
    toggled := !toggled
    
    if (toggled) {
        ToolTip("Vehicle Photography Macro Active")
        SetKeyDelay(25, 25)
        
        ; Tracking coordinates for the dynamic vehicle layout grid
        current_row := 0   ; Can be 0, 1, or 2 (Row 1, Row 2, Row 3)
        current_col := 54  ; Starts at Column 54, increments right dynamically
        
        ; ===================================================================
        ; FIXED MASTER LOOP CONTAINER (RUNS CONTINUOUSLY UNTIL F6 IS TOGGLED OFF)
        ; ===================================================================
        while (toggled) {
            
            ; ===============================================================
            ; STAGE 1: INITIAL SELECTION SETUP (RUNS FRESH ON EVERY REPEAT)
            ; ===============================================================
            SendEvent("{Enter}")
            Sleep(1500)
            if (!toggled) 
                break
            
            ; Move down 7 times to navigate the main screen layout
            Loop 7 {
                SendEvent("{Down}")
                Sleep(200)
            }
            if (!toggled) 
                break
            
            ; Press Enter and wait 1500ms right before the right arrows execute
            SendEvent("{Enter}")
            Sleep(1500)
            if (!toggled) 
                break

            ; ===============================================================
            ; STAGE 2: DYNAMIC GRID NAVIGATION
            ; ===============================================================
            ; 1. Navigate to the targeted column (Starts at 54, then 55, 56, etc.)
            Loop current_col {
                SendEvent("{Right}")
                Sleep(200)
            }
            if (!toggled) 
                break
            
            ; 2. Navigate to the targeted row inside that column (0, 1, or 2)
            Loop current_row {
                SendEvent("{Down}")
                Sleep(200)
            }
            if (!toggled) 
                break
            
            ; ===============================================================
            ; STAGE 3: TAKE PHOTO SEQUENCE & COOLDOWNS
            ; ===============================================================
            SendEvent("{Enter}")
            Sleep(3000)
            if (!toggled) 
                break

            Sleep(3500)
            if (!toggled) 
                break

            SendEvent("{Escape}")
            Sleep(3000)
            if (!toggled) 
                break
            
            SendEvent("x")
            Sleep(2000)
            if (!toggled) 
                break
            
            SendEvent("y")
            Sleep(3500)
            if (!toggled) 
                break
            
            SendEvent("{Enter}")
            Sleep(1500)
            if (!toggled) 
                break

            Sleep(3000)
            if (!toggled) 
                break
            
            SendEvent("{Escape}")
            Sleep(2500) 
            SendEvent("{Escape}")
            Sleep(2500)
            if (!toggled) 
                break

            Sleep(2000)
            if (!toggled) 
                break

            SendEvent("{Enter}")
            Sleep(2000)
            if (!toggled) 
                break

            ; Final Escape action that leaves you at the original starting grid
            SendEvent("{Escape}")
            Sleep(4500)
            if (!toggled) 
                break

            Sleep(4000)
            if (!toggled) 
                break
            
            ; ===============================================================
            ; STAGE 4: ADVANCE COUNTERS FOR NEXT RUN
            ; ===============================================================
            current_row += 1   ; Move down to the next row index (+1, then +2)
            
            if (current_row > 2) {
                current_row := 0       ; Reset row back to the top line of the column
                current_col += 1       ; Advance right to the next column (+1 column)
            }
        }
        
        toggled := false
        ToolTip("Photography Macro Finished")
        Sleep(1500)
        ToolTip()
        
    } else {
        toggled := false
        ToolTip("Photography Macro Stopped")
        Sleep(1000)
        ToolTip()
    }
}
