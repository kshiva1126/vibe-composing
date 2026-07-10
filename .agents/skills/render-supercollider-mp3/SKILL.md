---
name: render-supercollider-mp3
description: Render a SuperCollider .scd composition through the project's Docker and PipeWire setup, record it to WAV, and encode it as MP3. Use when asked to export, render, record, bounce, or convert a SuperCollider song to MP3 or WAV in this project.
---

# Render SuperCollider MP3

Render songs with the bundled script. Run from anywhere inside this repository:

```bash
.agents/skills/render-supercollider-mp3/scripts/render-mp3 songs/after-rain.scd 120 output/after-rain.mp3
```

Arguments are song path, duration in seconds, and output MP3 path. Defaults are
`songs/after-rain.scd`, `120`, and `output/<song-name>.mp3`.

Follow this workflow:

1. Confirm the `.scd` song boots `Server.default` and keeps playing for the requested duration.
2. Run `scripts/render-mp3` with an explicit duration and output path.
3. Check the command exits successfully and reports the MP3 path.
4. Inspect the result with the FFprobe command printed by the script when duration or codec details matter.
5. Report both the MP3 and intermediate WAV paths. Keep the WAV unless the user asks to remove it.

The render is real-time because the composition uses live SuperCollider patterns. Ensure the
host PipeWire session is active. Do not replace host JACK packages; the Docker image contains
`pipewire-jack` and connects through the mounted host socket.

If the render fails, test audio first with `./bin/test-audio`. Treat the real-time-priority warning
as non-fatal when the server reaches `SuperCollider 3 server ready`.
