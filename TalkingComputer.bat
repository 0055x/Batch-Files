@echo  off
title Talking Computer
color 0B

:menu
cls
echo ============================
echo      TALKING COMPUTER
echo ============================
echo.
set /p text=What should I say? 

powershell -Command "Add-Type -AssemblyName System.Speech; $speak = New-Object System.Speech.Synthesis.SpeechSynthesizer; $speak.Speak('%text%')"

goto menu