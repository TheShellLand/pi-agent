@echo off
pushd "%~dp0"
pi -v & python3 ..\generate_models_config.py & copy /y ..\models.json "%USERPROFILE%\.pi\agent\models.json" & copy /y ..\settings.json "%USERPROFILE%\.pi\agent\settings.json" & for %%i in (bin\*) do @copy /y "%%i" "%USERPROFILE%\.pi\agent\bin\" & call pi install npm:pi-goal-x & call pi update & call pi update --extensions & call npm update & pi -v
popd
