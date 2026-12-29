@echo off
cd /d %~dp0desktop
call mvn -q package dependency:copy-dependencies -DoutputDirectory=target/lib || exit /b 1
copy target\techstore-desktop-1.0.jar target\lib\
jpackage --type app-image --name TechStore --input target\lib --main-jar techstore-desktop-1.0.jar --main-class app.Launcher --dest ..\dist
