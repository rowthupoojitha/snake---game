# Snake Game in Verilog

## Overview

This project implements a simple Snake Game using Verilog HDL.
The game controller manages snake movement, food generation, collision
detection, score counting, and game-over conditions.

The design is intended for FPGA/RTL learning and can be extended to
drive a VGA, LED matrix, or other display interface.

## Features

- Verilog HDL implementation
- Four-direction snake movement
- Food generation
- Food collision detection
- Snake length control
- Score counter
- Boundary collision detection
- Self-collision detection
- Game-over indication
- Testbench verification
- Simulation waveform

## Controls

| Input | Function |
|-------|----------|
| `up` | Move snake upward |
| `down` | Move snake downward |
| `left` | Move snake left |
| `right` | Move snake right |
| `reset` | Reset the game |

## Outputs

| Output | Description |
|--------|-------------|
| `snake_x` | Snake X position |
| `snake_y` | Snake Y position |
| `food_x` | Food X position |
| `food_y` | Food Y position |
| `score` | Current score |
| `game_over` | Indicates game over |

## Game Logic

The snake moves in the selected direction on every clock cycle.

The game ends when:

1. The snake hits a boundary.
2. The snake collides with itself.

When the snake reaches the food, the score increases and a new food
position is generated.

## Tools Used

- Verilog HDL
- ModelSim / Vivado / Icarus Verilog
- GTKWave

## Project Files

- `snake_game.v` - Snake game RTL design
- `snake_game_tb.v` - Testbench
- `simulation/waveform.png` - Simulation waveform
- `simulation/output.log` - Simulation output

## Simulation

The testbench verifies snake movement, food collision, score generation,
and game-over functionality.
