# HP 200LX System Manager - SDDM Login Theme

A retro SDDM login theme inspired by the classic Hewlett-Packard HP 200LX palmtop computer (1994) running its iconic MS-DOS System Manager.

![Preview](hp200lx/preview.png)

## Features
- **Authentic 4-Color LCD Palette:** Monochrome reflective STN LCD hues (`#9EA88F`, `#8B967B`, `#4C5640`, `#1E2418`).
- **System Manager Dialog Box:** Centered DOS-style double-bordered login window.
- **Retro Soft-Key Function Bar:** Replicates the palmtop's F1–F10 shortcut bar (`F1 Login`, `F5 Clear`, `F9 Reboot`, `F10 Shutdown`).
- **Lightweight & QML Native:** Built with QtQuick / SDDM components and tested on Debian with KDE Plasma (Qt6).

## Installation

### Option 1: From GitHub
```bash
git clone [https://github.com/pslawx/sddm-hp200lx.git](https://github.com/pslawx/sddm-hp200lx.git)
sudo cp -r sddm-hp200lx/hp200lx /usr/share/sddm/themes/
```

### Option 2: KDE System Settings

- Open System Settings → Colors & Themes → Login Screen (SDDM), select HP 200LX LCD, and click Apply.

## Testing

```bash
sddm-greeter-qt6 --test-mode --theme /usr/share/sddm/themes/hp200lx
```

## License

GPL-3.0
