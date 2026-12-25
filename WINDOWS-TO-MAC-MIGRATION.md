# Migrating Thai Place POS from Windows PC to macOS

This guide walks you through backing up all data from your existing **Windows PC** version of **Thai Place POS** and importing it cleanly into the **macOS** version.

---

## What Gets Transferred

The Windows export script automatically locates and merges your newest backup (`latest.json`) and settings (`ThaiPlaceSettings.json`), capturing:

- **All Staff Members & PINs** *(plain-text Windows PINs are automatically upgraded to salted SHA-256 hashes on macOS import)*
- **Custom Menu Edits & Price Changes** (added items, renamed items, edited prices, specials)
- **Protein & Extra / Add-On Price Changes & Removals**
- **Manager PIN** *(automatically hashed on import)*
- **Receipt Copy Count** & **Next Check Number**
- **Gift Cards & Remaining Balances**
- **Regular Customers' Saved Orders**
- **Today's Orders & Shift History** *(optional checkbox during import — leave unchecked unless migrating mid-day)*

> **Not transferred (configured per machine):** Printer name (`~/Documents/ThaiPlacePrintSettings.json`) and Square Terminal pairing (`~/Documents/ThaiPlaceSquareSettings.json`). Set those on the Mac after importing.

---

## Step 1: Download & Run the Export Script on the Windows PC (No Login Required)

1. **Make sure the latest data is saved on Windows:**  
   If you made recent staff or price changes in Thai Place POS on Windows, open the app for at least **15 seconds** so it refreshes `latest.json` automatically (you can leave it open or close it afterwards).
2. **Download the Windows export script as a guest (no GitHub account needed):**
   - Open this link in Chrome or Edge on the Windows PC:  
     **[Export-ThaiPlace-Windows-Backup.bat](https://github.com/dunglhoang/Thai-Place-POS-Releases/blob/main/Export-ThaiPlace-Windows-Backup.bat)**
   - Click the **Download raw file** icon (top right of the file box), **or** right-click **[Direct Raw Download](https://raw.githubusercontent.com/dunglhoang/Thai-Place-POS-Releases/main/Export-ThaiPlace-Windows-Backup.bat)** → **Save link as…** → save as **`Export-ThaiPlace-Windows-Backup.bat`** (make sure Windows does not add `.txt` to the end).
3. **Double-click `Export-ThaiPlace-Windows-Backup.bat`** to run it.
   - If **Windows Defender SmartScreen** says *"Windows protected your PC"*, click **More info** → **Run anyway**.
4. The script automatically checks:
   - `D:\Backups\ThaiPlace\`
   - `C:\Users\<You>\Documents\ThaiPlaceBackups\`
   - `C:\Users\<You>\OneDrive\Documents\ThaiPlaceBackups\`
   - `Documents\ThaiPlaceSettings.json` (and OneDrive `Documents`)
5. When finished, it saves **two files** right on your **Windows Desktop**:
   - **`ThaiPlace-Windows-Migration-YYYY-MM-DD.json`** — the file you will import into Thai Place POS on your Mac (contains staff, PINs, menu edits, prices, gift cards, regulars, and recent orders).
   - **`ThaiPlace-Windows-OldBackups-YYYY-MM-DD.zip`** — a complete archive of all historical `backup-*.json` files and settings from Windows for long-term record-keeping.
   It also displays a summary showing the exact count of staff, menu items, gift cards, regulars, orders, and archived backup files packed.

---

## Step 2: Copy the Files to Your Mac

Move **`ThaiPlace-Windows-Migration-YYYY-MM-DD.json`** (and optionally **`ThaiPlace-Windows-OldBackups-YYYY-MM-DD.zip`**) from the Windows Desktop to your Mac using any of these methods:
- **USB flash drive** *(fastest and completely offline)*
- **Email / Google Drive / iCloud Drive**

> **Standard vs. Admin macOS User Tip:** If you run Thai Place POS under a **Standard macOS user** account on the Mac, copy the `.json` file into that Standard user's **Downloads** or **Desktop** folder (or temporarily into `/Users/Shared/` and delete it after importing). Save the `.zip` archive in a separate folder such as **`~/Documents/ThaiPlaceBackups-WindowsArchive/`** so the Mac's automatic backup cleanup never touches your historical Windows records.

---

## Step 3: Import into Thai Place POS on macOS

1. Log into the macOS user account that will run the register daily (recommended: your **Standard** user).
2. Open **Thai Place POS**.
3. Click **Manager** (top right) and enter the default Manager PIN **`9943`** *(or your current Mac Manager PIN)*.
4. Open the **Settings** tab.
5. In the **Transfer Staff & Settings** card, click **Import Backup**.
6. Select **`ThaiPlace-Windows-Migration-YYYY-MM-DD.json`**.
7. **Review the Import Preview:**
   - Verify the staff count, custom menu edits, pricing, gift cards, and regulars listed.
   - Leave **"Also import orders & shift history"** **unchecked** if you only want staff, menu, prices, and settings (check it only if migrating mid-day with active checks).
8. Click **Confirm & Reload**.
   - Thai Place POS imports all settings, automatically hashes all plain-text staff and manager PINs, saves `~/Documents/ThaiPlaceSettings.json`, and reloads.

---

## Step 4: Verify on the Mac & Clean Up

1. **Test Staff Sign-In:** Sign in using one of your migrated staff PINs to confirm staff login works.
2. **Test Manager Access:** Click **Manager** and sign in with your migrated **Manager PIN** (if you changed it from `9943` on Windows, your Windows Manager PIN is now active on the Mac).
3. **Check Menu & Prices:** Open **Manager → Menu** and **Manager → Pricing** to confirm your custom items, prices, proteins, and extras match Windows.
4. **Check Gift Cards & Regulars:** Spot-check **Manager → Gift Cards** (if used).
5. **Delete temporary copies** of `ThaiPlace-Windows-Migration-YYYY-MM-DD.json` from USB drives, email, or `/Users/Shared/` once verified (because the file contains your pre-migration PINs).

---

## Troubleshooting

- **Script says *"Could not find any Thai Place POS backup or settings files"*:**  
  Open the old Thai Place POS app on the Windows PC, wait **15 seconds** so it writes `latest.json`, then run `Export-ThaiPlace-Windows-Backup.bat` again.
- **Browser saved the file as `Export-ThaiPlace-Windows-Backup.bat.txt`:**  
  In Windows File Explorer, turn on **View → Show → File name extensions**, rename the file to remove `.txt`, and double-click it again.
- **Mac says *"That file is not valid JSON"*:**  
  Make sure you selected the `.json` file generated on the Windows Desktop (not the `.bat` script itself).
