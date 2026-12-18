# Azure Infrastructure & Application Troubleshooting Lab

## Overview

A hands-on Azure engineering project demonstrating structured
infrastructure, network and application troubleshooting.

## Architecture

```mermaid
flowchart TD
    A[Personal Workstation] --> B[Azure Public IP]
    B --> C[Network Security Group]
    C --> D[Ubuntu Virtual Machine]
    D --> E[Nginx Web Server]
```

## Technologies

- Microsoft Azure
- Ubuntu Server 24.04 LTS
- Nginx
- PowerShell
- Bash
- SSH and SCP
- Azure Virtual Network
- Network Security Groups
- Git and GitHub

## Infrastructure

| Component | Configuration |
|---|---|
| Region | Australia East |
| VM Size | Standard B1s |
| CPU | 1 vCPU |
| RAM | 1 GiB |
| OS | Ubuntu 24.04 LTS |
| Web Server | Nginx 1.24.0 |
| Authentication | SSH key-based |
| Network Security | Source IP restrictions |

## Scenario 1 - Application Failure

### Problem
The virtual machine was running, but Nginx was unavailable.

### Root Cause
The Nginx service was stopped.

### Resolution
Restarted the Nginx service without rebooting the VM.

### Result
HTTP 200 OK successfully restored.

## Scenario 2 - Network Failure

### Problem
Nginx was healthy internally but inaccessible externally.

### Root Cause
Inbound HTTP traffic was blocked by the Azure NSG.

### Resolution
Created an inbound port 80 rule restricted to an
authorized public IPv4 address using a /32 CIDR range.

### Result
External TCP connectivity and HTTP 200 OK verified.

## Troubleshooting Results

| Check | Application Failure | Network Failure |
|---|---|---|
| VM Running | Yes | Yes |
| Nginx Active | No | Yes |
| Internal HTTP | Failed | Passed |
| Root Cause | Stopped Service | NSG Restriction |
| Remediation | Start Service | Update NSG |
| Final HTTP Status | 200 OK | 200 OK |
| VM Reboot Required | No | No |

## Reusable Scripts

- [Linux Health Check](scripts/health-check.sh)
- [PowerShell Network Test](scripts/network-test.ps1)

Both scripts were tested against the deployed Azure VM.

## Security Practices

- SSH key-based authentication
- Source IP-restricted network access
- Isolated personal Azure environment
- Sensitive information excluded from source control
- Credential exclusions through .gitignore

## Key Takeaway

A running virtual machine does not necessarily mean a
working application, and a working application does not
necessarily mean an accessible application.

## Project Status

- Infrastructure deployment: Completed
- Application troubleshooting: Completed
- Network troubleshooting: Completed
- Diagnostic script testing: Completed
- Resource cleanup: Pending

## Author

Naveen Kumar

Personal cloud engineering portfolio project supporting
Microsoft Azure Administrator (AZ-104) preparation.

## Project Evidence

### Azure Infrastructure
![Azure VM Overview](screenshots/azure-overview.png)

### Network Security Configuration
![Azure NSG](screenshots/azure-network.png)

### Connectivity Testing and Recovery
![PowerShell Results](screenshots/powershell-results.png)
