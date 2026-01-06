# FIFO SystemVerilog Design & Verification

## What is this?
This is a project I built to learn how to design and verify hardware using **SystemVerilog**. It's more than just a simple FIFO; it includes a modular testbench using **Object-Oriented Programming (OOP)**, which is the standard in the industry right now.

I started with a Synchronous FIFO, then built a verification environment to make sure it actually works.

## Project Structure
- **Design:** A parameterized Synchronous FIFO (you can change the depth and width easily).
- **Verification Environment:** - **Transaction:** Defines the data packets.
  - **Generator:** Creates random test cases.
  - **Driver:** Sends data to the FIFO.
  - **Monitor:** Watches the output.
  - **Scoreboard:** Checks if the data coming out is exactly what we put in (Golden Model).

## Key Things I Learned:
- How to use **Interfaces** to keep the code clean.
- Communicating between classes using **Mailboxes**.
- Handling **Clocking Blocks** to avoid timing issues in simulation.
- Debugging data mismatches (handling the 1-cycle read latency).

## How to use it:
I used **Xilinx Vivado** for this. Just add the `.sv` files to your project, set `tb_top.sv` as the top module for simulation, and hit "Run". You should see the Scoreboard logs in the Tcl Console!
