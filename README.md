# Solar Display

Battery-powered, wall-mounted 7.5" e-paper display that shows solar production
and grid consumption from Home Assistant, and reports its battery level back.

```
esphome/solar-display.yaml               firmware (ESPHome, deep sleep)
esphome/secrets.yaml.example             copy to secrets.yaml
homeassistant/packages/solar_display.yaml helpers, meters, 24h history, low-battery alert
case/solar_display_case.scad             parametric 2-part case (OpenSCAD)
```

## Parts

| Part | Notes |
|---|---|
| Waveshare 7.5" e-Paper HAT **V2** (800×480) | only the raw panel is used, the HAT adapter board stays unused |
| Seeed XIAO ePaper Display Board EE04 | XIAO ESP32-S3 Plus, set the jumper to **24-pin** |
| LiPo 1S 3.7 V **4000 mAh, size 606090** (6 × 60 × 90 mm) | with protection circuit (PCM), JST-PH 2.0 connector |
| 24-pin 0.5 mm FPC/FFC extension: adapter board + ~10 cm FFC cable | the panel's 24 mm FPC tail can't reach the EE04 connector (see Case) |
| Foam tape 1.5 mm and 1 mm | between board and battery, on the two pressure pads |
| Thin double-sided tape | panel border → front plate, adapter → panel back, battery → lid, antenna |
| 2 × countersunk wood screws Ø4 mm + plugs | wall cradle, 100 mm apart |
| or 2 × nails / screws, shank ≤ 3.5 mm, head 5–8 mm | keyhole lid instead of the cradle, 100 mm apart, sticking out 3–4 mm |

No screws or inserts in the case itself: the lid snaps on.

### Battery

The 606090 cell sits behind the board, keeps the case at about 20 mm deep and
gives roughly **5 months** at a refresh every 15 minutes
during the day (estimate: ~0.35 mAh per wake, sleeping 22:00–06:00). Any other
1S pouch cell works if you change the `batt_*` parameters in the case.

- **Check the polarity before plugging it in.** Many cells sold with a JST-PH
  connector have red/black swapped compared to the board. Compare with the +/−
  marking on the EE04 and swap the pins in the plug if needed.
- Only use cells with a protection circuit. The battery sits in a ribbed frame
  on the lid, on foam over the board.
- Seeed doesn't publish the EE04's charge current. At a typical 100–200 mA,
  a full charge of 4000 mAh takes about one day. To charge, lift the display
  out of the cradle and plug in USB-C at the bottom.

## Pin map (EE04)

From Seeed_GFX `User_Setups/EPaper_Board_Pins_Setups.h` and the Seeed wiki:

| Signal | GPIO |
|---|---|
| SCK / MOSI | 7 / 9 |
| CS / DC / RST / BUSY | 44 / 10 / 38 / 4 |
| Display power enable | 43 (driven high) |
| Battery ADC / ADC enable | 1 / 6 |
| Buttons KEY0 / KEY1 / KEY2 | 2 / 3 / 5 (pressed = low); KEY0 wakes the display |

The wiki names the buttons KEY0–2, the silkscreen KEY1–3. Most likely the
silkscreen KEY1 (next to the CHG LED) is GPIO2. Check that in the ESPHome logs.

## Setup

### 1. Home Assistant

The display shows solar production against household consumption: two values
at the top, and one 24 h chart with solar as a grey area and consumption as a
line. Where the grey rises above the line, solar covers the consumption.

Both values come from the Huawei SUN2000 via the FusionSolar App integration
(cloud, a new value about every 5 minutes):

| Entity | Source |
|---|---|
| `sensor.solar_display_solar_power` (W) | `sensor.fusion_solar_installation_…_panel_production_power` |
| `sensor.solar_display_consumption_power` (W) | `sensor.fusion_solar_installation_…_house_load_power` (PV + grid draw − feed-in, from the Huawei meter) |
| `…_energy`, `…_hourly`, `…_history` | integrated from the two powers above (chart) |
| `…_solar_today`, `…_consumption_today` (kWh) | FusionSolar `panel_production_today` / `house_load_today` |

1. Copy `homeassistant/packages/solar_display.yaml` to `<config>/packages/` and
   enable packages in `configuration.yaml`.
2. Restart HA. The history sensors fill up one bar per hour.

To use other sources, change the two templates "Solar Display Solar Power" and
"Solar Display Consumption Power" in the package (values in W). The firmware
doesn't need to change.

### 2. Firmware

```sh
cd esphome
cp secrets.yaml.example secrets.yaml   # fill in, key: openssl rand -base64 32
esphome -s never_sleep true run solar-display.yaml   # first flash via USB-C, stays awake
```

Then add the device in HA (*Settings → Devices → ESPHome*, host
`solar-display.local`, key from `secrets.yaml`) and flash again without
`-s never_sleep true` (OTA works) so it sleeps normally. HA only reads the
stay-awake helper once the device is added, hence the detour. It exposes *Battery Level*, *Battery Voltage* and *WiFi
Signal*. Since the device declares deep sleep, HA keeps the last values while
it sleeps.

