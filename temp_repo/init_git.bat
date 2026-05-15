@echo off
"C:\Program Files\Git\cmd\git.exe" init
"C:\Program Files\Git\cmd\git.exe" config user.name "Antigravity AI"
"C:\Program Files\Git\cmd\git.exe" config user.email "antigravity@google.com"
"C:\Program Files\Git\cmd\git.exe" remote add origin https://github.com/maurosantosf/dw_geral.git
"C:\Program Files\Git\cmd\git.exe" add .
"C:\Program Files\Git\cmd\git.exe" commit -m "chore: reorganize structure and initialize DW multi-client repository"
