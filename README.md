# Thai Place POS — macOS Downloads & How-To Guide

Offline-first Point of Sale (POS) desktop application for **Thai Place Restaurant** (Apple Silicon Macs — M-series).

**Developer:** Yossef Mansour

## Download Latest Installer

* **[Latest Release & `.dmg` Download](https://github.com/dunglhoang/Thai-Place-POS-Releases/releases/latest)**
* [Browse All Releases](https://github.com/dunglhoang/Thai-Place-POS-Releases/releases)

---

## 1. How to Install on macOS (Apple Silicon)

1. Open the **[Latest Release](https://github.com/dunglhoang/Thai-Place-POS-Releases/releases/latest)** and download the `.dmg` file (e.g., `Thai.Place.POS-1.0.1-arm64.dmg`).
2. **Double-click the `.dmg`** to open the installer window.
3. **Drag `Thai Place POS`** (the app icon inside the window) into your **Applications** folder.
4. **Clear the one-time macOS download quarantine flag:**
   Because this app is distributed directly without Apple notarization, macOS displays *"Thai Place POS is damaged and can't be opened"* until you clear the browser quarantine flag.

   Open **Terminal** (`Cmd + Space` → type `Terminal` → Enter) and run:
   ```bash
   xattr -cr "/Applications/Thai Place POS.app"
   ```
5. **Launch `Thai Place POS`** from **Applications** (or Spotlight).
6. **Allow Documents folder access:** Click **Allow** if macOS prompts for access to your **Documents** folder so automatic backups (`~/Documents/ThaiPlaceBackups`) and print/app settings can be saved.

> **Quitting Full-Screen Mode:** Press **`Cmd + Q`** (or move the mouse to the top edge of the screen → **Thai Place POS → Quit**).

---

## 2. First-Time Setup & Manager PIN

* **Default Manager PIN:** `9943`
* **Change Manager PIN:** Open **Manager** (top-right on login screen) → **Settings** → **Change Manager PIN** → enter current PIN, new 4-digit PIN, confirm, and click **Update PIN**.
* **Manage Staff:** Go to **Manager → Staff** to add/edit staff members and their 4-digit PINs.

---

## 3. How to Import / Transfer Staff & Settings (Windows ↔ Mac)

Transfer all **staff members & PINs, custom menu edits, protein/extra prices, manager PIN, receipt copy setting, gift cards, and regular customer orders** from another PC or Mac:

### From an Existing Windows PC
1. On the Windows PC, copy **`D:\Backups\ThaiPlace\latest.json`** (or **`Documents\ThaiPlaceBackups\latest.json`**) onto a USB drive or transfer it to the new Mac.
2. On the new Mac, open **Thai Place POS → Manager → Settings → Transfer Staff & Settings**.
3. Click **Import Backup** and select `latest.json`.
4. Review the detected items summary (leave *"Also import orders & shift history"* unchecked unless migrating mid-day) and click **Confirm & Reload**.

### Between Any Two Machines (v1.0.1+)
1. On the source machine, go to **Manager → Settings → Transfer Staff & Settings** and click **Export Backup** (saves `thaiplace-backup-YYYY-MM-DD.json` to Downloads).
2. Transfer that `.json` file to the new machine.
3. On the new machine, go to **Manager → Settings → Transfer Staff & Settings**, click **Import Backup**, choose the file, and click **Confirm & Reload**.

---

## 4. Receipt Printing & Backups

* **Default Printer:** Prints silently to your macOS default printer (**System Settings → Printers & Scanners** — pick your receipt printer rather than *"Last Printer Used"*).
* **Receipt Copies:** Default is **2 copies** on place order (configurable 0–5 in **Manager → Settings → Receipts on Place Order**). Reprints always print 1 copy.
* **Custom Printer Settings (no rebuild needed):** Edit `~/Documents/ThaiPlacePrintSettings.json` (auto-created on first launch) to adjust `contentWidthMm`, `leftMarginMm`, `fontScale`, `silent`, or lock `printerName` (find exact macOS printer names with `lpstat -p` in Terminal). Use **Test Print** in **Manager → Settings** to check alignment.
* **Automatic Backups:** Saved automatically to `~/Documents/ThaiPlaceBackups/` (`latest.json`, 7 days of hourly backups, 365 days of daily backups) and `~/Documents/ThaiPlaceSettings.json`.
