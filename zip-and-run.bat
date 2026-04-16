@echo off
setLocal enableDelayedExpansion

:: Edit your mod name here
set "MOD_NAME="

:: Set the value to anything to enable
set "ZIP_ALL_FOLDER_CONTENTS="
set "USE_VMZ_EXTENSION="

:: These are defaults, if you have different paths, set them here
set "STEAM_FOLDER=C:\Program Files (x86)\Steam"
set "SEVENZIP=C:\Program Files\7-Zip\7z.exe"


:: ======================================

set "SCRIPT_DIR=%~dp0"
set "MODS_FOLDER=mods"
set "MOD_FILE=mod.txt"
set "GODOT_INTERNAL_FOLDER=.godot"
set "DEST_FOLDER=%STEAM_FOLDER%\steamapps\common\Road to Vostok\mods"
set "ZIP_NAME=%MOD_NAME%.zip"

if not defined MOD_NAME (
  echo ERROR: Mod name not defined.
  pause
  exit /b 1
)
if not defined STEAM_FOLDER (
  echo ERROR: Steam folder not set.
  pause
  exit /b 1
)
if not defined SEVENZIP (
  echo ERROR: 7-Zip folder not set.
  pause
  exit /b 1
)
if not exist "%SEVENZIP%" (
  echo ERROR: 7-Zip executable not found at "%SEVENZIP%".
  pause
  exit /b 1
)

echo Zipping "%MOD_NAME%"...
if defined ZIP_ALL_FOLDER_CONTENTS (
  "%SEVENZIP%" a "%TEMP%\%ZIP_NAME%" "%SCRIPT_DIR%*" -x!*.bat
) else (
  "%SEVENZIP%" a "%TEMP%\%ZIP_NAME%" "%SCRIPT_DIR%%MODS_FOLDER%" "%SCRIPT_DIR%%MOD_FILE%"
  if exist "%SCRIPT_DIR%%GODOT_INTERNAL_FOLDER%" (
    "%SEVENZIP%" a "%TEMP%\%ZIP_NAME%" "%SCRIPT_DIR%%GODOT_INTERNAL_FOLDER%"
  )
)

if %ERRORLEVEL% neq 0 (
  echo ERROR: Failed to create zip file.
  pause
  exit /b 1
)

echo Copying to "%DEST_FOLDER%"...
move /Y "%TEMP%\%ZIP_NAME%" "%DEST_FOLDER%\%ZIP_NAME%"

if %ERRORLEVEL% neq 0 (
  echo ERROR: Failed to copy zip file.
  pause
  exit /b 1
)

if defined USE_VMZ_EXTENSION (
  ren "%DEST_FOLDER%\%ZIP_NAME%" "%MOD_NAME%.vmz"

  if %ERRORLEVEL% neq 0 (
    echo ERROR: Failed to rename into %MOD_NAME%.vmz.
    pause
    exit /b 1
  )
)

echo Done.
endLocal

:: Launch RtV
start steam://rungameid/1963610