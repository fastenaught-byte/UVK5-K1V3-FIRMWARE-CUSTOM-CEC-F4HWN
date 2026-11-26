# Fusion-CEC Release Notes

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

- Replaced the Fusion-CEC `F` + `5` waterfall with the F4HWN spectrum analyzer.
- Added the graphical SI4735 signal meter and updated the HF startup message.
- Updated the menu status-bar styling.
