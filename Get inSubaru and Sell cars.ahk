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
        ToolTip("Car Removal Macro Active")
        SetKeyDelay(25, 25)
        
        ; ===================================================================
        ; STAGE 1: INTRO SETUP & INITIAL CLICKS 
        ; ===================================================================
        Sleep(500)          ; Pressed: Up (Waited 500 ms)
        SendEvent("{Up}")    
        Sleep(281)           ; Pressed: Up (Waited 281 ms)
        SendEvent("{Up}")    
        Sleep(782)           ; Pressed: Enter (Waited 782 ms)
        
        SendEvent("{Enter}") 
        Sleep(2250)          ; Pressed: Backspace (Waited 2250 ms)
        SendEvent("{Backspace}") 
        Sleep(1109)          ; Pressed: Up (Waited 1109 ms)
        SendEvent("{Up}")    
        Sleep(391)           ; Pressed: Up (Waited 391 ms)
        SendEvent("{Up}")    
        Sleep(843)           ; Pressed: Enter (Waited 843 ms)
        SendEvent("{Up}")    
        Sleep(300)           ; Pressed: Up (Waited 300 ms)
        SendEvent("{Right}")    
        Sleep(300)           ; Pressed: Right (Waited 300 ms)
        SendEvent("{Enter}") 
        if (!toggled) {
            return
        }
        
        ; ===================================================================
        ; STAGE 1B: RECALIBRATED RIGHT & ENTER INPUT SEQUENCE
        ; ===================================================================
        Sleep(1000)          ; ADDED: 1000ms wait command right before the right arrows
        if (!toggled) {
            return
        }

        ; 5 Total Right Presses
        Loop 5 {
            SendEvent("{Right}")
            Sleep(410)       ; Cleaned average of your 391ms - 422ms logs
            if (!toggled) {
                break
            }
        }
        if (!toggled) {
            return
        }
            
        ; Triple Enter Chain
        SendEvent("{Enter}") ; 1st Enter
        Sleep(1047)          
        if (!toggled) {
            return
        }
        
        SendEvent("{Enter}") ; 2nd Enter
        Sleep(1859)          
        if (!toggled) {
            return
        }

        Sleep(3500)          ; ADDED: 3500ms wait command right before the last Enter
        if (!toggled) {
            return
        }

        SendEvent("{Enter}") ; 3rd Enter (Big loading screen trigger)
        Sleep(2250)          
        if (!toggled) {
            return
        }
        
        ; Transition out of Stage 1 into the original backspace filter menu
        SendEvent("{Backspace}") 
        Sleep(1800)          
        if (!toggled) {
            return
        }
        
        ; ===================================================================
        ; STAGE 2: NAVIGATING UP 11 TIMES INTO MAZDA FILTER
        ; ===================================================================
        Loop 11 {
            SendEvent("{Up}")
            Sleep(220)       
            if (!toggled) {
                break
            }
        }
        if (!toggled) {
            return
        }
        
        SendEvent("{Right}") ; Pressed: Right (Waited 1031 ms)
        Sleep(563)          
        SendEvent("{Right}") ; Pressed: Right (Waited 1031 ms)
        Sleep(563)           ; Pressed: Enter (Waited 563 ms)
        SendEvent("{Enter}") 
        Sleep(1450)          ; Transition into the garage grid
        if (!toggled) {
            return
        }
        
        ; ===================================================================
        ; STAGE 3: ONE-TIME NAVIGATION TO STARTING CAR (COLUMN 20, ROW 2)
        ; ===================================================================
        Loop 20 {
            SendEvent("{Right}")
            Sleep(360)       
            if (!toggled) {
                break
            }
        }
        if (!toggled) {
            return
        }
        
        ; --- FIXED SECTION: CHANGED FROM LOOP 2 TO A SINGLE DOWN PRESS ---
        SendEvent("{Down}")
        Sleep(340)       
        if (!toggled) {
            return
        }
        
        ; ===================================================================
        ; STAGE 4: THE 47-CAR LOOP 
        ; ===================================================================
        Loop 47 {
            if (!toggled) {
                break
            }
                
            ; Step 1: Hit Enter to select the car (Waited 1062 ms)
            SendEvent("{Enter}") 
            Sleep(1062)      
            if (!toggled) {
                break
            }
                
            ; Step 2: Move down 5 times total to highlight "Remove Car"
            SendEvent("{Down}") ; (Waited 2406 ms)
            Sleep(2406)
            if (!toggled) {
                break
            }
            
            SendEvent("{Down}") ; (Waited 172 ms)
            Sleep(172)
            if (!toggled) {
                break
            }
            
            SendEvent("{Down}") ; (Waited 200 ms)
            Sleep(200)
            if (!toggled) {
                break
            }

            SendEvent("{Down}") ; (Waited 200 ms)
            Sleep(200)
            if (!toggled) {
                break
            }

            SendEvent("{Down}") ; (Waited 200 ms)
            Sleep(200)
            if (!toggled) {
                break
            }
                
            ; Step 3: Press enter to initiate removal (Waited 1484 ms)
            SendEvent("{Enter}") 
            Sleep(1484)      
            if (!toggled) {
                break
            }
                
            ; Step 4: Move down 1 time to highlight confirmation (Waited 1407 ms)
            SendEvent("{Down}") 
            Sleep(1407)
            if (!toggled) {
                break
            }
                
            ; Step 5: Press enter to delete the vehicle (Waited 2000 ms)
            SendEvent("{Enter}") 
            Sleep(2000)      
            
            ; --- REPOSITION BUFFER ---
            Sleep(3500) 
        }
        
        toggled := false
        ToolTip("Car Removal Macro Finished (47 Cars Removed)")
        Sleep(1500)
        ToolTip()
        
    } else {
        toggled := false
        ToolTip("Car Removal Macro Stopped")
        Sleep(1000)
        ToolTip()
    }
}
