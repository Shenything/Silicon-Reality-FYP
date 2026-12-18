# Silicon Reality – Final Year Project

## Overview

Silicon Reality is a virtual reality (VR) educational application developed as part of my Final Year Project.

The project aims to provide an immersive learning environment where users can explore and interact with virtual representations of computer hardware. Rather than learning from static diagrams or textbooks, users can examine components in 3D, receive contextual information, and complete interactive tasks to reinforce their understanding.

The application is being developed using the Godot Engine with OpenXR support for standalone VR headsets. It allows users to use hand tracking rather than utilizing the controllers for a more immersive and real experience.

---

## Objectives

The primary objectives of this project are:

- Develop an immersive VR learning experience.
- Improve understanding of computer hardware through interaction.
- Create an intuitive and accessible user interface.
- Evaluate the effectiveness of VR as a learning tool.
- Simulation of temperature and airflow.

---

## Features

- Interactive VR environment
- 3D computer hardware models
- Airflow and Temperature simulation
- Object interaction and manipulation
- Guided learning scenarios
- Progress tracking
- User-friendly VR interface


---
## Blender MCP Sever Setup

A Blender MCP Server was utilized in the creation of assets for the project. These assets will be utilized for the PC building experience.

- MCP version 1.0.3 maintained by Blender Lab
- lab.blender.org extension repository (Added to blenders extension repository)
- Blender 5.3.1
- TCP Socket server on localhost:9876

### How the setup works

| Component  | What it is | 
| ------------- | ------------- |
| Claude  | The AI that decides what to do and calls the tools. Runs python in blender to create 3D models.  |
| Claude Desktop  | The link between blender and the computer. Hosts the blender connector.  |
| Blender Connector (MCP Server)  | Passes the tool call between Claude and Blender. Talks to the Blender add-on over the TCP Socket. |
| MCP add-on (in Blender)  | Receives commands and runs them with Blenders Python API (bpy)  |
| Local Socket  | Connector reaching Blender.  |
| Blender 5.3.1 | 3D application being controlled.  |

### Specs Utilized for the Blender MCP Server
- Cpu - Intel i7 10700k
- GPU - RTX 2070 Super 8GB VRAM Edition
- RAM - DDR4 32 GB 3200 MHZ 
- Operating System - Windows 11

The Blender MCP Server is hosted on a stronger machine as creating 3D assets requires more GPU power hence an RTX 2070 was used for creating the 3D Assets for Silicon Reality.
The Assets can be found in the PC_Builder_Assets folder along with 3D Renders in PNG format which are utilized for the component icons inside of the game.

Video Demonstration - https://www.youtube.com/watch?v=r964RGk6840


