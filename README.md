# Thai Place POS — macOS Downloads & Setup Guide

Offline-first Point of Sale (POS) desktop application for **Thai Place Restaurant** (Apple Silicon Macs — M-series).

**Developer:** Yossef Mansour

## Quick Downloads (No Login Required)

* **[Download Latest macOS Installer (.dmg)](https://github.com/dunglhoang/Thai-Place-POS-Releases/releases/latest)**
* [Browse All Releases](https://github.com/dunglhoang/Thai-Place-POS-Releases/releases)
* **[Windows Export Script (`Export-ThaiPlace-Windows-Backup.bat`)](https://github.com/dunglhoang/Thai-Place-POS-Releases/blob/main/Export-ThaiPlace-Windows-Backup.bat)** — one-click export of all staff, menu edits, prices, and settings from your Windows PC
* **[Windows-to-Mac Migration Guide (`WINDOWS-TO-MAC-MIGRATION.md`)](https://github.com/dunglhoang/Thai-Place-POS-Releases/blob/main/WINDOWS-TO-MAC-MIGRATION.md)** — full step-by-step instructions

---

## 1. First-Time Install (New Mac — Apple Silicon)

> **Recommended Mac account setup:** Use your **Administrator** account to install/upgrade the app, and create a **Standard (non-admin)** macOS user account for daily register use. Each macOS user stores its own POS data (`~/Documents/` and `~/Library/Application Support/Thai Place POS/`).

1. **As Administrator:** Download the latest `.dmg` file (e.g., `Thai.Place.POS-1.0.2-arm64.dmg`) from the **[Latest Release](https://github.com/dunglhoang/Thai-Place-POS-Releases/releases/latest)**.
2. **Double-click the `.dmg`** to open the installer window.
3. **Drag `Thai Place POS`** (the app icon inside the window) into your **Applications** folder.
4. **Clear the one-time macOS download quarantine flag:**
   Because the app is distributed directly without Apple notarization, macOS displays *"Thai Place POS is damaged and can't be opened"* until you clear the browser quarantine flag.

   Open **Terminal** (`Cmd + Space` → type `Terminal` → Enter) and run:
   ```bash
   xattr -cr "/Applications/Thai Place POS.app"
   ```
5. **Switch to the Standard user** (the account that runs the register daily) and open **Thai Place POS** from **Applications**.
6. **Click Allow** when macOS prompts for access to your **Documents** folder *(required for automatic backups, settings recovery, and printer/Square configs)*.
7. **Finish initial setup under the Standard user:**
   * **Default Manager PIN:** `9943` (change in **Manager → Settings → Change Manager PIN**).
   * **Import existing staff & settings** (if moving from a Windows PC — see Section 3 below), or add staff in **Manager → Staff**.
   * **Set Default Printer:** Open **System Settings → Printers & Scanners** under the Standard user and choose your receipt printer (avoid *"Last Printer Used"*).
   * *(Optional)* **Auto-launch on login:** Under the Standard user, go to **System Settings → General → Login Items & Extensions → Open at Login → `+`** → select **Thai Place POS**.

---

## 2. Upgrading an Existing Version (e.g., `1.0.0` / `1.0.1` → `1.0.2`)

**All existing data carries over automatically** — staff, PINs, custom menu edits, prices, gift cards, regulars, orders, and printer/Square settings are **not** deleted when replacing the app.

1. **Quit `Thai Place POS`** (`Cmd + Q`) on the Standard user account.
2. **Switch to Administrator**, download and open the new `.dmg` from the **[Latest Release](https://github.com/dunglhoang/Thai-Place-POS-Releases/releases/latest)**.
3. **Drag `Thai Place POS` into Applications** and click **Replace**.
4. **Re-run the quarantine command in Terminal** *(required after every newly downloaded `.dmg`)*:
   ```bash
   xattr -cr "/Applications/Thai Place POS.app"
   ```
5. **Switch back to the Standard user** and launch **Thai Place POS**.
   * Click **Allow** if macOS re-prompts for **Documents** folder access after the app binary is replaced.
   * *(If upgrading from `v1.0.0`, existing plain-text staff and manager PINs are automatically upgraded to salted SHA-256 hashes on first startup.)*

> **Quitting Full-Screen Mode:** Press **`Cmd + Q`** (or move the mouse to the top edge of the screen → **Thai Place POS → Quit**).

---

## 3. Migrating Staff, Menu, Prices & Settings from Windows PC to Mac

See the full step-by-step **[Windows-to-Mac Migration Guide](https://github.com/dunglhoang/Thai-Place-POS-Releases/blob/main/WINDOWS-TO-MAC-MIGRATION.md)**.

### Quick Steps (from an Existing Windows PC)
1. On the Windows PC, open **[Export-ThaiPlace-Windows-Backup.bat](https://github.com/dunglhoang/Thai-Place-POS-Releases/blob/main/Export-ThaiPlace-Windows-Backup.bat)** and click **Download raw file** *(no GitHub login needed)*.
2. **Double-click `Export-ThaiPlace-Windows-Backup.bat`** on Windows (click **More info → Run anyway** if SmartScreen prompts). It automatically finds and merges your newest `latest.json` and `ThaiPlaceSettings.json` into one file on your Windows Desktop: **`ThaiPlace-Windows-Migration-YYYY-MM-DD.json`**.
3. Copy **`ThaiPlace-Windows-Migration-YYYY-MM-DD.json`** to your Mac (USB drive, email, or iCloud).
4. Under the **Standard user** on the Mac, open **Thai Place POS → Manager → Settings → Transfer Staff & Settings → Import Backup**, select that `.json` file, review the preview, and click **Confirm & Reload**. *(Plain-text Windows PINs are automatically upgraded to salted SHA-256 hashes on import.)*

### Between Any Two Machines (`v1.0.1+`)
1. On the source machine: **Manager → Settings → Transfer Staff & Settings → Export Backup** (saves `thaiplace-backup-YYYY-MM-DD.json`).
2. Copy that `.json` file to the new machine → **Manager → Settings → Transfer Staff & Settings → Import Backup** → **Confirm & Reload**.

---

## 4. Dine-In Square Terminal, Split Checks, 5+ Guests Tip & Printing

* **Dine-In Square Terminal (`v1.0.2+`):**
  1. Sign into **https://developer.squareup.com** with your Square account, create an app, and copy your Sandbox or Production **Access Token**.
  2. In **Manager → Settings → Card Terminal (Square)**, make sure it is **Enabled**, choose **Sandbox** or **Production**, paste your token, click **Save & Test**, pick your **Location**, name and **Pair** up to **2 Square Terminals**.
  3. On each physical Square Terminal: **Sign Out → Sign In → Use a Device Code** and enter the 6-character code shown on your Mac.
  4. **Dine-In only:** Takeout stays on standard **Mark Paid** (no Square checkout). You can toggle **Card Terminal** to **Disabled** anytime in Settings without losing your saved token or paired terminals.
  5. **Back-to-Back Split Queue:** On split tables (2+ open checks), tap **Send All to \<Terminal\>** once so each guest's check automatically pushes to the same handheld terminal after the previous guest finishes tapping.
* **5+ Guests Tip Cycle (`18% / 20% / Exclude`) & Split Evenly (`v1.0.2+`):**
  * Dine-In tables with **5+ guests** default to **18% Tip** and include a 1-tap **`Tip: 18% ↻` → `Tip: 20% ↻` → `Exclude Tip ↻`** button on both the Table popup and Payment screen.
  * **Split Evenly (`2` to Max Guests):** Prints every table dish, `Table Subtotal`, and `Your Share (1/N)` on each guest's check, carrying over the table's tip setting (or printing the **15% / 18% / 20% Tip Guide** when `< 5` guests or excluded).
* **Optional Start / End Shift Register Count:** Enable or disable the opening/closing register cash count prompts in **Manager → Settings** (daily sales always reset automatically at 9:00 AM regardless of this setting).
* **Receipt Copies & Printer Settings:**
  * Default is **2 copies** on place order (configurable 0–5 in **Manager → Settings → Receipts on Place Order**; reprints always print 1 copy).
  * To tweak width, margins, font size, or lock a specific printer without rebuilding, edit `~/Documents/ThaiPlacePrintSettings.json` (find exact macOS printer names with `lpstat -p` in Terminal) and verify with **Test Print** in **Manager → Sales**.
* **Backups & Optional iCloud Sync:**
  * Backups save automatically to `~/Documents/ThaiPlaceBackups/` (`latest.json`, 7 days of hourly backups, 365 days of daily backups) and `~/Documents/ThaiPlaceSettings.json`.
  * If enabling **iCloud Drive → Desktop & Documents Folders** on the Standard user (recommended with a dedicated free store Apple Account, no credit card needed), make sure **Optimize Mac Storage** is turned **OFF** so full local files always stay on disk offline.
