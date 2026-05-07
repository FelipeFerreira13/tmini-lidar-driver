# Embedded T-mini LiDAR Driver

## Overview

This project implements a low-level embedded C++ interface for the YDLIDAR T-mini Plus LiDAR sensor using direct Linux serial communication APIs.

The driver communicates directly with the LiDAR through UART/USB serial interfaces using:
- `termios`
- `unistd`
- `fcntl`

without relying on external SDKs or middleware.



## Embedded and Protocol Features

### Linux Low-Level Serial Communication
- Raw UART communication using POSIX/Linux APIs
- Manual serial port configuration using:
  - `termios`
  - `unistd`
  - `fcntl`
- Direct byte-level serial communication
- Embedded-oriented binary-safe packet parsing
- Real-time sensor data acquisition

---

## T-mini Plus Packet Structure

Implementation based directly on the **YDLIDAR T-mini Plus Development Manual**.

### Scan Packet Format

| Field | Size | Description |
|---|---|---|
| PH | 2 Bytes | Packet Header (`0x55AA`) |
| CT | 1 Byte | Packet Type & Scan Frequency |
| LSN | 1 Byte | Number of Sample Points |
| FSA | 2 Bytes | First Sample Angle |
| LSA | 2 Bytes | Last Sample Angle |
| CS | 2 Bytes | XOR Checksum |
| Si | 3 Bytes | Sample Node |

---

## Sample Node Structure (`Si`)

Each sample point contains 3 bytes:

| Byte | Description |
|---|---|
| Si[1] | Intensity |
| Si[2] | Distance Low Bits + Interference Flag |
| Si[3] | Distance High Bits |

### Intensity Extraction

```text
Intensity(i) = Si[1]



Designed for autonomous mobile robotics, embedded perception systems, and low-level robotics software engineering applications.