- **OTA updates:** turn on `input_boolean.solar_display_stay_awake`, wait for
  the next wake (or press KEY0), flash, then turn it off again. The device goes
  to sleep right away.
- **Calibrate the battery reading:** measure the battery with a multimeter and
  adjust `multiply: 2.0` under `battery_voltage` until the values match.
- **Faster wakes:** set a static IP (`manual_ip`) to save 1–2 s per wake.

### 3. Case

Same construction as the bus display case (snap-fit lid, board on posts,
flexure button, optional wall cradle), scaled to the 7.5" panel.

Open `case/solar_display_case.scad` in OpenSCAD, set `part` to `front`, `back`,
`back_keyhole` or `cradle`, render (F6), export STL. Ready exports are in `case/stl/`.
`assembly` and `open` show the parts with the panel, battery, FPC adapter and
the real board model (`case/ref/ee04.stl`, not versioned; or set
`show_board_model = false`).

![Case mockup](docs/mockup-case.png)

Outer size 187 × 128 × 19.6 mm. The panel sits in an 8 mm frame on all
sides. The window has 11.3 mm of bezel at the top and sides and 17.6 mm at the
bottom, because the visible area sits higher on the panel. The dimensions come from:
- Panel: Waveshare *7.5inch e-Paper V2 Specification*. The active area is
  3.5 mm from the left, right and top edges and 9.78 mm from the FPC edge.
  The FPC tail is 22 mm wide and 24 mm long.
- Board: Seeed's STEP model *XIAO ePaper Display Board EE04 v2* (80 × 41.2 mm,
  four Ø2.5 mm holes 74.9 × 36.2 mm apart).

Stack, front to back: 1.2 front plate · panel · EE04 with its components facing
the panel (PCB front at 8.3 mm, clear of the 5.6 mm battery connector) ·
1.5 mm foam · battery · 2.0 lid. The board's I/O edge sits against the bottom
wall. Three of its holes have posts with locating pins in the frame around the
panel; the fourth sits over the panel. An OpenSCAD intersection of every printed
part with the board model's component boxes, the panel and the battery is empty,
except where the USB-C and switch reach into their openings.

The panel's FPC tail is too short to reach the EE04's 24-pin connector on the
far side of the board, so it connects through a 24-pin FFC extension.

Bottom wall, seen from the back, left to right: ON/OFF switch, RESET (pin
hole), KEY1 (= GPIO2, flexure, wakes the display), USB-C. Seen from the front
it's mirrored.

Button: same design as in the bus display. The tongue is hinged near the lid
and stops `key_gap` (1 mm) short of the button, so the board slides in past
it; pressing bends it that far before the click. At 0 or below the button
stays pressed and keeps waking the display.

All parts print with one extruder and without supports:
- front tray face down
- lid outer face down (`part = "back"` is already flipped)
- wall mount, pick one:
  - `back` + cradle (base down): the case slides into the cradle from the top
    and lifts out for charging.
  - `back_keyhole` instead of `back`: two keyholes 100 mm apart, 28 mm below
    the top edge. Hang it on two nails or screws (shank up to 3.5 mm, head
    5–8 mm) that stick out 3–4 mm. Put the head through the round hole and
    let the case slide down about 10 mm. The head pocket is open towards the
    inside, so this lid prints without bridges too. The lid carries the
    whole case here, so make sure all six tabs have clicked.

PLA works if the display doesn't hang in direct sun or above a radiator;
otherwise use PETG or ASA. In PrusaSlicer, turn supports off and set every
extruder in *Multiple Extruders* to 1, otherwise the MMU preset puts supports
on extruder 2.

Assembly:
1. Tape the panel's border (outside the window) to the front plate, FPC tail
   at the bottom. The ribs around the pocket locate it.
2. Fold the FPC tail back over the panel's back without creasing it and plug
   it into the adapter. Tape the adapter flat onto the panel back, about 8 mm
   from the bottom edge. That's where the folded tail ends.
3. Plug the FFC into the adapter, run it along the panel back to the area
   above the board and loop it into the EE04's 24-pin connector (on the
   board's top edge). If the screen stays blank, try the other FFC type.
4. Set the EE04 jumper to 24-pin and connect the XIAO's FPC antenna.
5. Put the EE04 component side down onto the three posts, I/O edge first:
   tilt it so USB-C and the switch go into their openings, then lower it.
6. Put the battery into the ribbed frame on the lid and tape it down, wires at
   the right end (seen from the back) between the corner stubs. Stick 1.5 mm
   foam on the battery where it lies over the board and 1 mm foam on the two
   pressure pads. Stick the antenna onto the lid's free top-right area. Plug
   the battery into the JST at the board's right end.
7. Press the lid on until the six tabs click. To open it, push the hooks in
   through the windows in the walls with a pin.
8. If the image comes out upside down, add `rotation: 180` to the display in
   the ESPHome config.

## Possible next steps

- Skip the refresh when nothing changed (saves battery)
- Use KEY1/KEY2 to switch pages (e.g. today vs. last 7 days)
- Partial refresh with `model: 7.50inV2p` for a clock
