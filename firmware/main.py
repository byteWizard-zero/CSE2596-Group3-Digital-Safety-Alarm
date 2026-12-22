import shrike
import time

shrike.flash("safety_alarm.bin")
print("[SYSTEM] FPGA programmed! Safety Alarm active on F17, F18, F0 -> F1, F7.")

while True:
    time.sleep(1)