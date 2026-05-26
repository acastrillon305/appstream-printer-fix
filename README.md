# Default Printer Automation

PowerShell automation to detect a network printer and set it as the default printer at user logon.

## Problem
In virtual desktop or remote session environments, default printers may not persist or may load after user sign-in.

## Solution
This script waits for a target printer to become available, then automatically assigns it as the default printer.

## Stack
- PowerShell
- Windows Task Scheduler
- Windows Print APIs
- Endpoint Automation

## Skills Demonstrated
- Scripting
- Automation
- Windows administration
- Troubleshooting
- User environment optimization
