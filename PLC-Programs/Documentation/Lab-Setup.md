# Lab Setup – OpenPLC and SCADAbr

## 1. Virtual Machine

- Hypervisor: Oracle VirtualBox
- Operating System: Ubuntu Server 24.04.5 LTS
- Network: NAT
- SSH Access: Configured using VirtualBox port forwarding

## 2. OpenPLC Runtime

- Version: OpenPLC Runtime v3
- Installation directory: `/home/subho/OpenPLC_v3`
- Web interface: Port 8080 inside Ubuntu
- Modbus TCP: Port 502
- Programming language: Structured Text

## 3. SCADAbr

- Version: SCADAbr 1.2
- Application server: Apache Tomcat 9
- Host access port: 8082
- Communication protocol: Modbus TCP

## 4. Communication Configuration

SCADAbr communicates with OpenPLC using:

- Host: `127.0.0.1`
- Port: `502`
- Protocol: Modbus TCP
- Slave ID: 1

## 5. Motor Control Testing

The motor control simulation was tested with:

- Start command: Motor output ON.
- Start command reset: Motor remains ON.
- Stop command: Motor output OFF.
- Stop priority: Stop overrides Start.

## 6. Safety Note

This is a virtual educational simulation. It does not represent a commissioned industrial installation or a safety-rated motor control system.
