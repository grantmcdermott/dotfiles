# Glove80

Keymap for my [MoErgo Glove80](https://www.moergo.com/), built and flashed via
the [Glove80 Layout Editor](https://my.moergo.com/glove80/) (layout
`gmcd-mac-linux`). `glove80.keymap` mirrors the editor layout and is the
reference copy; the editor is the build source. Not stowed.

## Mac/Linux switching

One keyboard, two machines. Selecting a Bluetooth profile also sets the OS
layer, so the left thumb is always the main shortcut modifier (`Cmd+Enter` /
`Ctrl+Enter` REPL send, copy/paste, etc.).

| Magic + key (Base label) | Profile | Machine | Layer |
|---|---|---|---|
| Backspace | BT 0 | Mac (work, primary) | Base (macOS) |
| ⌘ | BT 1 | Dell (Linux; hostname `dell-precision`, named "xps") | Linux |

- **Linux layer** (index 1, must sit directly above Base): transparent except
  left thumb T5 `LGUI` → `LCTRL` and right thumb T6 `RCTRL` → `LGUI`.
- **Custom behaviors** (editor's *Custom Defined Behaviors* box; paste *without*
  an outer `/ { };` wrapper): `OS_BT(name, profile, layer)` generates
  `&<name>_bt_<profile>` = select profile + `&to <layer>`; double-tap
  disconnects. `OS_BT(mac, 0, LAYER_Base)`, `OS_BT(xps, 1, LAYER_Linux)`.
  The third argument must be an existing layer (`LAYER_<layer name>`).
- **Lower** uses `&lower_tog` (hold = `&mo`, double-tap = `&tog`), and Lower's
  exit key is `&tog LAYER_Lower`. Don't use `&to` for these: it clears the
  Linux layer.
- BT 2/3 and USB keep stock bindings (`&bt_2`, `&bt_3`, `&out OUT_USB`).

### Known limitations

- Layer state resets to Base (Mac) after sleep, power cycle or flashing. On
  Linux, press Magic + ⌘ again. A real fix needs self-built firmware
  ([glove80-zmk-config-west](https://github.com/moergo-sc/glove80-zmk-config-west)
  + a ZMK module setting the layer on BLE profile change).
- Linux needs `bluetoothctl trust <ADDR>` to auto-reconnect when switching
  profiles back to it.
- `<C-Space>` (nvim-cmp) is a literal Ctrl on both OSes, so on Mac it's
  right-thumb Ctrl + Space. Use `<Tab>` to trigger completion instead.

## Combos

Bracket combos are cross-hand index/middle pairs. `(` (G+H), `{` (T+Y) and `}`
(R+U) have **Require Prior Idle = 100 ms** (trial, set 2026-12-05) to avoid
misfires on common rolls; the others have none. Timeout stays 50 ms. This was
preventive, not a reported problem. Tune it:

- Stray brackets mid-word → raise it.
- `mean(` typed quickly comes out as `meangh` → lower or remove it. (150 ms was
  judged too blocking for R/Julia function calls.)

## Flashing

Save and Build in the editor gives a single `.uf2` for both halves. For each
half: connect the USB cable **to that half**, hold Magic + the outer home-row key
on that side (`&bootloader`), then copy the `.uf2` to the `GLV80LHBOOT` /
`GLV80RHBOOT` drive. A "No such file or directory" error afterwards is normal:
the half reboots as soon as the copy finishes. Flashing keeps BT pairings.

## Re-pairing a profile

Hold Magic + the profile key (single tap), then Magic + F1 (`&bt BT_CLR`) to
clear it. Forget "Glove80" on the host, reselect the profile, and pair from the
host. Magic + F10 clears all profiles. Tap Magic for status LEDs (left thumb
cluster = BT 0–3 + USB): white = active output, green = connected, red =
paired but not connected, purple = unpaired. The number-row `1` key lit purple
means the Linux layer is on.
