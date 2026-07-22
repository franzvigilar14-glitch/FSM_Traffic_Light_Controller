# Traffic Light Controller (Verilog)

A finite-state-machine-based traffic light controller for a four-way intersection, written in Verilog. The design manages North-South and East-West traffic light sequencing, drives 7-segment countdown timers, and supports a manual override (blinking) mode.

## Overview

The `top_traffic_light` module integrates all sub-modules of the system:

- **North-South light controller** (`ns_lights`) — drives the FSM for the north-south direction's car and pedestrian lights
- **East-West light controller** (`ew_lights`) — drives the FSM for the east-west direction's car and pedestrian lights
- **7-segment decoders** (`bcd_7seg`) — converts BCD countdown digits into 7-segment display outputs for both directions
- **Clock divider** (`clk_div`) — generates the slower internal clock used by the light FSMs, plus a separate blink-rate clock for override mode

## Module: `top_traffic_light`

### Ports

| Port | Direction | Width | Description |
|---|---|---|---|
| `clk_in` | input | 1 | Main input clock |
| `rst` | input | 1 | System reset |
| `ovr` | input | 1 | Manual override enable (active-low internally) |
| `en` | input | 1 | System enable |
| `ns_timer` | output | [0:6] | 7-segment output for North-South countdown |
| `ns_lights` | output | [4:0] | North-South light states (bit 0 = car red, bit 4 = pedestrian red) |
| `ew_timer` | output | [0:6] | 7-segment output for East-West countdown |
| `ew_lights` | output | [4:0] | East-West light states (bit 0 = car red, bit 4 = pedestrian red) |

### How it works

1. `clk_div` divides the input clock down to a 1-second tick (`clk_w`) used to drive both direction FSMs, and a separate `clk_led_w` used for override blinking.
2. `ns_lights_inst` and `ew_lights_inst` are the FSMs that control each direction's light sequence and output a BCD countdown digit.
3. Each BCD digit is passed through a `bcd_7seg` decoder to produce the segment pattern for its display.
4. When `ovr` is asserted, both timer displays bypass normal countdown output and instead blink a single dash segment (`7'b0000001`) at the `clk_led_w` rate — signaling manual override mode to anyone viewing the intersection display.

## Override Behavior

```verilog
assign ns_timer = ovr ? (clk_led_w ? 7'b0000001 : 7'b0000000) : ns_seg_w;
assign ew_timer = ovr ? (clk_led_w ? 7'b0000001 : 7'b0000000) : ew_seg_w;
```

When override is active, both 7-segment displays ignore the countdown and blink a dash instead, giving a clear visual indicator that the intersection is running in manual/override mode rather than its normal timed cycle.

## Files

- `top_traffic_light.v` — top-level module (this file)
- `ns_lights.v` — North-South light FSM *(not included in this repo yet)*
- `ew_lights.v` — East-West light FSM *(not included in this repo yet)*
- `bcd_7seg.v` — BCD to 7-segment decoder *(not included in this repo yet)*
- `clk_div.v` — Clock divider *(not included in this repo yet)*

## Tools Used

- **Quartus** — synthesis and FPGA/CPLD programming
- **ModelSim** — functional simulation and testbench verification

## Notes

This project was developed and debugged on physical FPGA/CPLD hardware, including troubleshooting real issues such as a faulty CPLD, floating I/O pins, display ghosting from missing I/O rail connections, and active-low override signal inversion.

## License

MIT — feel free to use or adapt this project for learning purposes.
