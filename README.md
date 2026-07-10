# MedCore — Hospital Management System
### College Project | Java Swing | Flat Minimalist Dark UI

---

## Features

| Module | Capabilities |
|---|---|
| **Dashboard** | Live stats (patients, doctors, appointments, billing, low stock alerts) |
| **Patient Management** | Add / Edit / Delete / Search patients with full medical details |
| **Doctor & Staff** | Manage doctors with specializations, schedules, and availability |
| **Appointments** | Schedule, complete, or cancel appointments; link patients ↔ doctors |
| **Billing & Payments** | Create bills, mark as paid, view revenue summaries |
| **Pharmacy / Inventory** | Track medicines, stock levels, expiry dates; low-stock warnings |

---

## UI Design Highlights

- **Dark flat minimalist palette** — slate blue-black base (#111827) with electric blue accent (#3B82F6)
- **Live digital clock** in the header
- **Sidebar navigation** with active-state indicator bar
- **Alternating table rows** with no grid lines for a clean data view
- **Colored status badges** — green for paid/available, amber for pending/scheduled, red for danger/low stock
- **Rounded pill buttons** with smooth hover effects
- **Stat cards** on dashboard with colored accents per category
- **Custom dark scrollbars**

---

## Requirements

- **Java JDK 11 or higher** (JDK 21 recommended)
- No external libraries required — pure Java Swing

---

## Running the Project

### Windows
```
Double-click build.bat
```
OR in Command Prompt:
```cmd
javac -d out $(dir /s /b src\*.java)
java -cp out hospital.Main
```

### Linux / macOS
```bash
chmod +x build.sh
./build.sh
```

---

## Project Structure

```
HospitalMS/
├── src/
│   └── hospital/
│       ├── Main.java                    ← Entry point
│       ├── data/
│       │   └── DataStore.java           ← In-memory data store (seed data)
│       ├── models/
│       │   ├── Patient.java
│       │   ├── Doctor.java
│       │   ├── Appointment.java
│       │   ├── Bill.java
│       │   └── Medicine.java
│       └── ui/
│           ├── MainFrame.java           ← Main window + sidebar nav
│           ├── Theme.java               ← Color & font constants
│           ├── UIUtils.java             ← Shared UI components
│           └── panels/
│               ├── DashboardPanel.java
│               ├── PatientPanel.java
│               ├── DoctorPanel.java
│               ├── AppointmentPanel.java
│               ├── BillingPanel.java
│               └── PharmacyPanel.java
├── build.bat    ← Windows build script
├── build.sh     ← Linux/macOS build script
└── README.md
```

---

## Default Data (Pre-loaded for Demo)

- **5 patients** — Aarav Sharma, Priya Mehta, Rajan Patel, Sneha Rao, Vikram Nair
- **4 doctors** — Cardiology, Orthopedics, Pediatrics, Neurology
- **4 appointments** — Mix of Scheduled and Completed
- **4 bills** — Mix of Paid and Pending
- **8 medicines** — With some intentional low-stock items for demo alerts
