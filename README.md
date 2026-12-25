# 4-Way Traffic Light Controller (Verilog)

A traffic light controller for a four-road junction (North, West, East, South), written in Verilog as a Moore finite state machine and intended for simulation in ModelSim. Only one road has a green or yellow light at a time, while the other three stay red.

## Features

- 8-state Moore FSM
- Three-block coding style: state register, next state logic and output logic
- 4-bit timer for green and yellow durations
- Asynchronous, active-low reset
- Testbench included

## Ports

| Signal | Direction | Width | Description |
|---|---|---|---|
| `clk` | input | 1 | System clock |
| `rst` | input | 1 | Resets the controller to North green |
| `North`, `West`, `East`, `South` | output | 3 | Light signal for each road |

Light encoding: `001` = Green, `010` = Yellow, `100` = Red

## State Sequence

| State | North | West | East | South | Clock cycles |
|---|---|---|---|---|---|
| N | Green | Red | Red | Red | 16 |
| NY | Yellow | Red | Red | Red | 4 |
| W | Red | Green | Red | Red | 16 |
| WY | Red | Yellow | Red | Red | 4 |
| E | Red | Red | Green | Red | 16 |
| EY | Red | Red | Yellow | Red | 4 |
| S | Red | Red | Red | Green | 16 |
| SY | Red | Red | Red | Yellow | 4 |

After `SY` the controller returns to `N`. One full round takes 80 clock cycles.

## Files

- `traffic_light_controller_fsm.v`: design module
- `traffic_light_controller_tb.v`: testbench (10 ns clock, includes a reset during operation)

## How to Simulate (ModelSim)

```tcl
vlib work
vlog traffic_light_controller_fsm.v trafficlight_controller_tb.v
vsim -voptargs=+acc work.trafficlight_controller_tb
add wave *
run -all
```

## Future Improvements

- Clock divider to run on an FPGA board with visible timing
- Sensor-based green duration
- Pedestrian crossing signals
- Priority for emergency vehicles
