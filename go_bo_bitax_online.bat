@echo off
title Go bo Bi Tax Tu Dong Cap Nhat Online
echo Dang go tac vu tu dong cap nhat Bi Tax...
schtasks /Delete /F /TN "BiTaxAutoUpdate" >nul 2>&1
schtasks /Delete /F /TN "BiTaxAutoUpdateLogon" >nul 2>&1
del /F /Q "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\BiTaxAutoUpdate.vbs" >nul 2>&1
if exist "%LOCALAPPDATA%\BiTax" rmdir /S /Q "%LOCALAPPDATA%\BiTax"
echo Da go bo xong trinh cap nhat tu dong Bi Tax.
echo Hay vao chrome://extensions hoac edge://extensions de xoa tien ich Bi Tax neu muon.
pause
