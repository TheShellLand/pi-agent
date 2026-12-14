@echo off
pushd "%~dp0"

:: check pi version
call pi -v

:: generate models.json (it is in project root, which is .. from install/)
set "ROOT=%~dp0.."
pushd "%ROOT%"
call python3 "generate_models_config.py"
popd

:: copy configuration files (they are also at project root)
if not exist "%USERPROFILE%\.pi\agent" call mkdir "%USERPROFILE%\.pi\agent"
call copy /y "%ROOT%\models.json" "%USERPROFILE%\.pi\agent\models.json"
call copy /y "%ROOT%\settings.json" "%USERPROFILE%\.pi\agent\settings.json"

:: copy binaries to agent folder (binaries are in the bin/ subdirectory of our current dir)
if not exist "%USERPROFILE%\.pi\agent\bin" call mkdir "%USERPROFILE%\.pi\agent\bin"
for %%i in (bin\*) do @call copy /y "%%i" "%USERPROFILE%\.pi\agent\bin\"

:: install pi extensions and immediately update them
call pi install npm:pi-goal-x

:: update pi and its components
call pi update
call pi update --extensions

:: update global npm packages
call npm update

:: final check of version
call pi -v
popd
