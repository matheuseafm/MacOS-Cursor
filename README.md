# MacOS Cursors for Windows

A set of macOS-style cursors for Windows, with an automatic installer script.

## Preview

| Cursor Type | File |
|---|---|
| Normal Select (Arrow) | `Normal Select.cur` |
| Help Select | `Help Select.cur` |
| Working In Background | `Working In Background.ani` |
| Busy (Loading) | `Busy.ani` |
| Precision Select (Crosshair) | `Precision Select.cur` |
| Text Select (I-Beam) | `Text Select.cur` |
| Handwriting | `Handwriting.cur` |
| Unavailable | `Unavailable.cur` |
| Vertical Resize | `Vertical Resize.cur` |
| Horizontal Resize | `Horizontal Resize.cur` |
| Diagonal Resize 1 | `Diagonal Resize 1.cur` |
| Diagonal Resize 2 | `Diagonal Resize 2.cur` |
| Move | `Move.cur` |
| Alternate Select | `Alternate Select.cur` |
| Link Select (Hand) | `Link Select.cur` |
| Location Select | `Location Select.cur` |
| Person Select | `Person Select.cur` |

## Requirements

- Windows 10 or Windows 11
- PowerShell 5.0 or later (included by default on Windows 10/11)

## Installation

1. Clone or download this repository.
2. Right-click `install.ps1` and select **Run with PowerShell**.
   - The script will automatically request administrator privileges if needed.
3. Wait for the script to finish. Your cursors will update immediately — no reboot required.

Alternatively, open PowerShell as Administrator and run:

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force
.\install.ps1
```

### What the installer does

- Copies all cursor files (`*.cur`, `*.ani`) from the `MacOS\` folder to `C:\Windows\Cursors\`
- Updates the Windows registry under `HKCU\Control Panel\Cursors` to point to the new cursor files
- Applies the changes instantly using the Windows API (`SystemParametersInfo`)

## Reverting to Default Windows Cursors

1. Open **Settings** → **Bluetooth & devices** → **Mouse** → **Additional mouse settings**
   *(or search for "Change how the mouse pointer looks" in the Start menu)*
2. Go to the **Pointers** tab.
3. In the **Scheme** dropdown, select **Windows Default (system scheme)**.
4. Click **Apply** and then **OK**.

## Folder Structure

```
MacOS-Cursor/
├── MacOS/                  # Cursor files
│   ├── Normal Select.cur
│   ├── Busy.ani
│   └── ... (17 files total)
├── install.ps1             # Automatic installer
└── README.md
```

## License

Cursor assets are based on the macOS cursor design by Apple. This project is intended for personal use only.
