@echo off
title Cai dat Bi Tax Enterprise Policy (Chrome & Edge - AD Domain)
net session >nul 2>&1
if %errorlevel% neq 0 (
  echo [YEU CAU QUYEN ADMIN] Hay click chuot phai vao file nay -> Run as administrator.
  pause
  exit /b 1
)
reg import "%~dp0cai_dat_bitax_enterprise_chrome_edge.reg"
if %errorlevel% equ 0 (
  echo Da nap Policy Bi Tax thanh cong! Hay khoi dong lai Chrome/Edge va kiem tra chrome://policy
) else (
  echo [LOI] Khong nap duoc file .reg.
)
pause
