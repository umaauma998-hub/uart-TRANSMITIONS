# UART Transmitter and Receiver using Verilog

## Overview

This project implements a **UART (Universal Asynchronous Receiver Transmitter)** using Verilog HDL.

The design contains both a UART Transmitter and UART Receiver for serial data communication.

The transmitter converts parallel data into a serial bit stream, while the receiver converts the serial bit stream back into parallel data.

## Features

- 8-bit UART communication
- UART Transmitter
- UART Receiver
- Start and stop bit support
- Configurable baud-rate parameter
- FSM-based design
- Complete testbench
- Simulation-ready
- Waveform verification

## UART Frame Format

Each transmitted frame contains:

```text
Idle | Start | 8 Data Bits | Stop | Idle
  1  |   0   |   Data      |  1   |  1
```

The data is transmitted **LSB first**.

## Parameters

| Parameter | Value |
|---|---:|
| Data Width | 8 bits |
| Clock Frequency | 10 MHz |
| Baud Rate | 1 Mbps |
| Data Format | 8-N-1 |

### 8-N-1

- 8 data bits
- No parity
- 1 stop bit

## Project Files

```text
UART-Verilog/
├── README.md
├── uart_tx.v
├── uart_rx.v
├── uart_tb.v
├── simulation_result.png
├── waveform.png
└── LICENSE
```

## UART Transmitter

The transmitter accepts an 8-bit parallel input and sends it serially.

```text
Parallel Data
     |
     v
+-----------+
| UART TX   |
+-----------+
     |
     v
Serial TX
```

## UART Receiver

The receiver accepts serial data and converts it into an 8-bit parallel output.

```text
Serial RX
    |
    v
+-----------+
| UART RX   |
+-----------+
    |
    v
Parallel Data
```

## Applications

- Microcontroller communication
- FPGA communication
- PC-to-FPGA communication
- Embedded systems
- Serial communication
- Debug interfaces

## Tools Used

- Verilog HDL
- ModelSim
- Vivado
- Icarus Verilog
- GTKWave

## Author

**Sravani C**

Electronics and Communication Engineering (ECE)