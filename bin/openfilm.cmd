@echo off
rem OpenFilm CLI wrapper: puts this skill's ffmpeg/ffprobe on the PATH, then runs the bundled openfilm.
set "PATH=%~dp0;%PATH%"
if defined OPENFILM_NODE (set "NODE=%OPENFILM_NODE%") else (set "NODE=node")
"%NODE%" "%~dp0..\.runtime\node_modules\openfilm\bin\openfilm.mjs" %*
