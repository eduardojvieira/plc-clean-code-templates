# Naming Conventions for PLC Programming

Based on PLCopen and common industrial standards (Siemens, Beckhoff).

## Variables (Prefixes)
Use lower-case prefixes to denote data type:

| Prefix | Data Type | Example |
| :--- | :--- | :--- |
| **x** | BOOL | `xMotorRunning` |
| **i** | INT / DINT | `iCycleCount` |
| **r** | REAL (Float) | `rActualTemp` |
| **s** | STRING | `sDeviceName` |
| **t** | TIME | `tDelayStart` |
| **arr** | ARRAY | `arrDataLog` |

## Constants
Use ALL_CAPS with underscores:
`MODBUS_PORT_DEFAULT : UINT := 502;`

## Function Blocks & Functions
Use PascalCase:
`FB_AnalogInputHandler`
`FC_CalculateFlow`
