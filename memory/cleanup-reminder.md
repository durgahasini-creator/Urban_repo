---
name: cleanup-reminder
description: Files to keep or remove for project
metadata:
  type: reference
---

## Keep (used for project):

### Backend:
- `backend/app_prepared.py` - FastAPI main file
- `backend/requirements_backend.txt` - Dependencies (includes pymysql)
- `backend/check_db.py` - Database check script

### Frontend (Urban Risk Desk UI):
- `frontend/urban-risk-desk.html` - Main overview page
- `frontend/details-backup.html` - Detailed analytics with priority table
- `frontend/index.html` - Index page
- `frontend/ze-beyond.css` - Stylesheet
- `frontend/ze-beyond-demo.html` - Demo page
- `frontend/details-backup.html` - Backup details page
- `frontend/urban-risk-desk-backup.html` - Backup overview

### Data & Assets:
- `data/nyc311_clean.csv` - Cleaned dataset
- `data/priority_by_zip_type.csv` - Priority ranking data
- `data/map_coords.json` - Coordinates
- `data/nyc_borough_boundaries.geojson` - Borough boundaries
- `data/priority_by_zip_type.csv` - Priority data
- `model.txt` - Model info
- `scenarios.db` - SQLite database
- `cluster_model_311_rebuilt.joblib` - Model file

### Infrastructure:
- `launch_desk.py` - Start FastAPI server
- `cloudflared.exe` - Public tunnel generator
- `.venv/` - Python virtual environment

## Remove (test/utility files I created):

### Delete these:
- `check_rank.py` - Test script (already deleted)
- `test_map.py` - Test script (already deleted)
- `memory/` directory contents - Memory files

### Keep structure as-is:
Project files are fine as they are - the core files are all there.