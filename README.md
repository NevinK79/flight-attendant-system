# Flight Attendant Call System

A 2-state finite state machine (FSM) implemented in behavioral Verilog on the Digilent Basys3 FPGA board.

## Specification
- Pressing **Call** turns the light on and keeps it on, even after the button is released
- Pressing **Cancel** turns the light off

## State Table

| Call | Cancel | Q (current state) | D (next state) |
|:---:|:---:|:---:|:---:|
| 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 |
| 0 | 1 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 0 | 1 |
| 1 | 0 | 1 | 1 |
| 1 | 1 | 0 | 1 |
| 1 | 1 | 1 | 1 |

*Q = `light_state`, D = `next_state`. Cancel takes priority only when Call is not simultaneously forcing the state; per the table, Call=1 dominates when both are asserted.*

## Design
- 1-bit state register (`light_state`) with combinational next-state logic
- Two implementations:
  - **Behavioral (case-statement)** — next state computed via `case` on `{call_button, cancel_button, light_state}`
  - **Dataflow** — next state expressed as a minimized Boolean equation derived from a K-map of the table above
- Clocked by the board's onboard 100 MHz oscillator (pin W5)

## I/O Mapping

| Signal | Basys3 Pin |
|---|---|
| Clock | W5 |
| Call button | W19 |
| Cancel button | T17 |
| Light (LED) | U16 |

## Verification
1. Behavioral simulation using the provided testbench, inspecting the waveform to confirm state transitions match the table above
2. Synthesis → implementation → bitstream generation → programmed onto the Basys3 board
