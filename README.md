# Embedded T-mini LiDAR Driver

## Overview

This project implements a low-level embedded C++ interface for the YDLIDAR T-mini Plus LiDAR sensor using direct Linux serial communication APIs.

The driver communicates directly with the LiDAR through UART/USB serial interfaces using:
- `termios`
- `unistd`
- `fcntl`

without relying on external SDKs or middleware.



## Embedded and Protocol Features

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

Intensity
```text
Intensity(i) = Si[1]
```
Distance Extraction
```text
Distance(i) = (Si[3] << 6) + (Si[2] >> 2)
```
Intermediate Angle
```text
Angle(i) = (diff(Angle) / (LSN - 1)) * (i - 1) + AngleFSA
```



Designed for autonomous mobile robotics, embedded perception systems, and low-level robotics software engineering applications.
