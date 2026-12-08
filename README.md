# PROJECT SWACHH – Smart Waste Management System for Jabalpur

A full-stack, mobile-first smart-city web application connecting **Jabalpur citizens**, **municipal sanitation workers**, and **JMC administrators** on one digital platform.

## Architecture
- **Backend Server (`server/Program.cs` -> `SwachhServer.exe`):** Multi-threaded .NET HTTP & REST API server with SHA-256 salted password authentication, role-based access control (`citizen`, `worker`, `admin`), image upload storage (`data/uploads/`), server-side hotspot clustering, and atomic persistent database storage (`data/swachh_db.json`).
- **Frontend (`public/`):** Mobile-first responsive SPA in modern green/white/dark-green smart-city theme with interactive **Leaflet** GIS maps centered on Jabalpur (`23.1686° N, 79.9339° E`), **Chart.js** analytics, printable/CSV **Monthly Cleanliness Reports**, and an explicitly labeled **Demo AI Waste Classifier** (`js/ai-demo.js`) combining browser Canvas color inspection + keyword NLP.

## How to Run
Double-click `start.bat` or run:
```powershell
powershell -ExecutionPolicy Bypass -File .\start.ps1 8080
```
Then open `http://localhost:8080/` in your browser.

## Demo Accounts (1-Click Sign-In Available on Login Page)
| Role | Email | Password | Jabalpur Assignment |
| :--- | :--- | :--- | :--- |
| **Citizen** | `citizen@jabalpur.in` | `Citizen@123` | Aarav Dubey • Wright Town (Ward 14) |
| **Worker** | `worker1@jmc.gov.in` | `Worker@123` | Rajesh Patel • Zone 3 (`JMC-MP20-SW-104`) |
| **Admin** | `admin@jmc.gov.in` | `Admin@123` | Dr. Kavita Sharma • JMC HQ |
