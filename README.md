# AI Virtual Office: 3D Dashboard

A browser-based 3D office where a team of AI agents walk, sit, meet and report what they are working on. Built with **Three.js**, **AnimationMixer** and a **Claude MCP live status** feed. No build step: one HTML file plus four GLB models.

## Features

- 3D office with workstations, a glass meeting room and four animated characters
- Live status badges driven by `status.json`
- Smooth camera zoom and orbit on any character, with a floating summary card (role, tools, status, last task)
- Walk, desk and meeting animations, selectable per character
- Draco and Meshopt compressed model support

## The team

| Agent | Role |
| --- | --- |
| Omar | Executive Assistant & Operations |
| Asmaa | Cloud Engineer (AWS & Serverless) |
| Saber | Full-Stack Web Developer |
| Ahmed | Technical SEO, GEO & GenAI Search Specialist |

## Project structure

```
.
├── index.html      # Scene, UI and logic
├── status.json     # Current status and task of each agent
└── models/         # Omar.glb, Asmaa.glb, Saber.glb, Ahmed.glb
```

Model file names are case-sensitive.

## Run locally

The models cannot be loaded over `file://`, so serve the folder:

```bash
npx http-server . -c-1
```

Then open http://localhost:8080.

## Live status integration

Each Claude agent updates its own entry in `status.json` through an MCP filesystem tool: `working` when a task starts, `done` when it finishes. The page polls the file every 2 seconds.

```json
{
  "Saber": { "status": "working", "task": "Update the landing page" }
}
```

Supported states: `idle`, `working`, `meeting`, `done`.

> **Note:** live updates work when the page is served from the same folder the agents write to. A static deployment (for example on Vercel) serves the `status.json` snapshot from the last commit. Real-time status in production needs a shared store and an API endpoint.

## Deployment

Static site, no framework or build command. Import the repository into Vercel with the **Other** preset and the repository root as the root directory.
