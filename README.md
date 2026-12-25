# Digital Password-Based Access Control System

## Overview

The **Digital Password-Based Access Control System** is a digital security system designed using Verilog HDL. It verifies a four-digit password and controls access based on whether the entered password matches the predefined password.

The system uses a Finite State Machine (FSM), password comparison logic, an attempt counter, and a lockout timer to manage access.

This project is developed using **Verilog HDL** and **Xilinx Vivado**, with simulation as the primary method of verification.

## Features

- Four-digit decimal password verification.
- Default password: `1234`.
- Password comparison using combinational logic.
- Validation of decimal digits using BCD representation.
- Error indication for incorrect passwords.
- Counter to track incorrect attempts.
- Automatic lockout after three consecutive incorrect attempts.
- Temporary lockout using a clock-based counter.
- Automatic reset of the attempt counter after successful authentication or lockout completion.
- FSM-based control of the complete system.

## Design Specifications

| Parameter | Description |
|---|---|
| Password length | 4 digits |
| Password width | 16 bits |
| Default password | `16'h1234` |
| Maximum incorrect attempts | 3 |
| Password representation | BCD-style, 4 bits per digit |
| Lockout mechanism | Clock-based counter |
| Design language | Verilog HDL |
| Simulation tool | Xilinx Vivado |

## Password Representation

Each decimal digit is represented using 4 bits.

For example:

| Decimal digit | 4-bit representation |
|---|---|
| 1 | 0001 |
| 2 | 0010 |
| 3 | 0011 |
| 4 | 0100 |

Therefore, the password `1234` is represented as:

`16'h1234`

The design checks that every four-bit digit is a valid decimal digit (0–9).

## FSM Operation

The system uses the following states:

| State | Function |
|---|---|
| IDLE | Initializes the access sequence |
| INPUT | Waits for password submission |
| CHECK | Compares the entered password |
| UNLOCK | Generates a successful access indication |
| LOCKOUT | Prevents further attempts temporarily |

The ERROR state is represented by the error output during password verification.

### Working Sequence

1. The system waits for a password submission.
2. The entered password is stored in a 16-bit register.
3. The comparator checks the entered password against the predefined password.
4. If the password is correct, the unlock output is activated and the attempt counter is cleared.
5. If the password is incorrect, the error output is activated and the attempt counter increments.
6. After three incorrect attempts, the system enters lockout.
7. The lockout timer counts the configured number of clock cycles.
8. After the lockout period, the system allows password entry again.

## Project Structure

```text
Digital-Password-Access-Control-System/
│
├── password_register.v
├── password_comparator.v
├── attempt_counter.v
├── lockout_timer.v
├── fsm_controller.v
├── top_module.v
├── tb_password_system.v
└── README.md
```

The complete RTL design is implemented in a single Verilog file.

## Simulation

The project can be simulated using Xilinx Vivado.

### Steps

1. Open Xilinx Vivado.
2. Create a new RTL project.
3. Add `password_access_system.v` as a Design Source.
4. Create a Verilog testbench as a Simulation Source.
5. Set the testbench as the simulation top module.
6. Run Behavioral Simulation.
7. Observe the `unlock`, `error`, `locked`, and `attempts` signals in the waveform.

### Suggested Test Cases

| Test case | Input | Expected behavior |
|---|---|---|
| 1 | `16'h1234` | Access granted |
| 2 | `16'h5678` | Error indication, attempts = 1 |
| 3 | `16'h1111` | Error indication, attempts = 2 |
| 4 | `16'h2222` | Lockout activated |
| 5 | Wait for lockout completion | System accepts new attempts |
| 6 | `16'h1234` after lockout | Access granted |

For faster simulation, the `LOCK_TIME` parameter can be reduced.

## Limitations

- Password entry is currently provided as a 16-bit input rather than through a physical keypad.
- The password is predefined and is not yet user-programmable.
- The lockout duration is determined by the configured clock-cycle count.
- The current implementation is simulation-oriented and has not yet been verified on physical FPGA hardware.

## Future Improvements

- Interface with a 4x4 matrix keypad.
- Add programmable password functionality.
- Add an LCD or seven-segment display.
- Implement a buzzer or LED indication for access status.
- Add password-change functionality.
- Implement FPGA hardware testing.

## Learning Outcomes

Through this project, the following digital design concepts are explored:

- Verilog HDL programming.
- Finite State Machine design.
- Sequential and combinational logic.
- Register-based data storage.
- Digital comparators.
- Counters and timer implementation.
- Parameterized Verilog modules and simulation.

## Tools Used

- Verilog HDL
- Xilinx Vivado
- FPGA-oriented RTL design and simulation

---

**Project:** Digital Password-Based Access Control System  
**Domain:** Digital Electronics | RTL Design | FPGA Design  
**Language:** Verilog HDL