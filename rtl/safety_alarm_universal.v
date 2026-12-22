// =============================================================================
// Project  : 3-Zone Digital Safety Alarm Using Universal Logic Gates (NAND/NOR)
// Course   : CSE 2596 — FPGA Programming for IoT (Section 25E1L1, Group 03)
// Platform : Vicharak Shrike-Lite FPGA (RP2040 + Renesas ForgeFPGA SLG47910V)
// Team     : Binodini Sahoo (25E119A71), Soumya Ranjan Jana (25E110A12, Leader),
//            Mrutyunjaya Dhal (25E104B77), Suren Kumar Behera (25E102B17)
// =============================================================================

(* top *) module safety_alarm_universal (
    (* iopad_external_pin *) input  wire sw1,          // Zone 1 sensor (F17 -> GPIO17_IN)
    (* iopad_external_pin *) input  wire sw2,          // Zone 2 sensor (F18 -> GPIO18_IN)
    (* iopad_external_pin *) input  wire sw3,          // Zone 3 sensor (F0  -> GPIO0_IN)
    (* iopad_external_pin *) output wire led_safe,     // Green LED: Safe (F1 -> GPIO1_OUT)
    (* iopad_external_pin *) output wire led_safe_en,  // Output Enable F1 (F1 -> GPIO1_OE)
    (* iopad_external_pin *) output wire alarm_out,    // Red LED + BC547 Buzzer (F7 -> GPIO7_OUT)
    (* iopad_external_pin *) output wire alarm_out_en  // Output Enable F7 (F7 -> GPIO7_OE)
);

    // Enable physical push-pull output drivers for F1 & F7 (Active-HIGH on SLG47910V)
    assign led_safe_en  = 1'b1;
    assign alarm_out_en = 1'b1;

    // Internal nets carrying NAND-inverted sensor signals
    wire n_sw1, n_sw2, n_sw3;

    // Stage 1: Universal NAND inverters -> NOT(X) = NAND(X, X)
    nand U_INV1 (n_sw1, sw1, sw1);
    nand U_INV2 (n_sw2, sw2, sw2);
    nand U_INV3 (n_sw3, sw3, sw3);

    // Stage 2: Universal NAND alarm logic -> ALARM = NAND(n_sw1, n_sw2, n_sw3) = sw1 | sw2 | sw3
    nand U_ALARM_NAND (alarm_out, n_sw1, n_sw2, n_sw3);

    // Stage 3: Universal NOR safe-state logic -> SAFE = NOR(sw1, sw2, sw3) = ~(sw1 | sw2 | sw3)
    nor  U_SAFE_NOR   (led_safe, sw1, sw2, sw3);

endmodule
