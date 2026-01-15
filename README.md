# PLC Clean Code Templates 🧱

Professional-grade Structured Text (ST) templates for modern industrial automation, following IEC 61131-3 and PLCopen guidelines.

## Contents
- **`ST/`**: Source code in Structured Text.
  - `StateMachine.st`: robust CASE-based state machine.
  - `AnalogScaling.st`: FB for linear scaling with clamping.
  - `AlarmHandler.st`: Centralized alarm management pattern.
- **`docs/`**: Best practices and naming conventions.

## Why Clean Code in PLCs?
Maintenance accounts for 40-80% of the lifecycle cost of industrial software. Standardizing your code:
1.  Reduces downtime (faster troubleshooting).
2.  Empowers junior technicians to understand complex logic.
3.  Makes code platform-independent (easy to port between CODESYS, TIA Portal, TwinCAT).
