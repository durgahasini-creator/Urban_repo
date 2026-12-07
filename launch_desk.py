"""Start the Urban Risk Desk dashboard and API from this project folder.

Run from the PROJECT directory with: python launch_desk.py
Then open http://127.0.0.1:8000
"""
from pathlib import Path
import sys

PROJECT_DIR = Path(__file__).resolve().parent
sys.path.insert(0, str(PROJECT_DIR))

try:
    import uvicorn
except ImportError as exc:
    raise SystemExit("Missing dependency: uvicorn. Install requirements with: pip install -r requirements.txt") from exc

if __name__ == "__main__":
    print("=" * 58)
    print("URBAN RISK DESK")
    print(f"Project: {PROJECT_DIR}")
    print("Dashboard: http://127.0.0.1:8000")
    print("API health: http://127.0.0.1:8000/health")
    print("Press CTRL+C to stop the server")
    print("=" * 58)
    uvicorn.run("backend.app_prepared:app", host="127.0.0.1", port=8000, reload=False)
