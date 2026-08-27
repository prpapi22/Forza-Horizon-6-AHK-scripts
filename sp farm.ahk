#Requires AutoHotkey v2.0
#MaxThreadsPerHotkey 2
#Warn All, Off

; Force the script to run as Administrator automatically
if !A_IsAdmin {
    Run('*RunAs "' A_ScriptFullPath '"')
    ExitApp()
}

global toggled := false

F6:: {
    global toggled
    toggled := !toggled

    if (toggled) {
        ; ===================================================================
        ; 4. AUTOMATED AFK FARMING ACTIVATION LAYER
        ; ===================================================================
        ToolTip("AFK Macro Active - Farming Started")
        
        SendEvent("{Enter}")              ; Select search map query results card row entry 
        Sleep(2000) 
        
        SetTimer(ShutdownMacro, -3600000) ; Fire the 60-Minute session duration limit
        Send("{W Down}")                  ; Engage full down throttle line hold
        SetTimer(TapSteering, 270000)     ; Engage alignment steering adjustments
        SetTimer(HitEnter, 645000)        ; Engage progression overlay bypass clicks
        
    } else {
        StopMacro()
    }
}

StopMacro() {
    global toggled := false
    
    ; Turn off all running timers
    SetTimer(ShutdownMacro, 0)
    SetTimer(TapSteering, 0)
    SetTimer(HitEnter, 0)
    
    ; Release keys to prevent stuck inputs
    Send("{W Up}")
    
    ToolTip("AFK Macro Manually Stopped")
    SetTimer(() => ToolTip(), -1000) ; Clear tooltip after 1 second
}

TapSteering() {
    if (!toggled)
        return
    Send("{A Down}")
    Sleep(200)
    Send("{A Up}")
}

HitEnter() {
    if (!toggled)
        return
    Send("{Enter}")
}

ShutdownMacro() {
    StopMacro()
    ToolTip("AFK Macro - 60 Min Limit Reached")
    SetTimer(() => ToolTip(), -3000)
}
