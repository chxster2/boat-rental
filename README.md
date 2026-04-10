# Arvin Chester's Boat Rental (Java + HTML)

Spring Boot 3 web app with Thymeleaf HTML templates, H2 file database, and Spring Security.

## Requirements

- **JDK 17+**
- **Apache Maven** (or use your IDE’s Maven integration)

## Run

**Important:** Use the **`arvin-boat-rental`** folder (not the old Django `boat_rental_site` folder).

### Option A — No Maven installed (Windows)

Double-click **`run.bat`** or in PowerShell:

```powershell
cd "C:\Users\chester\Downloads\New folder\arvin-boat-rental"
powershell -ExecutionPolicy Bypass -File .\run.ps1
```

The first run downloads Maven into `.tools\` automatically.

### Option B — Maven already on PATH

```powershell
cd "C:\Users\chester\Downloads\New folder\arvin-boat-rental"
mvn spring-boot:run
```

Open **http://localhost:8080**

## Default accounts (seeded on first run)

| Role   | Username   | Password  |
|--------|------------|-----------|
| Admin  | `admin`    | `admin123` |
| Owner  | `boatowner`| `owner123` |

Customers: use **Create account** on the site.

## Features

- Boats, beaches (click image for preview), fishing-capable fleet, terms & policies
- Register / login / logout, bookings (cash & GCash modal with number + QR placeholder)
- Overlap prevention, promo codes (`SUMMER10`), receipts, scheduled reminder logs
- Reviews, in-app chat (customers ↔ owner `boatowner`; owner uses **Admin → Message inbox**)
- **Admin dashboard** (only `ADMIN` / `OWNER`): fleet, promos, analytics, booking status, inbox replies

## Replace GCash QR

Put your real QR image in `src/main/resources/static/images/` and set `app.gcash.qr-url` in `application.properties`.

## Email / SMS

`NotificationService` logs confirmations and reminders. Plug in SendGrid, SMTP, or Twilio in that class for production.

## Removed

The old **Django** `boat_rental_site` folder was deleted from this workspace in favor of this Java project.
