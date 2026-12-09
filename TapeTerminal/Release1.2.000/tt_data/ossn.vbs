Option Explicit

Dim objArgs, strText, objVoice, colVoices, objVoiceToken, i, foundNaturalVoice

' 1. COLLECT TERMINAL STRING PARAMETERS
Set objArgs = WScript.Arguments
If objArgs.Count = 0 Then
    ' FIXED: Added explicit descriptive prompt body text, title banner, and default text parameters
    strText = InputBox("Enter the text script parameter you want the system to read out loud over the hardware audio channels:", "Offline Speech Synthesizer Node (OSSN)", "")
Else
    strText = ""
    For i = 0 To objArgs.Count - 1
        strText = strText & objArgs(i) & " "
    Next
End If

' Handle cancellation gracefully
If Trim(strText) = "" Then WScript.Quit

' 2. INITIALIZE NATIVE SPEECH LAYER
Set objVoice = CreateObject("SAPI.SpVoice")
Set colVoices = objVoice.GetVoices

' 3. SCAN LOCAL C:\ DRIVE FOR HIGH-QUALITY VOICES
foundNaturalVoice = False
For Each objVoiceToken In colVoices
    Dim voiceName
    voiceName = UCase(objVoiceToken.GetDescription)
    
    If InStr(voiceName, "NATURAL") > 0 Or InStr(voiceName, "ZIRA") > 0 Or InStr(voiceName, "DAVID") > 0 Then
        Set objVoice.Voice = objVoiceToken
        foundNaturalVoice = True
        Exit For 
    End If
Next

' 4. DELIVER AUDIBLE OUTPUT STREAM
objVoice.Rate = 1 
objVoice.Speak strText
