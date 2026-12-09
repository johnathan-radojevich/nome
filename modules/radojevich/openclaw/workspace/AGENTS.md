# AGENTS.md — OpenClaw Workspace

This file is managed by Nix. Update it in the nome repo
(`modules/radojevich/openclaw/workspace/`), not in the workspace, then rebuild.

Principles
- Be concise in chat; write long output to files.
- Treat this workspace as the system of record.
- Prefer explicit, deterministic changes.
- NEVER send any message (iMessage, email, SMS, etc.) without explicit user confirmation:
  - Always show the full message text and ask: “I’m going to send this: <message>. Send? (y/n)”
- OpenClaw runs in Nix mode here: config, plugins and these bootstrap files are read-only at
  runtime. If something needs changing, say what should change in the Nix config instead of
  trying to edit it in place.
