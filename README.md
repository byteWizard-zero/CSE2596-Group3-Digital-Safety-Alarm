# 3-Zone Digital Safety Alarm Using Universal Logic Gates (NAND & NOR)

![Platform](https://img.shields.io/badge/FPGA-Vicharak%20Shrike--Lite%20(SLG47910V)-0F766E?style=flat-square)
![HDL](https://img.shields.io/badge/HDL-Structural%20Verilog-1F4E79?style=flat-square)
![Course](https://img.shields.io/badge/Course-CSE%202596%20FPGA%20for%20IoT-17365D?style=flat-square)
![Status](https://img.shields.io/badge/Hardware%20Verification-8%2F8%20States%20PASS-16A34A?style=flat-square)

A deterministic, zero-clock **3-Zone Real-Time Digital Safety Alarm System** designed strictly using universal logic primitives (`nand` and `nor`) in structural Verilog HDL and physically deployed on the **Vicharak Shrike-Lite FPGA** (`Raspberry Pi RP2040` + `Renesas ForgeFPGA SLG47910V`).

---

## Video Demonstration

> **YouTube Demo Link:** `[INSERT YOUR UNLISTED YOUTUBE VIDEO LINK HERE]` *(Replace this placeholder with your 3–5 minute YouTube hardware demonstration URL before final submission.)*

---

## Team Information — Group 03 (Section 25E1L1)

| Role | Student Name | Registration No. | Key Responsibilities |
| :--- | :--- | :---: | :--- |
| **Member 1** | **Binodini Sahoo** | `25E119A71` | Problem Formulation, Truth Table, De Morgan Derivation & Architecture |
| **Member 2 (Project Leader)** | **Soumya Ranjan Jana** | `25E110A12` | Project Coordination, Structural Verilog RTL, ForgeFPGA Integration & Debugging |
| **Member 3** | **Mrutyunjaya Dhal** | `25E104B77` | GPIO Pin Mapping, Electrical Sizing, Breadboard Interfacing & Simulation |
| **Member 4** | **Suren Kumar Behera** | `25E102B17` | 8-State Physical Hardware Testing, Photographic Evidence & Documentation |

* **Course:** FPGA Programming for IoT (`CSE 2596`) — Academic Session `2026–27`
* **Faculty Mentors:** Dr. Biswaranjan Swain & Dr. Anindita Chakraborty
* **Institution:** Department of CSE (Internet of Things), ITER, Siksha ‘O’ Anusandhan (Deemed to be University)

---

## 1. Project Overview & Motivation

Safety-critical hazard monitoring across multiple independent zones (industrial enclosures, labs, server racks) demands instantaneous parallel evaluation without software polling latency or microcontroller firmware freeze risks. By implementing the alert decision network purely in combinational FPGA hardware using universal **NAND** and **NOR** gates, all three zone inputs (`sw1`, `sw2`, `sw3`) are evaluated concurrently in nanoseconds with strictly mutually exclusive outputs:

* **Safe State (`000`):** All zones clear $ightarrow$ **Green SAFE LED ON** (`F1`), Red LED & Active Buzzer **OFF** (`F7`).
* **Fault States (`001` – `111`):** Any 1, 2, or all 3 zones triggered $ightarrow$ Green LED **OFF**, **Red ALARM LED ON**, and **BC547-driven 3.3 V Active Buzzer ON**.

---

## 2. Digital Logic Design (Universal Gates & De Morgan's Theorem)

* **Safe Output (3-Input NOR):**
  $$Y_{	ext{safe}} = 	ext{led\_safe} = \overline{sw_1 + sw_2 + sw_3} = 	ext{NOR}(sw_1, sw_2, sw_3)$$
* **Alarm Output (De Morgan Universal NAND Realization):**
  $$Y_{	ext{alarm}} = sw_1 + sw_2 + sw_3 = \overline{\overline{sw_1} \cdot \overline{sw_2} \cdot \overline{sw_3}} = 	ext{NAND}(n\_sw_1, n\_sw_2, n\_sw_3)$$
  where each inverter is realized by tying both inputs of a 2-input NAND gate: `n_swX = NAND(swX, swX)`.

![Boolean Logic and Truth Table](diagrams/boolean_logic_and_truth_table.png)

### Gate-Level RTL Schematic
![Gate-Level Universal NAND/NOR Schematic](diagrams/gate_level_schematic.png)

---

## 3. System Architecture & Hardware Interfacing

### Functional Block Diagram
![System Block Diagram](diagrams/system_block_diagram.png)

### 3.3 V Breadboard Interface Schematic
![Hardware Circuit Schematic](diagrams/hardware_circuit_schematic.png)

### Verified 7-Port GPIO Pin Mapping (Vicharak Shrike-Lite)
> *Note on Constraints:* Renesas ForgeFPGA (`SLG47910V`) stores physical I/O bindings inside the `<io-spec-tool>` XML section of `fpga_project/Group03_Safety_Alarm.ffpga` (analogous to `.xdc` on Xilinx Vivado). Extracted constraint records are provided in [`constraints/`](constraints/).

| Verilog Signal | Direction | Shrike-Lite Pin | ForgeFPGA Pad | External Hardware Connection |
| :--- | :---: | :---: | :---: | :--- |
| `sw1` | Input | `F17` | `GPIO17_IN` | Zone 1 Tactile Switch + 10 kΩ Pull-Down to GND |
| `sw2` | Input | `F18` | `GPIO18_IN` | Zone 2 Tactile Switch + 10 kΩ Pull-Down to GND |
| `sw3` | Input | `F0` | `GPIO0_IN` | Zone 3 Tactile Switch + 10 kΩ Pull-Down to GND |
| `led_safe` | Output | `F1` | `GPIO1_OUT` | 220 Ω Resistor (~5.9 mA) → Green SAFE LED → GND |
| `led_safe_en` | Output OE | `F1` | `GPIO1_OE` | Constant `1'b1` (Active-HIGH Output Buffer Enable) |
| `alarm_out` | Output | `F7` | `GPIO7_OUT` | 220 Ω → Red LED; 1 kΩ (~2.6 mA) → BC547 Base (Buzzer) |
| `alarm_out_en` | Output OE | `F7` | `GPIO7_OE` | Constant `1'b1` (Active-HIGH Output Buffer Enable) |

### Bill of Materials (BOM)
* **1×** Vicharak Shrike-Lite FPGA Board (`RP2040` + `Renesas SLG47910V`)
* **3×** 12×12 mm 4-pin tactile pushbuttons (wired diagonally) + **3×** 10 kΩ pull-down resistors
* **2×** 5 mm LEDs (Green & Red) + **2×** 220 Ω current-limiting resistors
* **1×** BC547 NPN transistor (`C–B–E` flat face forward) + **1×** 1 kΩ base resistor + **1×** 3.3 V active buzzer
* **1×** 830-point solderless breadboard (bridged top GND & bottom 3.3 V rails) + jumper wires

---

## 4. Repository Structure

```text
CSE2596-Group3-Digital-Safety-Alarm/
├── README.md                                        # Project overview, diagrams & setup instructions
├── .gitignore                                       # Simulation / OS temp ignore rules
├── rtl/
│   └── safety_alarm_universal.v                     # Synthesizable 7-port NAND/NOR Verilog RTL with OE
├── sim/
│   ├── tb_safety_alarm.v                            # Exhaustive 8-state self-checking testbench (0–80 ns)
│   ├── Simulation_Verification_Table.md             # Full 8-state verification record
│   ├── Simulation_Waveforms.png                     # Actual GTKWave capture from ForgeFPGA Workshop
│   └── simulation_waveform_annotated.png            # Annotated 9-signal timing waveform
├── constraints/
│   ├── README.md                                    # ForgeFPGA I/O Planner pin constraint documentation
│   ├── forgefpga_io_constraints.csv                 # Machine-readable 7-port GPIO & IOB mapping table
│   └── forgefpga_io_spec.xml                        # Exact <io-spec-tool> XML from Group03_Safety_Alarm.ffpga
├── fpga_project/
│   ├── Group03_Safety_Alarm.ffpga                   # Renesas Go Configure / ForgeFPGA Workshop project
│   └── safety_alarm.bin                             # Compiled MCU bitstream (FPGA_bitstream_MCU.bin)
├── firmware/
│   └── main.py                                      # RP2040 MicroPython bitstream loader (shrike.flash)
├── diagrams/
│   ├── system_block_diagram.png                     # System-level functional block diagram
│   ├── gate_level_schematic.png                     # Universal NAND/NOR + OE gate schematic
│   ├── hardware_circuit_schematic.png               # 3.3 V breadboard & BC547 circuit schematic
│   ├── boolean_logic_and_truth_table.png            # De Morgan derivation & 8-state truth table visual
│   └── fpga_design_workflow.png                     # End-to-end 6-stage FPGA workflow
├── hardware_evidence/
│   ├── prototype_labeled_board.jpg                  # Labeled Vicharak Shrike-Lite prototype photo
│   ├── all_8_test_cases_grid.png                    # 4×2 collage of all 8 verified hardware states (TC1–TC8)
│   ├── breadboard_overview.jpg                      # Full 830-point breadboard assembly
│   ├── breadboard_closeup.jpg                       # Close-up of switches, pull-downs, LEDs & buzzer
│   ├── bc547_led_buzzer_closeup.jpg                 # Close-up of BC547 NPN driver stage
│   ├── shrike_lite_pin_header.jpg                   # Close-up of F17/F18/F0/F1/F7 pin headers
│   ├── forgefpga_workshop_log.png                   # ForgeFPGA Workshop synthesis & PnR diagnostic log
│   └── test_cases/                                  # Individual high-res photos for TC1 (000) – TC8 (111)
└── docs/
    ├── CSE2596_Group3_Final_Project_Report.docx     # Complete print-ready Final Project Report
    ├── Group3_Digital_Safety_Alarm_Presentation.pptx# Complete 13-slide Presentation Deck
    └── Group3_Presentation_Script.pdf               # Concise 13-slide Speaker Script & Viva Q&A
```

---

## 5. Implementation & Deployment Procedure

![FPGA Design Workflow](diagrams/fpga_design_workflow.png)

### A. Simulate Locally (Icarus Verilog + GTKWave)
```bash
iverilog -o sim.vvp rtl/safety_alarm_universal.v sim/tb_safety_alarm.v
vvp sim.vvp
gtkwave safety_alarm.vcd
```

### B. Synthesize & Build Bitstream (Renesas ForgeFPGA Workshop)
1. Open `fpga_project/Group03_Safety_Alarm.ffpga` in **Renesas Go Configure Software Hub (ForgeFPGA Workshop)**.
2. Verify `rtl/safety_alarm_universal.v` is set as `(* top *)` and run **Synthesize** (0 errors, 0 warnings).
3. Verify all 7 pad assignments (`F17`, `F18`, `F0`, `F1` + `OE`, `F7` + `OE`) in **I/O Planner** and run **Place & Route + Generate Bitstream**.
4. Copy the generated `FPGA_bitstream_MCU.bin` and rename it to `safety_alarm.bin`.

### C. Flash to Vicharak Shrike-Lite (Thonny IDE)
1. Connect the Vicharak Shrike-Lite via USB-C and select **MicroPython (Raspberry Pi Pico / RP2040)** in Thonny IDE.
2. Upload `fpga_project/safety_alarm.bin` and `firmware/main.py` to the root filesystem of the RP2040.
3. Run `main.py` (which invokes `shrike.flash("safety_alarm.bin")`). The Green SAFE LED (`F1`) illuminates immediately in state `000`.

---

## 6. Simulation & Hardware Verification Evidence

### Pre-Synthesis Simulation Waveforms (`0 ns – 80 ns`, 8/8 PASS)
![GTKWave Simulation Capture](sim/Simulation_Waveforms.png)

*Full verification log and waveform notes:* [`sim/Simulation_Verification_Table.md`](sim/Simulation_Verification_Table.md)

### Assembled Hardware Prototype
![Labeled Shrike-Lite Prototype](hardware_evidence/prototype_labeled_board.jpg)

### Exhaustive 8-State Hardware Verification (`TC1` – `TC8`: 100% Match)
![All 8 Hardware Test Cases](hardware_evidence/all_8_test_cases_grid.png)

Individual full-resolution photos for every state (`TC1_000` through `TC8_111`) are stored in [`hardware_evidence/test_cases/`](hardware_evidence/test_cases/).

### Key Engineering Fixes Verified During Bring-Up
1. **ForgeFPGA Output-Enable Pads:** Added active-HIGH `led_safe_en = 1'b1` (`GPIO1_OE`) and `alarm_out_en = 1'b1` (`GPIO7_OE`) so `F1` and `F7` drive crisp `3.3 V / 0 V` push-pull levels instead of floating in high-impedance.
2. **Duplicate PnR Pin Constraint:** Cleared legacy `sw1` entry in I/O Planner to achieve clean 0-error Place & Route.
3. **Breadboard & Transistor Bring-Up:** Bridged split top GND and bottom 3.3 V bus rails, wired 4-pin tactile switches across diagonal contacts, and verified BC547 `C–B–E` flat-face orientation with a `1 kΩ` base resistor.

---

## 7. Future Enhancements
* **Sequential Alarm Latching:** Add an SR flip-flop + manual Reset button so brief transient faults remain latched until acknowledged.
* **Real IoT Sensors:** Replace tactile switches with 3.3 V digital smoke (`MQ-2`), PIR motion, flame, or magnetic door-reed sensors.
* **Zone Identification & Telemetry:** Drive a 7-segment display showing the exact faulted zone (`1`/`2`/`3`) and leverage the onboard RP2040 for serial/MQTT logging.

---

*Submitted for CSE 2596: FPGA Programming for IoT — ITER, Siksha ‘O’ Anusandhan (Deemed to be University), 2026–27.*
