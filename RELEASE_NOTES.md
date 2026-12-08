# CECHWN Release Notes

## v7.1.8

- Added PTT-controlled HF scanning in 15 kHz steps.
- Added the CECHWN label beside the PTT-mode indicator on the Main VFO screen.
- Refined the separator between the dual-VFO panes as evenly spaced dots.

## v7.1.7

- Shifted the HF SSB/CW frequency display left and repositioned its labels so
  the additional 100 Hz digit fits without overlap. The `*` step selector now
  tracks the shifted digits and can select the final 100 Hz digit for tuning.

## v7.1.6

- Replaced the HF screen's `4` FT8 shortcut with the SI4735-compatible
  `CW Decode` overlay launch. The app samples HF RSSI and leaves the HF
  receiver tuned; a compatible API-level-5 app must be installed separately.

## v7.1.5

- Updated the Apps and Multiboot banners to CECHWN.
- Added a dotted separator between the dual-VFO panes.

## v7.1.3

- Re-enabled the F4HWN `SetFnt` font selector in CECHWN.
- Added Minecraft as Font 13 (`MINECRAFT`) for small text, large labels and
  frequency digits.
- Added Font 14 (`FONT 14`) from the supplied font tables for small text,
  large labels and frequency digits.
- Disabled Fusion Full Watch and overlay stack-information diagnostics in the
  CECHWN preset to preserve internal-flash capacity.
- Corrected the green LED polarity so it illuminates at strong signal levels.
- Renamed the firmware edition and build preset to CECHWN.
- Added a CECHWN startup screen with an inverted version number.

## v7.1.2

- Turn on the green LED when the SI4735 reports a strong signal (34 dBuV / S9
  or higher) in the HF receiver; turn it off when the RSSI drops below the
  threshold.

## v7.1.1

- Extended HF direct frequency entry by one 100 Hz digit in AM and SSB/CW.
  SSB/CW applies the remainder with the BFO. AM accepts the digit and rounds
  to the nearest 1 kHz, matching the SI4735 AM tuning resolution. FM entry is
  unchanged. Pressing `1` outside the BFO field starts an entry prefixed as
  `01.` for shortwave frequencies below 10 MHz.
- Refreshed the HF RSSI/SNR meter periodically and corrected its SI4735
  response-byte handling.
- Applied the inverted status bar to active non-main screens.
- Widened the “Please wait..” box by one pixel on the right.

## v7.1.0

- Replaced CEC's `F` + `5` waterfall with the F4HWN spectrum analyzer.
- Added the graphical SI4735 signal meter and updated the HF startup message.
- Updated the menu status-bar styling.
