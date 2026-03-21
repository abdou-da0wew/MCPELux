# MCPELux

**Minecraft Bedrock Edition Launcher for Linux — APK import always enabled, no Google Play required.**

MCPELux is a fork of [mcpelauncher-ui-manifest](https://github.com/minecraft-linux/mcpelauncher-ui-manifest) (MIT License) with the following key changes:

---

## What's Different from the Original

| Feature | Original | MCPELux |
|---|---|---|
| APK Import | Requires Google Play license | **Always enabled** |
| Trial Mode gate | Blocks `com.mojang.minecraftpe` | **All packages allowed** |
| Window Title | "Linux Minecraft Launcher" | **MCPELux** |
| Settings → About | Old branding + links | **MCPELux branding** |
| `.desktop` entry | "Minecraft Bedrock Launcher" | **MCPELux** |
| CMake default | `LICENCE_CHECK=ON` | **`LICENCE_CHECK=OFF`** |

---

## How to Use

### Import your own APK
1. Open MCPELux
2. Go to **Settings → Versions**
3. Click **Import .apk** — no Google account needed
4. Select your `com.mojang.minecraftpe` APK
5. Done — it'll extract and appear in your version list

### Supported APK packages
- `com.mojang.minecraftpe` (main game)
- `com.mojang.minecrafttrialpe` (trial)
- `com.mojang.minecraftedu` (education edition)

---

## Building

This repo is the UI layer. You need the full launcher stack:

```bash
git clone --recurse-submodules https://github.com/minecraft-linux/mcpelauncher-manifest
# Replace mcpelauncher-ui-qt submodule with this repo
```

Or follow the [original build instructions](https://github.com/minecraft-linux/mcpelauncher-manifest) and swap the UI submodule.

---

## License

MIT — same as the upstream project.  
Fork by [abdou-da0wew](https://github.com/abdou-da0wew)
