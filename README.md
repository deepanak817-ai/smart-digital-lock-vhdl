# Smart Digital Lock System using VHDL

## Aim
To design and simulate a 4-digit smart digital lock using a Finite State Machine (FSM) in VHDL.

## Features
- 4-digit password (1-2-3-4)
- Wrong attempt counter (alarm after 3 wrong attempts)
- Master reset
- Unlock and alarm outputs

## FSM States
 IDLE -> D1 -> D2 -> D3 -> UNLOCKED

Wrong attempts -> ALARM_ST (after 3 wrong attempts)

## Inputs / Outputs
Inputs: clk, reset, master_reset, key_valid, key_in[3:0]
Outputs: unlock, alarm

## Tools
- Language: VHDL
- Simulator: GHDL 5.1.1 (EDA Playground)
- Waveform: EPWave

## Simulation Results
- Correct password 1-2-3-4: unlock = 1
- Master reset: lock returns to IDLE
- 3 wrong attempts: alarm = 1

![Waveform](waveform.png)

## Files
- design.vhd: Digital lock FSM
- testbench.vhd: Testbench

## Author
Deepana K
