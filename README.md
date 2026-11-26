# Stats
![Alt](https://repobeats.axiom.co/api/embed/6ade85424d6a28615a40ff35a1bd0127903a6239.svg "Repobeats analytics image")

# Fusion-CEC v7.1.2 for UV-K5 V3

Fusion-CEC is an experimental F4HWN Fusion-based firmware build for the UV-K5
V3. It combines Fusion features and its built-in spectrum analyzer with CEC's
SI4735-based HF receiver. `F` + `5` opens the F4HWN spectrum analyzer instead
of CEC's waterfall spectrum. It is intended for the UV-K5 V3/PY32F071 build in
this source tree; verify the target before flashing.

## Build

From this directory, configure and build the Fusion-CEC preset:

```sh
cmake --preset Fusion-CEC
cmake --build --preset Fusion-CEC --parallel
```

On Windows, install CMake, Ninja, and the Arm GNU Toolchain, and make sure
`cmake`, `ninja`, and `arm-none-eabi-gcc` are available on `PATH`. Then run
`compile-windows.bat` from Command Prompt or PowerShell. The script configures
and builds Fusion-CEC and checks for the firmware image.

The firmware image is generated at:

```text
build/Fusion-CEC/f4hwn.fusion-cec.bin
```

To fit both the CEC HF receiver and the F4HWN spectrum analyzer in internal
flash, this preset disables the Fusion RX/TX logging feature.

Back up the radio's calibration data before flashing. Use a firmware image
built for your exact radio hardware.

## HF screen controls

- From the normal VFO screen, press `0` to enter HF. Press `EXIT` on the HF
  screen to save and return.
- `MENU` cycles the highlighted field: `BND` → `STP` → `LNA` → `BW` → `BFO`.
- `UP` / `DOWN` tune by the selected step. `*` selects the previous step.
- Short `F` toggles `FM`/`AM`; in sideband modes it cycles `LSB` → `USB` → `CW`
  → `LSB`. Hold `F` for about 1.2 seconds to switch `FM`/`AM` to `USB`, or
  sideband/CW to `AM`.
- `SIDE1` and `SIDE2` adjust the highlighted field:

  | Field | `SIDE1` | `SIDE2` |
  | --- | --- | --- |
  | `BND` | Next band | Previous band |
  | `STP` | Increase step | Decrease step |
  | `LNA` | Advance gain/AGC cycle | Advance gain/AGC cycle |
  | `BW` | Next bandwidth | Previous bandwidth |
  | `BFO` | +5 Hz | -5 Hz |

- Step values are `1`, `5`, `10`, `50`, `100`, `500` and `1000` kHz.
- Bandwidth values cycle through `1.2`, `2.2`, `3.0`, `4.0`, `0.5` and
  `1.0` kHz. LNA cycles through attenuation `0`, `1`, `5`, `15`, `26`, then
  `AGC`.
- `1` / `4` adjust BFO by +10 / -10 Hz in sideband/CW modes.
- `0` opens the HF band list. `1`–`7` select the visible row; `0` advances
  pages and closes the list after the final page. `EXIT` closes it.
- Direct frequency entry starts with `2`, `3` or `5`–`9`; after it starts, all
  digits can be entered. In AM/SSB/CW, press `1` (when the BFO field is not
  selected) to start a sub-10 MHz entry such as `01.3854`, then enter the
  remaining digits. The decimal point is inserted automatically, and `EXIT`
  cancels an incomplete entry. `0` opens the band list; `1` / `4` adjust BFO
  on FM or when the BFO field is selected.
- AM and SSB/CW entry accepts one additional digit after the decimal point
  (for example, enter `01.3854` for 1.3854 MHz). SSB/CW applies the 100 Hz
  remainder with the BFO; AM rounds to the nearest 1 kHz because the SI4735
  AM tuner cannot tune in 100 Hz steps. FM entry is unchanged.

See [RELEASE_NOTES.md](./RELEASE_NOTES.md) for changes in v7.1.2.

> [!NOTE]
> In `FM` mode, pressing either side key currently returns from the HF screen.
> Switch to `AM` or use the band list to change bands.

The signal meter uses the SI4735 RSSI reading; the numeric display reports
`dBuV`, with SNR shown separately. The green LED turns on at 34 dBuV (S9) or
stronger and turns off below that threshold.

## Credits and licensing

This is a derivative firmware tree. Attribution:

- [Armel / F4HWN](https://github.com/armel/uv-k1-k5v3-firmware-custom) and
  [Muzkr](https://github.com/muzkr) — F4HWN firmware and UV-K1/UV-K5 V3 work.
- [Egzumer](https://github.com/egzumer/uv-k5-firmware-custom) — firmware
  foundation and contributions.
- [DualTachyon](https://github.com/DualTachyon/uv-k5-firmware) — original
  open-source UV-K5 firmware foundation.
- `fastenaught-byte` — Fusion-CEC integration, porting and project-specific
  HF changes.

The project `LICENSE` identifies Apache License 2.0 for this firmware tree;
third-party components may have separate licenses. Keep the existing license,
copyright and attribution notices when redistributing. These credits do not
transfer copyright or create a separate license grant on behalf of any named
contributor.
