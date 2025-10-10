# SEPAND/SAHER - MS-DOS Farsi Font Downloader (Chocolatey Package)

[![Chocolatey](https://img.shields.io/badge/Chocolatey-Package-blue)](https://community.chocolatey.org/packages/sepand)
[![License](https://img.shields.io/badge/License-Freeware-green)](https://github.com/Foadsf/sepand-chocolatey#license)

**SEPAND** (سپند) is a historical MS-DOS resident program (TSR) for downloading Farsi (Persian) character sets to EPSON-compatible printers (ESC/P2 standard). Originally named **SAHER** (ساحر), it was developed as a personal project by **Vahid Alimardani** while learning x86 assembly language. After two years of development, it was renamed to SEPAND.

This Chocolatey package preserves SEPAND for modern Windows systems by providing a convenient launcher that runs it in DOSBox-X.

![SEPAND Splash Screen](images/sepand-splash-screen.png)
---

## 📦 Quick Install

```powershell
choco install sepand
```

After installation, run from any directory:

```powershell
sepand
```

---

## 🎯 What is SEPAND?

SEPAND is a TSR (Terminate and Stay Resident) program that:
- Downloads Farsi character sets to EPSON ESC/P2 compatible printers
- Provides hotkey (both SHIFT keys) to switch between Farsi and English output
- Supports IranSystem character encoding standard
- Uses only 37KB of conventional memory
- Can run at startup or on-demand

### Historical Context

Farsi/Persian computing in the MS-DOS era faced unique challenges:
- **Multi-shape characters**: Each of the 32 Farsi alphabets has up to 4 shapes depending on position in words
- **Right-to-left text**: Farsi is written RTL while numbers are written LTR
- **Limited character space**: ~150 character forms needed to be mapped into DOS encoding
- **Printer compatibility**: Required font downloading to printers for proper Farsi output

SEPAND addressed these challenges for EPSON-compatible printers, similar to other Persian DOS utilities like Vegaf (screen fonts) and Lazer (laser printer support).

---

## 👨‍💻 Author

**Vahid Alimardani** - Software Developer
- LinkedIn: [vahid-alimardani-769684165](https://www.linkedin.com/in/vahid-alimardani-769684165/)
- Originally named: **SAHER** (ساحر)
- Development period: ~1992-1994 (approximately 2 years)
- Purpose: Personal project for learning x86 assembly language

### Distribution History

SEPAND was distributed by **Paymaan Jafari** of the **PALAPAL Amiga Programmers Group** in Tehran, Iran:
- Email: payman@ctools.pp.se, palapal@ctools.pp.se
- Homepage (archived): http://www.pooyesh.com/palapal/ (originally http://www.ctools.pp.se/palapal/)
- Version distributed: 2.1 (روایت ۲/۱)

---

## 🚀 Usage

### Basic Usage

After installation, SEPAND launches in DOSBox-X:

```powershell
sepand
```

![SEPAND Help Screen](images/sepand-help-screen.png)

### Features

1. **TSR Loading**: SEPAND loads as a resident program (37,056 bytes)
2. **Configuration Menu**: Press **both SHIFT keys simultaneously** to open settings
3. **Mode Switching**: Toggle between Farsi and English printer output
4. **Font Download**: Downloads IranSystem fonts to printer via LPT1
5. **Multiple Font Styles**: Supports various Persian fonts (Bold, Fancy, Piroozeh, Thin)
6. **Graphics Modes**: SAHER graphics mode and standard graphics mode
7. **Database Integration**: Programmable API for DBase, FoxPro, and FoxBase via SEPAND.BIN
8. **Printer Options**:
   - Support for 9-pin and 24-pin EPSON printers
   - Multiple printer ports (LPT1-4)
   - Bidirectional text support
9. **Additional Features**:
   - Screen saver functionality
   - Keyboard sound toggle
   - Fast/normal keyboard layouts
   - EGA to VGA conversion
   - Display on/off control

![SEPAND Configuration Menu](images/sepand-config-menu.png)

*Configuration menu accessed by pressing both SHIFT keys*

### Configuration Options

The SHIFT+SHIFT menu provides:
- Farsi/English mode toggle
- Alphabet style selection (فارسی / انگلیسی)
- Number style selection (فارسی / انگلیسی)
- Font download to printer

### Memory Footprint

```
SEPAND: 37,056 bytes (36K) conventional memory
Free after loading: 572K conventional memory
```

---

## 🔧 Technical Details

### System Requirements

- **DOSBox-X**: Automatically installed as dependency
- **Windows**: 7/8/10/11 (x86/x64)
- **Disk Space**: ~2MB

### DOSBox-X Configuration

The launcher uses minimal settings for maximum compatibility:
- CPU: Auto-detected (defaults to 386/486 emulation)
- Memory: Default DOSBox-X configuration
- Output: OpenGL (text mode)
- No printer emulation (avoids DOSBox-X bug #3551)

### Command-Line Parameters

SEPAND supports these parameters (from PARS.BAT):
```
sepand /n/d25
```
- `/n`: Unknown (likely "new load" or "no prompt")
- `/d25`: Unknown (possibly delay or device parameter)

---

## 📚 Files Included

The SEPAND distribution contains:

```
SEPAND/
├── SEPAND.EXE      Main executable (TSR loader)
├── SEPAND.BIN      Binary data (character definitions)
├── SEPAND.OVL      Overlay file (extended functionality)
├── SEPAND.info     Information file
├── PARS.BAT        Batch file to launch with parameters
├── PARS.FXP        Unknown compiled file
└── PARS.ERR        Error log
```

---

## 🔧 Advanced Features

### Database Integration (SEPAND.BIN)

SEPAND includes a programmable interface for database applications (DBase, FoxPro, FoxBase). After loading SEPAND, you can use:

```foxpro
LOAD SEPAND
CALL SEPAND WITH '<command>'
```

**Available Commands** (Farsi):
- `نمایش اعداد فارسی` / `نمایش اعداد لاتین` - Number display mode
- `خط توپر` / `خط فانتزی` / `خط پیروزه` / `خط نازک` - Font styles
- `گرافیک ساحر` / `گرافیک استاندارد` - Graphics modes
- `چراغ خاموش` / `چراغ روشن` - Light on/off
- `تایپ حروف فارسی` / `تایپ حروف لاتین` - Typing mode
- `تایپ اعداد فارسی` / `تایپ اعداد لاتین` - Number typing mode
- `صدای کلیدها روشن` / `صدای کلیدها خاموش` - Keyboard sounds
- `چاپگر فارسی فعال` / `چاپگر فارسی غیرفعال` - Printer activation
- `چاپ اعداد فارسی` / `چاپ اعداد لاتین` - Number printing mode
- `چاپگر 24 سوزنه` / `چاپگر 9 سوزنه` - Printer type
- `درگاه اتصال چاپگر 1-4` - Printer port selection
- `ارسال علائم به چاپگر` - Send symbols to printer
- `محافظ نمایشگر روشن` / `محافظ نمایشگر خاموش` - Screen saver
- `صفحه کلید سریع` / `صفحه کلید معمولی` - Keyboard speed
- `تبدیل VGA به EGA` - Display conversion
- `صفحه نمایشگر خاموش` / `صفحه نمایشگر روشن` - Display on/off
- `ساحر فعال` / `ساحر غیرفعال` - SAHER enable/disable

### Font Styles

SEPAND supports multiple Persian font styles:
- **خط توپر (Bold)**: Heavy/bold Persian characters
- **خط فانتزی (Fancy)**: Decorative font style
- **خط پیروزه (Piroozeh)**: Named font style
- **خط نازک (Thin)**: Light/thin characters

### Printer Configuration

- **9-pin printers**: `چاپگر 9 سوزنه`
- **24-pin printers**: `چاپگر 24 سوزنه` (higher quality)
- **Port selection**: LPT1, LPT2, LPT3, or LPT4

---

## ⚠️ Known Limitations

### Printer Emulation

DOSBox-X has a known bug (#3551) causing "No byte handler for write to fffffffd7" errors when printer emulation is enabled. This is a DOSBox-X issue, not a SEPAND bug.

**Workaround**: The launcher disables printer emulation. To capture printer output:

```dos
REM Inside DOSBox-X after SEPAND loads
type yourfile.txt > output.prn
```

The `.prn` file will contain EPSON ESC/P2 commands with Farsi font data.

---

## 🧪 Verification

### Check TSR is Loaded

Inside DOSBox-X:
```dos
mem /c
```

![SEPAND Memory Usage](images/sepand-memory-usage.png)

*Output of `mem /c` showing SEPAND loaded as TSR*

Look for "SEPAND" in the memory list (37,056 bytes).

### Test Configuration Menu

1. Load SEPAND
2. Press both SHIFT keys simultaneously
3. Configuration menu should appear with Farsi text

---

## 📜 License

**Original Software**: Freeware (distributed freely in Iran)

**Disclaimer** (from original SEPAND.txt):
> I ask anybody to not use it for War, Making Guns, or any Bio/MicroBiological warcrafts and/or Atomic, Neutronical Bombs and any stuff alike those mentioned. In one word, nothing against GOD, Peace, Love And Humanity.
>
> ** I am not responsible for any damage this program may cause. **
> **                     USE AT YOUR OWN RISK                    **

**Redistribution**: Allowed as long as the SEPAND.ZIP archive content remains unchanged.

**Chocolatey Package**: CC BY-NC-SA 4.0 (packaging and documentation by Foadsf)

---

## 🙏 Credits

- **Original Author**: Vahid Alimardani (software development)
- **Distributor**: Paymaan Jafari, PALAPAL Amiga Programmers Group
- **Preservation**: Community effort via pooyesh.com hosting
- **Chocolatey Package**: Foadsf

Special thanks to the Persian computing preservation community for keeping these historical tools accessible.

---

## 🔗 Related Projects

- **Kalanjar**: Persian chatbot from 1992 ([Chocolatey package](https://github.com/Foadsf/Kalanjar-DOS-preservation))
- **DOS Navigator**: Dual-pane file manager ([Chocolatey package](https://github.com/Foadsf/dn-dosnav-chocolatey))
- **Vegaf**: Farsi screen font for DOS
- **Lazer**: Farsi font for laser printers

---

## 📞 Support

- [Report Issues](https://github.com/Foadsf/sepand-chocolatey/issues)
- [Original SEPAND Documentation](https://github.com/incognitte/sepand)
- [DOSBox-X Documentation](https://dosbox-x.com/)
- [Chocolatey Documentation](https://docs.chocolatey.org/)

---

## 🏛️ Historical Significance

SEPAND represents an important piece of Persian computing history, addressing the challenges of multilingual computing in the DOS era. As part of the broader ecosystem of Persian DOS utilities, it enabled Persian speakers to use computers for printing documents in their native language when Unicode and modern font rendering didn't exist.

This preservation effort ensures that SEPAND remains accessible for:
- Historical research
- Computing archaeology
- Educational purposes
- Legacy document processing
