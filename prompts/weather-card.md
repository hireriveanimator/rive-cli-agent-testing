# Staged prompt: weather card

Open your Rive CLI project folder in Claude Code, Cursor or Codex. The agent reads `AGENTS.md` (Claude Code reads `CLAUDE.md`), which `rive create` wrote for you. Send the stages one at a time and check the preview window between them.

## Before you start: the data contract

Agree on the view model and property names your app will use, and put them in the prompt:

- View model: `Weather`
- Properties: `city` (string), `temperature` (number), `isRaining` (boolean)

Check what's bindable first:

```bash
rive schema --search text
rive schema Shape --bindable
```

## Stage 1: wireframe

> Build a wireframe of a weather card: a rounded panel with a slot for the city name, a temperature readout and an icon. Grey boxes only, no styling. Use a responsive layout. Verify the build and show me a screenshot.

## Stage 2: structure

> Create a view model called `Weather` with `city` (string), `temperature` (number) and `isRaining` (boolean). Bind the city text and temperature readout to it. Verify with `rive inspect --summary`.

## Stage 3: content

> Style the card: rounded corners, a soft gradient background, clear type for the temperature. Keep the layout responsive. Take screenshots at 900x600 and 390x844.

## Stage 4: detail

> Add a rain animation to the icon that plays when `isRaining` is true. Then check it with: `--data=isRaining=true --advance=1s --screenshot=rain.png`.

The `--data` path follows the view model bound to the artboard, so adjust it to match your file. A path that doesn't match a property fails with exit code 1, which is a useful way to catch a renamed property.
