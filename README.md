# Traffic Light Controller

This project implements a traffic light controller using a finite state machine in Verilog.

## Design Overview

The traffic light controller manages two sets of lights:
- North-South (NS) lights
- East-West (EW) lights

Each set has three lights: Red, Yellow, and Green.

## States

The controller has four main states:
1. **NS_GREEN**: North-South lights show Green, East-West lights show Red
2. **NS_YELLOW**: North-South lights show Yellow, East-West lights show Red
3. **EW_GREEN**: East-West lights show Green, North-South lights show Red
4. **EW_YELLOW**: East-West lights show Yellow, North-South lights show Red

## Timing

The duration for each state is controlled by a timer:
- NS_GREEN_TIME: 5,000,000 clock cycles
- NS_YELLOW_TIME: 1,000,000 clock cycles
- EW_GREEN_TIME: 5,000,000 clock cycles
- EW_YELLOW_TIME: 1,000,000 clock cycles

## Light Encoding

Lights are encoded as 3-bit values (Red=bit[2], Yellow=bit[1], Green=bit[0]):
- 3'b001 = Green
- 3'b010 = Yellow
- 3'b100 = Red

## Files

- `traffic_light_controller.v`: Main traffic light controller module
- `traffic_light_tb.v`: Testbench for the controller