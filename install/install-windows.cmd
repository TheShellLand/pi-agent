@echo on

call npm install -g --ignore-scripts @earendil-works/pi-coding-agent

:: generate models.json
python3 .\generate_models_config.py

:: copy models.json
if not exist "%USERPROFILE%\.pi\agent" mkdir "%USERPROFILE%\.pi\agent"
copy /y models.json "%USERPROFILE%\.pi\agent\models.json"
copy /y settings.json "%USERPROFILE%\.pi\agent\settings.json"

:: copy bin
if not exist "%USERPROFILE%\.pi\agent\bin" mkdir "%USERPROFILE%\.pi\agent\bin"
for %%i in (install\bin\*) do @copy /y "%%i" "%USERPROFILE%\.pi\agent\bin\"

:: fix permissions

:: install pi extensions
call pi install npm:pi-goal-x

:: update pi
call pi update
call pi update --extensions

call npm update

