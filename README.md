# Temperature control of a heating resistor

**STM32 NUCLEO-F411RE · NTC thermistor · PI controller · KiCad shield**

*[Version française](README.fr.md)*

![3D view of the shield](docs/img/pcb_3d.png)

A 15 W heating resistor is held at a set temperature by a PI controller running on an STM32F411. An NTC thermistor measures the temperature through a bridge and an instrumentation amplifier. A logic-level MOSFET, switched at 1 kHz, sets the heating power. The project covers the whole chain: sensor characterisation, identification of a thermal model from a heating test, controller design, a shield board for the Nucleo, and the firmware.

This started as an ENIB IPS project (instrumentation and signal processing, spring 2024, group C-1). In 2026 the whole project was reviewed and redone: the analysis, the board (moved from Eagle to KiCad) and the firmware. The [list of fixes](#what-changed-in-the-2026-revision) shows what was wrong in the first version.

| | |
|---|---|
| Thermal model | first order with dead time: C = 27.2 J/K, G = 0.378 W/K, τ = 72 s, L = 6.3 s |
| Controller | PI, Kp = 2 W/K, Ki = 0.04 W/(K·s), runs every 100 ms, power limited to 0–15 W with anti-windup |
| Stability | phase margin 59°, gain margin 10.5 dB on the identified model |
| Simulated response | set point 50 °C reached without overshoot, within ±0.5 K after 164 s |
| Temperature measurement | Steinhart-Hart, < 0.12 K from the datasheet table; about 0.025 K per ADC step at 50 °C |
| Board | 2 layers, through-hole, Arduino Uno outline; KiCad ERC and DRC: 0 errors, 0 warnings |
| Firmware | register-level C, 6.7 kB of flash; 634 host checks pass, including a closed-loop test against the Python model |

> **Status:** the redesigned board and the new firmware are checked by KiCad's ERC and DRC, by simulation and by host tests, but they have not been built and run on the bench yet. The heating test data come from the 2024 prototype.

## How it works

```mermaid
flowchart LR
    PSU[15 V supply] --> HEATER[Heater 15 W]
    HEATER --> Q1[IRLZ34N]
    Q1 --> SHUNT[Shunt 50 mOhm]
    DRV[MIC4427 driver, 5 V] --> Q1
    SHUNT --> IAMP[AD623, G = 24.3]
    NTC[NTC 47 k] --> BRIDGE[Bridge]
    BRIDGE --> TAMP[AD623, G = 2]
    PSU --> DIV[Divider 47 k / 10 k]
    subgraph MCU[NUCLEO-F411RE]
        ADC[ADC1] --> PI[PI every 100 ms] --> PWM[TIM3 PWM 1 kHz]
    end
    TAMP -- PB0 --> ADC
    IAMP -- PA0 --> ADC
    DIV -- PA1 --> ADC
    PWM -- PB5 --> DRV
```

1. **Temperature.** The NTC (EPCOS B57045K473K, 47 kΩ at 25 °C) sits in a bridge supplied from the Nucleo's 3.3 V. An AD623 with a gain of 2 amplifies the difference between the NTC branch and a reference branch. The output covers 0 to 100 °C (0.06 V to 2.66 V) and stays inside the AD623 limits on a 3.3 V supply (inputs up to 1.8 V, output up to 2.8 V). The ADC uses the same 3.3 V as its reference, so the measurement does not depend on the exact supply voltage. The firmware turns the ADC code back into a resistance, then into a temperature with the Steinhart-Hart equation fitted to the datasheet table.
2. **Power.** The heater is switched on its low side by an IRLZ34N. The MOSFET's on-resistance is only specified from V_GS = 4 V, so a MIC4427 driver drives the gate at 5 V instead of the 3.3 V GPIO. Pull-down resistors keep the heater off while the microcontroller resets.
3. **Current and supply.** A second AD623 reads the 50 mΩ shunt (1.21 V per ampere). An RC filter averages the PWM current, and a divider reads the 15 V supply. From these, the firmware estimates the heater resistance, so it can turn the power requested by the PI into a duty cycle: D = P·R_h / V_s².
4. **Control.** The controller works in power, the input of the thermal model. A fixed 100 ms period comes from SysTick. The output is limited to what the heater can actually deliver, and the integrator stops when that limit is reached (anti-windup).

## Analysis: from the measurements to the controller

The analysis is in [`notebooks/thermal_model_and_pi.ipynb`](notebooks/thermal_model_and_pi.ipynb) (in French, with its outputs saved). [`scripts/thermal.py`](scripts/thermal.py) holds the same computations as a small module, and [`scripts/make_figures.py`](scripts/make_figures.py) prints the numbers used by the firmware and draws the figures below.

**Thermal model.** The energy balance of the resistor is C·dT/dt = P − G·(T − T_amb). During the heating test, 12 W was applied and the NTC resistance was read every 20 s ([`data/heating_test_12W.csv`](data/heating_test_12W.csv)). A first-order fit leaves a structured residual at the start, because the sensor sees the heating a few seconds late. Adding a dead time halves the error (0.23 K rms).

![Identification of the thermal model](docs/img/model_identification.png)

**Controller.** Without the dead time, any PI gain looks stable, which is why the 2024 study kept Kp = 10 W/K. With the 6.3 s dead time, that gain gives a negative phase margin and the loop oscillates. The new gains come from the SIMC rule for a first-order process with dead time, with a closed-loop time constant equal to the dead time: Kp = 2 W/K and Ti = 50 s. The notebook checks them on a Black-Nichols chart and simulates the loop with the power limit, using the same algorithm as the firmware.

![Simulation of the PI loop](docs/img/pi_simulation.png)

Holding 60 °C would take 14.6 W of the 15 W available, which leaves no margin to reject a disturbance. The default set point is therefore 50 °C (10.8 W).

## Hardware

The KiCad 10 project is in [`hardware/kicad`](hardware/kicad). It is a shield that plugs onto the Arduino connectors of the NUCLEO-F411RE; the male headers are fitted on the underside. A [PDF of the schematic](hardware/kicad/temperature_control_schematic.pdf) and the [bill of materials](hardware/kicad/bom.csv) are included.

![Schematic](docs/img/schematic.png)

<p align="center"><img src="docs/img/pcb_layout.png" alt="Copper layers and silkscreen" width="560"></p>

| Part | Value | Role |
|---|---|---|
| Q1 | IRLZ34N, TO-220 | low-side switch (55 V, 35 mΩ at V_GS = 10 V) |
| U1 | MIC4427YN, DIP-8 | gate driver, 5 V supply, TTL input |
| U2, U3 | AD623AN, DIP-8 | instrumentation amplifiers (thermistor, current) |
| D1 | 1N5819 | freewheeling diode across the heater |
| R9 | 0.05 Ω 1 % | current shunt |
| R1–R4 | 10 k, 10 k, 100 k, 4.7 k, 1 % | measuring bridge |
| R5, R7 | 100 k, 4.3 k, 1 % | gain resistors (G = 2, G = 24.3) |
| R13, R14 | 47 k, 10 k, 1 % | supply voltage divider |
| C1 | 100 µF 35 V | 15 V decoupling |
| J1, J2, J3 | screw terminals, 5.08 mm | 15 V supply, heater, NTC |

Design notes:

- All the analog outputs stay inside the ADC range and the AD623 limits, including when the NTC is open (output at 0 V) or shorted (output saturated). Both cases are caught by the firmware.
- The heater current loop (J1, J2, Q1, R9) is kept short on the left edge. The bottom layer is an almost unbroken ground plane under the analog part.
- Power traces are 1.2 mm wide (about 2.7 A for a 10 °C rise on 35 µm copper); signals use 0.4 mm. The design rules are 0.25 mm clearance and 0.3 mm for the power nets.
- The NTC tolerance (±10 % on R25) alone means up to about 2 K of error. A one-point calibration against a reference thermometer sets `NTC_T_OFFSET_C` in the firmware.

## Firmware

[`firmware/IPS_Asserv`](firmware/IPS_Asserv) is an STM32CubeIDE project. HAL is only used for the clock and SysTick; the peripherals are configured at register level.

| File | Content |
|---|---|
| [`Core/Src/main.c`](firmware/IPS_Asserv/Core/Src/main.c) | 84 MHz clock (HSI + PLL), 100 ms loop, watchdog, telemetry, status LED |
| [`Core/Src/board.c`](firmware/IPS_Asserv/Core/Src/board.c) | TIM3 PWM, ADC1, USART2 and LED drivers |
| [`Core/Src/control.c`](firmware/IPS_Asserv/Core/Src/control.c) | measurement conversions, PI controller, duty cycle, safety; plain C, no register access |
| [`Core/Inc/control.h`](firmware/IPS_Asserv/Core/Inc/control.h) | every constant, with its origin (schematic or notebook) |
| [`test/test_control.c`](firmware/IPS_Asserv/test/test_control.c) | host test: conversions, closed loop on the thermal model, faults |

| Pin | Arduino | Function |
|---|---|---|
| PB5 | D4 | TIM3_CH2, PWM 1 kHz to the gate driver |
| PB0 | A3 | ADC1_IN8, thermistor |
| PA0 | A0 | ADC1_IN0, heater current |
| PA1 | A1 | ADC1_IN1, supply voltage |
| PA2 | – | USART2_TX, ST-LINK virtual COM port, 115200 baud |
| PA5 | D13 | user LED LD2 |

Every 100 ms, the firmware averages 16 conversions per channel, runs the PI, and updates the duty cycle. Faults switch the heater off until the next reset: NTC open or shorted, temperature above 90 °C, supply above 18 V, or no current while the duty cycle is high (heater disconnected). If the 15 V supply is missing, heating pauses and the integrator holds its value. If the main loop stops, the independent watchdog resets the microcontroller, which also turns the heater off. The LD2 LED stays on while regulating, blinks slowly without the 15 V supply and blinks fast after a fault.

Once a second, a CSV line goes out on the virtual COM port, ready to be logged and plotted:

```
time_s,temp_c,setpoint_c,power_cmd_w,duty_pct,current_a,supply_v,r_heater_ohm,state
123.4,49.88,50.0,10.80,57.6,0.720,15.02,12.0,RUN
```

## Build and run

**Analysis** (Python 3.10 or later):

```bash
pip install -r requirements.txt
python scripts/make_figures.py                       # numbers for the firmware and docs/img figures
jupyter lab notebooks/thermal_model_and_pi.ipynb
```

**Firmware**: import `firmware/IPS_Asserv` into STM32CubeIDE (*File > Import > Existing Projects into Workspace*), build and flash. Without the IDE, the Makefile builds the same sources with the Arm GNU toolchain:

```bash
cd firmware/IPS_Asserv
make                 # build/IPS_Asserv.bin: copy it onto the NOD_F411RE drive to flash
make test            # host test of control.c (needs a host gcc)
```

The set point and the gains are in `Core/Inc/control.h`.

**Board**: open `hardware/kicad/temperature_control.kicad_pro` in KiCad 10 or later. Fabrication files can be exported from the PCB editor or with `kicad-cli pcb export gerbers` and `kicad-cli pcb export drill`.

## Repository layout

```
data/                  heating test (12 W) and NTC datasheet table, as CSV; original spreadsheet
docs/img/              figures and board renders
firmware/IPS_Asserv/   STM32CubeIDE project, Makefile, host test
hardware/kicad/        KiCad project, schematic PDF, bill of materials
notebooks/             thermistor, numerical solvers, model identification, PI design (French)
scripts/               the same analysis as a Python module, and the figure script
```

## What changed in the 2026 revision

| | 2024 version | 2026 revision |
|---|---|---|
| Power stage | N-MOSFET on the high side with its gate at 3.3 V: it could not switch the heater on | low-side IRLZ34N, gate driven at 5 V by a MIC4427 |
| Current sense | AD623 wired like an op-amp difference amplifier, gain ≈ 99: the output would saturate near 0.6 A | AD623 directly across a low-side shunt, G = 24.3, 2.3 A full scale |
| Thermistor bridge | gain ≈ 101, one resistor without a value, inputs outside the AD623 range | bridge sized for 0–100 °C within the AD623 limits, G = 2, ratiometric |
| Pins | schematic and firmware used different pins | one pin map, shared by the schematic and the firmware |
| Clock | timer settings assumed 84 MHz while the MCU ran at 16 MHz | PLL at 84 MHz, prescaler and baud rate computed from the bus clocks |
| Temperature | firmware polynomial in R/R25 fed with ohms; test data converted with a degree-9 polynomial, up to 3.9 K too high | Steinhart-Hart, error below 0.12 K |
| Thermal model | C = 23 J/K and G = 0.33 W/K, fitted on the wrong temperatures | C = 27.2 J/K, G = 0.378 W/K, plus a 6.3 s dead time |
| Controller | Kp = 10 W/K, unstable with the dead time; negative power allowed; no anti-windup; loop period not enforced | Kp = 2, Ki = 0.04, power limited to 0–15 W, anti-windup, fixed 100 ms period |
| Current reading | raw ADC counts used as amperes, division by zero with the heater off | averaged current, heater resistance estimated from it |
| Safety | none | open or shorted sensor, over-temperature, open heater, over-voltage, watchdog |
| Board CAD | Eagle | KiCad 10, ERC and DRC clean, schematic and PCB in sync |

## Possible improvements

- Build the board, then identify the model again with a step test logged through the telemetry. The 6.3 s dead time is estimated from only 16 points.
- Accept set point changes over the serial port instead of recompiling.
- Calibrate the NTC at two temperatures to correct both the offset and the slope.

## Team

ENIB, group C-1: Théo de Morais, Malo Follain, Tristan Roncin and Yonkeu Wandji.
