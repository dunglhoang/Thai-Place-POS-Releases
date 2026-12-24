# Thai Place POS — macOS Downloads & Setup Guide

Offline-first Point of Sale (POS) desktop application for **Thai Place Restaurant** (Apple Silicon Macs — M-series).

**Developer:** Yossef Mansour

## Download Latest Installer

* **[Download Latest Release (.dmg)](https://github.com/dunglhoang/Thai-Place-POS-Releases/releases/latest)**
* [Browse All Releases](https://github.com/dunglhoang/Thai-Place-POS-Releases/releases)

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
   * **Import existing staff & settings** (if moving from another PC/Mac — see Section 3 below), or add staff in **Manager → Staff**.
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

## 3. How to Import / Transfer Staff & Settings (Windows ↔ Mac)

Transfers all **staff members & PINs, custom menu edits, protein/extra prices, manager PIN, receipt copy count, gift cards, and regular customer orders**. Both plain-text Windows backups and hashed backups are supported.

### From an Existing Windows PC
1. On the Windows PC, copy **`D:\Backups\ThaiPlace\latest.json`** (or **`Documents\ThaiPlaceBackups\latest.json`**) onto a USB drive (or place it in `/Users/Shared/` as Admin).
2. Under the **Standard user** on the new Mac, open **Thai Place POS → Manager → Settings → Transfer Staff & Settings**.
3. Click **Import Backup** and select `latest.json`.
4. Review the detected items summary (leave *"Also import orders & shift history"* unchecked unless migrating mid-day) and click **Confirm & Reload**. *(Delete any temporary copy from `/Users/Shared/` or USB afterwards.)*

### Between Any Two Machines (`v1.0.1+`)
1. On the source machine: **Manager → Settings → Transfer Staff & Settings → Export Backup** (saves `thaiplace-backup-YYYY-MM-DD.json`).
2. Copy that `.json` file to the new machine → **Manager → Settings → Transfer Staff & Settings → Import Backup** → **Confirm & Reload**.

---

## 4. Dine-In Square Terminal, 5+ Guests Tip & Printing

* **Dine-In Square Terminal (`v1.0.2+`):**
  1. Sign into **https://developer.squareup.com** with your Square account, create an app, and copy your Sandbox or Production **Access Token**.
  2. In **Manager → Settings → Card Terminal (Square)**, choose **Sandbox** or **Production**, click the **Paste** button to paste your token, click **Save & Test**, pick your **Location**, and click **Pair Terminal**.
  3. On your Square Terminal: **Sign Out → Sign In → Use a Device Code** and enter the 6-character code shown on your Mac.
  4. **Dine-In only:** Takeout stays on standard **Mark Paid** (no Square checkout). Cash payments are handled on the Mac POS (no 3% non-cash fee).
* **5+ Guests Automatic 18% Tip & Receipt Tip Guide (`v1.0.2+`):**
  * Dine-In checks for **5+ guests** automatically include **`Tip (18% for 5+ guests) $`** (Tip Guide hidden; Square Terminal skips tip screen).
  * To exclude the 18% tip for a specific table/customer, check **`Exclude 18% Tip (show Tip Guide)`** right above **Print Check** — that check omits the 18% tip, prints the **15% / 18% / 20% Tip Guide**, and enables tipping on the Square Terminal.
  * Dine-In checks for **under 5 guests** (without gratuity) automatically print the **15% / 18% / 20% Tip Guide** at the bottom of the receipt.
* **Receipt Copies & Printer Settings:**
  * Default is **2 copies** on place order (configurable 0–5 in **Manager → Settings → Receipts on Place Order**; reprints always print 1 copy).
  * To tweak width, margins, font size, or lock a specific printer without rebuilding, edit `~/Documents/ThaiPlacePrintSettings.json` (find exact macOS printer names with `lpstat -p` in Terminal) and verify with **Test Print** in **Manager → Settings**.
* **Backups & Optional iCloud Sync:**
  * Backups save automatically to `~/Documents/ThaiPlaceBackups/` (`latest.json`, 7 days of hourly backups, 365 days of daily backups) and `~/Documents/ThaiPlaceSettings.json`.
  * If enabling **iCloud Drive → Desktop & Documents Folders** on the Standard user (recommended with a dedicated free store Apple Account, no credit card needed), make sure **Optimize Mac Storage** is turned **OFF** so full local files always stay on disk offline.
