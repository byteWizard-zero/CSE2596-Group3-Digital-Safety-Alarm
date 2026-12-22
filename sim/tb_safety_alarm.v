// =============================================================================
// Testbench: Exhaustive 8-State Self-Checking Testbench for Group 03 Safety Alarm
// Window   : 0 ns to 80 ns (10 ns per input vector: 000 through 111)
// =============================================================================
`timescale 1ns / 1ps

module tb_safety_alarm;
    reg  sw1, sw2, sw3;
    wire led_safe, led_safe_en;
    wire alarm_out, alarm_out_en;
    integer i;
    reg exp_safe, exp_alarm;
    integer errors = 0;

    // Instantiate Device Under Test (DUT)
    safety_alarm_universal DUT (
        .sw1          (sw1),
        .sw2          (sw2),
        .sw3          (sw3),
        .led_safe     (led_safe),
        .led_safe_en  (led_safe_en),
        .alarm_out    (alarm_out),
        .alarm_out_en (alarm_out_en)
    );

    initial begin
        $dumpfile("safety_alarm.vcd");
        $dumpvars(0, tb_safety_alarm);

        $display("Time(ns) | sw1 sw2 sw3 | safe alarm | OE_s OE_a | Status");
        $display("---------+-------------+------------+-----------+-------");

        for (i = 0; i < 8; i = i + 1) begin
            {sw1, sw2, sw3} = i[2:0];
            #10;
            exp_safe  = ~(sw1 | sw2 | sw3);
            exp_alarm =  (sw1 | sw2 | sw3);

            if (led_safe !== exp_safe || alarm_out !== exp_alarm ||
                led_safe_en !== 1'b1  || alarm_out_en !== 1'b1) begin
                $display("%7t |  %b   %b   %b  |   %b    %b   |   %b    %b  | FAIL",
                         $time, sw1, sw2, sw3, led_safe, alarm_out, led_safe_en, alarm_out_en);
                errors = errors + 1;
            end else begin
                $display("%7t |  %b   %b   %b  |   %b    %b   |   %b    %b  | PASS",
                         $time, sw1, sw2, sw3, led_safe, alarm_out, led_safe_en, alarm_out_en);
            end
        end

        if (errors == 0)
            $display("VERIFICATION SUMMARY: ALL 8/8 STATES PASSED (0 ERRORS).");
        else
            $display("VERIFICATION SUMMARY: %0d ERROR(S) DETECTED.", errors);
        $finish;
    end
endmodule
