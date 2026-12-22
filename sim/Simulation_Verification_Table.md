# Simulation Verification Record — Group 3

* **Course:** FPGA Programming for IoT (CSE 2596)
* **Section & Group:** Section 25E1L1 — Group 3
* **Project Title:** Digital Safety Alarm Using Universal Logic Gates
* **Top-Level Module:** `safety_alarm_universal` (`safety_alarm_universal.v`)
* **Testbench Module:** `tb_safety_alarm` (`tb_safety_alarm.v`)
* **Simulation Tools:** ForgeFPGA Workshop (Icarus Verilog + GTKWave)
* **Waveform Evidence:** `Simulation_Waveforms.png` (`0 ns` to `80 ns` window)

---

## 1. Expected vs. Simulated Output Verification Table

| Test Case (`i`) | Time Interval | `sw1` (Zone 1) | `sw2` (Zone 2) | `sw3` (Zone 3) | Expected `led_safe` (NOR) | Simulated `led_safe` | Expected `alarm_out` (NAND) | Simulated `alarm_out` | Status |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **0** | `0 ns – 10 ns` | `0` | `0` | `0` | `1` | `1` | `0` | `0` | **PASS** |
| **1** | `10 ns – 20 ns` | `0` | `0` | `1` | `0` | `0` | `1` | `1` | **PASS** |
| **2** | `20 ns – 30 ns` | `0` | `1` | `0` | `0` | `0` | `1` | `1` | **PASS** |
| **3** | `30 ns – 40 ns` | `0` | `1` | `1` | `0` | `0` | `1` | `1` | **PASS** |
| **4** | `40 ns – 50 ns` | `1` | `0` | `0` | `0` | `0` | `1` | `1` | **PASS** |
| **5** | `50 ns – 60 ns` | `1` | `0` | `1` | `0` | `0` | `1` | `1` | **PASS** |
| **6** | `60 ns – 70 ns` | `1` | `1` | `0` | `0` | `0` | `1` | `1` | **PASS** |
| **7** | `70 ns – 80 ns` | `1` | `1` | `1` | `0` | `0` | `1` | `1` | **PASS** |

---

## 2. RTL & Simulation Corrections Log (Stage 6.1)

1. **Separated Testbench from Synthesis Sources:** Initially, `tb_safety_alarm.v` was placed inside the main synthesis source list, causing a synthesis error on `$finish`. Moving `tb_safety_alarm.v` exclusively into the `Testbenches` folder and adding `(* top *)` to `safety_alarm_universal` resolved the error cleanly.
2. **Consolidated Alarm Output Port:** Updated `safety_alarm_universal` from 6 ports to 5 ports (`sw1`, `sw2`, `sw3`, `led_safe`, `alarm_out`) so `alarm_out` drives both the Red Alarm LED and the active buzzer transistor circuit from pin `F7`, matching the pre-soldered FPGA GPIO pins on the Vicharak Shrike-Lite header.
3. **Waveform VCD Dump & Time Scale:** Added `$dumpfile` and `$dumpvars` to `tb_safety_alarm.v` and zoomed the GTKWave timeline to `0 ns – 80 ns` to inspect all 8 binary input states clearly.

---

## 3. Checkpoint 3 Verification Result

* **Result:** All 8 input combinations (`000` through `111`) match the universal-gate (NAND/NOR) truth table with zero errors or glitches. Approved to proceed to FPGA pin assignment and bitstream generation.