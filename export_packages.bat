@echo off
echo Building and exporting all packages to .\packages folder...
pip wheel -r requirements.txt -w packages
echo.
echo Done! Copy the entire "detect" folder to the new laptop.
pause
