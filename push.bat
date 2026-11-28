@echo off
chcp 65001 >nul
cd /d "%~dp0"
title Git Push - aroon-website

echo.
echo === ไฟล์ที่เปลี่ยน ===
git status --short
echo.

git diff --quiet && git diff --cached --quiet && (
  for /f %%i in ('git ls-files --others --exclude-standard') do goto :has_changes
  echo ไม่มีอะไรเปลี่ยน กำลังเช็กว่ามี commit ค้าง push ไหม...
  git push
  goto :done
)

:has_changes
set "MSG="
set /p "MSG=พิมพ์ข้อความ commit (Enter = ใช้วันเวลาอัตโนมัติ): "
if "%MSG%"=="" set "MSG=อัปเดตเว็บ %date% %time:~0,5%"

git add -A
git commit -m "%MSG%"
if errorlevel 1 goto :fail
git push
if errorlevel 1 goto :fail

:done
echo.
echo === เสร็จแล้ว Vercel จะ deploy ให้อัตโนมัติภายใน 1-2 นาที ===
pause
exit /b 0

:fail
echo.
echo !!! push ไม่สำเร็จ ดูข้อความ error ด้านบน
pause
exit /b 1
