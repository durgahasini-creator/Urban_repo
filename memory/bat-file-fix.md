---
name: bat-file-fix
description: Created batch file for public link generation
metadata:
  type: project
---

## Created: `run_public_link.bat`

A batch file to automate the public link generation process:

### What it does:
1. ✅ Starts the FastAPI backend server (`launch_desk.py`)
2. ⏳ Waits 3 seconds for server to initialize
3. 🌐 Runs `cloudflared tunnel --url http://127.0.0.1:8000`
4. 📋 Extracts and displays the public URL
5. 📄 Shows instructions for sharing with reviewers

### How to use:
1. Ensure `cloudflared.exe` is in your PROJECT folder
2. Double-click `run_public_link.bat` OR run in PowerShell: `.\\run_public_link.bat`
3. The script will:
   - Start your FastAPI server
   - Generate a cloudflared public tunnel
   - Display your public URL (e.g., `https://abc123.trycloudflare.com`)
   - Provide share instructions

### Share this URL with reviewers:
- Direct access to your FastAPI project
- Works with: `/docs`, `/api/predict`, `/api/scenarios`, `/api/priority`
- Temporary (changes on restart, but fine for evaluation)

### Notes:
- Keeps both PowerShell windows open (server + tunnel)
- Press any key to close after viewing the URL
- To restart: just run the bat file again