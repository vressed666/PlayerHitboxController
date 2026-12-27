# Player Hitbox Controller

Client-only Fabric mod for Minecraft Java 1.21.11. The inventory screen receives a compact panel at the upper-right of the window.

## Important behavior and limitation

This mod changes the **local client-side bounding dimensions** returned for remote `PlayerEntity` instances. It scales the horizontal `EntityDimensions.width` value (the same width is used on both horizontal axes), preserves height, eye height and attachments, and excludes the local player and all non-player entities. It does **not** change server-side entity dimensions, server hit registration, reach, packets, or anti-cheat checks. A server may therefore continue to accept/reject hits using its own authoritative geometry. The mod does not bypass server controls.

The game has a single horizontal `width` dimension rather than independently configurable width and length. Accordingly, the slider scales the square X/Z footprint together. The requested “length” is not a separate vanilla entity dimension.

## Requirements

- Minecraft Java Edition 1.21.11
- Java 21
- Fabric Loader 0.18.1 or newer
- Fabric API 0.141.7+1.21.11

## Build

Linux/macOS:
```sh
chmod +x ./gradlew
./gradlew build
```

Windows:
```bat
gradlew.bat build
```

The output JAR is written to `build/libs/player-hitbox-controller-1.0.0.jar`.

## Install

1. Install Fabric Loader for Minecraft 1.21.11 using the official Fabric installer.
2. Launch the Fabric profile once, then close the game.
3. Put the matching Fabric API JAR into `.minecraft/mods/`.
4. Put `player-hitbox-controller-1.0.0.jar` into the same `.minecraft/mods/` folder.
5. Launch Minecraft using the Fabric 1.21.11 profile.
6. Press **E**. The control panel appears at the upper-right edge of the game window.
7. Click the `Hitboxes: ON/OFF` line to toggle. Drag the slider to choose 1.0–10.0 in exact 0.1 increments. Click RESET to restore 1.0.

## Configuration

`config/playerhitbox.json` stores:
```json
{
  "enabled": false,
  "size": 1.0
}
```
The value is clamped to 1.0–10.0 and snapped to 0.1. Slider changes are persisted on mouse release rather than writing the file continuously during dragging. A malformed file is preserved as `playerhitbox.json.broken` when possible and safe defaults are written.

## Verification notes

The source and project metadata are provided. A real Gradle build and in-game launch must be performed in an environment with network access to Maven/Gradle repositories and a Minecraft client. If the generated deliverable does not include a verified compiled JAR, it must not be treated as a tested release. The mixin changes the value returned by `Entity#getDimensions`; refreshing dimensions is requested on config changes and remote player entity load. Actual server hit registration is outside client control.
