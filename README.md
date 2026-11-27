# Temperature Control of a Heating Resistor – STM32 and NTC Thermistor

*[Version française](README.fr.md)*

Closed-loop temperature control of a 15 W heating resistor. A thermistor measures the temperature, an **STM32 NUCLEO-F411RE** runs a **PI controller**, and a MOSFET driven by PWM sets the heating power. The project covers the whole chain: thermal modelling, identification from measurements, controller design, a custom board and the firmware. ENIB IPS project (instrumentation and signal processing), spring 2024, group C-1.

![Model identification and PI loop](docs/img/model_and_pi.png)

## Approach

1. **Thermistor characteristic**: the EPCOS B57045K473K (47 kΩ NTC) resistance table from the datasheet is fitted with a polynomial, so the firmware can turn a resistance into a temperature (`scripts/fit_thermistor_curve.py`, `scripts/find_temperature.py`).
2. **Thermal model**: a first-order energy balance, P·Cp·dT/dt = Pe − hc·(T − T0). A heating test at 12 W (`data/`) gives **P·Cp ≈ 23 J/K** and **hc ≈ 0.33 W/K**, so a time constant of about 70 s (`scripts/fit_heating_curve.py`, `notebooks/thermal_model_and_pi.ipynb`).
3. **Controller design**: the notebook solves the model with Euler and RK2 schemes, builds the transfer function, plots the Nichols chart and simulates the closed loop with a PI controller and a power limit.
4. **Firmware** (`firmware/IPS_Asserv`), written at register level on the STM32F411:
   - TIM2 channel 1 (PA0) drives the MOSFET with PWM.
   - ADC1 reads the thermistor bridge voltage and the shunt current.
   - The bridge voltage is converted to a resistance (R1 = R3 = R4 = 47 kΩ, 3.3 V), then to a temperature with the fitted polynomial.
   - PI controller (Kp = 10, Ki = 0.01) with a 60 °C set point and the heating power limited to 15 W. The duty cycle comes from the requested power and the measured current.
5. **Board** (`hardware/eagle`): a shield that plugs onto the Nucleo board, with two AD623 instrumentation amplifiers (thermistor bridge and current shunt), an IRLZ34N logic-level MOSFET, a 0.05 Ω shunt and terminal blocks for the 15 V supply, the heating resistor and the thermistor.

The figure above shows the model against the measured heating curve, and the firmware's PI loop simulated on that model.

## Repository layout

```
firmware/IPS_Asserv/     STM32CubeIDE project (NUCLEO-F411RE)
notebooks/               thermal model, numerical solvers, PI design and simulation
scripts/                 thermistor and heating-curve fits, figure above
data/                    heating test: time, thermistor resistance
hardware/eagle/          schematic (.sch) and board (.brd), Eagle format
docs/img/                figures
```

## Build and run

- **Firmware**: import `firmware/IPS_Asserv` into STM32CubeIDE (*File > Import > Existing Projects into Workspace*), build and flash the NUCLEO-F411RE.
- **Board**: open the Eagle files in Eagle / Fusion Electronics, or import them into KiCad, which reads Eagle projects.
- **Figure**:
  ```bash
  pip install numpy matplotlib
  python scripts/plot_model_and_pi.py docs/img/model_and_pi.png
  ```

## Possible improvements

- The timer set-up assumes an 84 MHz APB1 clock, but `SystemClock_Config` keeps the 16 MHz internal oscillator without the PLL, so the PWM runs slower than the 1 kHz requested. Enabling the PLL, or computing the prescaler from `HAL_RCC_GetPCLK1Freq()`, would fix it.
- The PI integral assumes a 0.1 s period, but the main loop has no delay. Running the controller from a timer interrupt would make the sampling period match.
- The current measurement uses raw ADC counts, and only PA1 is configured as an analog input.
- An anti-windup on the integral term would remove the small overshoot visible in the simulation.

## Team

Group C-1, ENIB: Théo de Morais, Malo Follain, Tristan Roncin and Yonkeu Wandji.
