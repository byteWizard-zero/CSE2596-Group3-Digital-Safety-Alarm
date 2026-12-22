# Pin Constraints — Renesas ForgeFPGA SLG47910V (Vicharak Shrike-Lite)

> **Toolchain Note (ForgeFPGA vs. Xilinx XDC):**  
> Unlike Xilinx/AMD Vivado (which uses `.xdc` constraint files), the **Vicharak Shrike-Lite** uses a **Renesas ForgeFPGA (SLG47910V)** programmed through **Go Configure Software Hub / ForgeFPGA Workshop**. Physical pin assignments are stored natively inside the `<io-spec-tool>` XML section of `fpga_project/Group03_Safety_Alarm.ffpga`. For convenient evaluation, the exact XML block is extracted into `forgefpga_io_spec.xml` and tabulated in `forgefpga_io_constraints.csv` and below.

## Verified 7-Port GPIO Pin Assignment Record

| Verilog Port | Direction | Shrike-Lite Pin | ForgeFPGA Pad | ForgeFPGA IOB Record ID | External Circuit Connection |
| :--- | :---: | :---: | :---: | :---: | :--- |
| `sw1` | Input | **F17** | `GPIO17_IN` | `IOB_t[0:0]_xy[31:5]_in0` | Zone 1 Tactile Switch + 10 kΩ Pull-Down to GND |
| `sw2` | Input | **F18** | `GPIO18_IN` | `IOB_t[0:0]_xy[31:4]_in0` | Zone 2 Tactile Switch + 10 kΩ Pull-Down to GND |
| `sw3` | Input | **F0** | `GPIO0_IN` | `IOB_t[0:0]_xy[0:6]_in0` | Zone 3 Tactile Switch + 10 kΩ Pull-Down to GND |
| `led_safe` | Output | **F1** | `GPIO1_OUT` | `IOB_t[0:0]_xy[0:7]_out0` | 220 Ω Resistor → Green SAFE LED (+) → GND |
| `led_safe_en` | Output OE | **F1** | `GPIO1_OE` | `IOB_t[0:0]_xy[0:7]_out1` | Constant `1'b1` (Active-HIGH Output Buffer Enable) |
| `alarm_out` | Output | **F7** | `GPIO7_OUT` | `IOB_t[0:0]_xy[0:24]_out0` | 220 Ω → Red LED; 1 kΩ → BC547 NPN Base (Buzzer) |
| `alarm_out_en` | Output OE | **F7** | `GPIO7_OE` | `IOB_t[0:0]_xy[0:24]_out1` | Constant `1'b1` (Active-HIGH Output Buffer Enable) |

### Electrical Safety Notes
* **Logic Voltage:** Strictly 3.3 V CMOS across all inputs and outputs (`5 V` VBUS pin left unconnected).
* **Shared RP2040 Nets:** Shrike-Lite pins `F17` and `F18` internally connect to RP2040 `IO15` and `IO14`; leaving those MCU pins unconfigured in `firmware/main.py` prevents bus contention.
