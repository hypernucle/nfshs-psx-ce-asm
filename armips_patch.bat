echo off

echo "code"
cd ".\asm\"
"..\..\tools\windows\armips\armips.exe" ".\MAIN.asm" -temp ".\log\MAIN.log" -sym ".\sym\MAIN.sym" -erroronwarning > ".\log\patch.log"
cd "..\..\"
