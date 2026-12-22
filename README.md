# Thai Place POS — macOS Downloads

Offline-first Point of Sale (POS) desktop application for **Thai Place Restaurant** (Apple Silicon Macs — M-series).

**Developer:** Yossef Mansour

## Download Latest Installer

* **[Download Thai Place POS v1.0.0 (.dmg)](https://github.com/dunglhoang/Thai-Place-POS-Releases/releases/latest/download/Thai.Place.POS-1.0.0-arm64.dmg)**
* Or browse all releases: [Releases Page](https://github.com/dunglhoang/Thai-Place-POS-Releases/releases)

---

## macOS Installation Instructions (Apple Silicon)

1. **Download the `.dmg` file** (`Thai.Place.POS-1.0.0-arm64.dmg`) from the link above.
2. **Double-click the `.dmg`** to open the installer window.
3. **Drag `Thai Place POS`** (the app icon inside the window) into the **Applications** folder.
4. **Clear the macOS download quarantine flag (one-time step):**
   Because this app is distributed directly without Apple notarization, macOS will display *"Thai Place POS is damaged and can't be opened"* until you clear the browser quarantine flag.

   Open **Terminal** (`Cmd + Space` → type `Terminal` → press Enter) and run:
   ```bash
   xattr -cr "/Applications/Thai Place POS.app"
   ```
5. **Launch the app:** Open **Thai Place POS** from **Applications** (or Spotlight).
6. **Allow Documents folder access:** On first launch, click **Allow** if macOS asks for access to your **Documents** folder so automatic backups (`~/Documents/ThaiPlaceBackups`) and print/app settings can be saved.

---

## First-Time Setup Notes

* **Default Manager PIN:** `9943` (change anytime in **Manager → Settings → Change Manager PIN**).
* **Receipt Printer:** Prints silently to your macOS default printer (**System Settings → Printers & Scanners**). To customize paper width, font scale, or lock to a specific printer name, edit `~/Documents/ThaiPlacePrintSettings.json` (auto-created on first run).
* **Quit Full-Screen App:** Press `Cmd + Q` (or move the mouse to the top of the screen → **Thai Place POS → Quit**).
