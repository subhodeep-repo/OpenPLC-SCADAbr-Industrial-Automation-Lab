# SCADAbr Configuration Notes

## 1. Data Source

- Data source name: OpenPLC
- Data source type: Modbus TCP
- Host: 127.0.0.1
- Port: 502
- Transport: TCP

## 2. Configured Data Points

| Point Name | Modbus Register | Offset | Data Type |
|---|---|---:|---|
| Motor_Output | Coil Status | 0 | Binary |
| Start_PB | Coil Status | 1 | Binary |
| Stop_PB | Coil Status | 2 | Binary |
| Test_Coil | Coil Status | 0 | Binary |
| Test_Value | Holding Register | 1024 | Numeric |

## 3. HMI Design

Created a Motor Control Panel containing:

- START MOTOR command button
- STOP MOTOR command button
- Motor status indicator
- Motor status display

## 4. Functional Verification

- Start command successfully activated Motor_Output.
- Resetting Start_PB did not switch off the motor output.
- Stop command switched off Motor_Output.
- Stop-priority logic was verified.

## 5. Communication

SCADAbr communicates with OpenPLC through Modbus TCP.

All tests were performed in a virtual laboratory environment.
