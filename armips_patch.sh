#!/bin/sh

echo "code"
cd "./asm/"
"../../tools/linux/armips/armips" "./MAIN.asm" -temp "./log/MAIN.log" -sym "./sym/MAIN.sym" -erroronwarning > "./log/patch.log"
cd "../../"
