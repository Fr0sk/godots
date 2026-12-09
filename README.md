# **Godots**

**Godots** is a lightweight desktop app for managing your Godot Engine versions and projects.
Everything you need is in one place — downloading editors, keeping multiple versions, and organizing your projects — all in an interface that looks and feels just like the built-in Godot Project Manager.

<p align="center">
<img width="1324" height="816" alt="mockup" src="https://github.com/user-attachments/assets/b8843c52-529f-46ed-a2f9-f2bcc9eb3863" />
</p>

## **Fork Changes**

This is a fork of [MakovWait/godots](https://github.com/MakovWait/godots). It includes the following changes on top of upstream:

- **Godot 4.7 support** — the project was migrated to Godot 4.7 and the compatibility errors introduced by the update were fixed.
- **Custom engine icons** — every editor in the **Editors** tab can now use its own icon. Use **Edit Icon** to choose an image and **Reset Icon** to restore the default Godot logo.
- **Full-speed downloads when unfocused** — downloads are no longer throttled when the app loses focus; low processor mode stays disabled while a download is active.
- **Godot 4.7 color theme** — the theme now uses the same colors as the Godot 4.7 editor, including its neutral dark surfaces, blue accent, and updated text, warning, button, tab, and selection colors. The previous palette is still available as the **Godot 3** preset.
- **`--force-gui` command-line option** — forces the GUI to launch even when other command-line options would normally start CLI mode. This makes it possible to run Godots through Steam (for example, as a launch option of the default Godot Engine) while still opening the GUI, so Steam keeps tracking time spent in Godot. `-fg` is available as a short alias.
- **Own release channel** — update checks and the Updates tab now track [Fr0sk/godots releases](https://github.com/Fr0sk/godots/releases) instead of the upstream repository.
- **Linux ARM64 builds** — release packages now include a native Linux ARM64 (AArch64) build alongside the x86_64 build: `Godots-<version>-linux-arm64.zip`.

## **AI Usage Disclaimer**

The fork-specific changes described above were developed with the assistance of AI tools. AI can make mistakes, so these changes are provided as-is without any warranty — review the relevant code and test it against your own workflow before relying on it. The original upstream Godots project is the work of its own authors and is not affiliated with this fork.

## **Installation**

Windows, Linux, and macOS builds are available on the **[Releases page](https://github.com/Fr0sk/godots/releases)**.

### **Windows**
- Download `Godots-<version>-win-x86_64.zip` from the Releases page, extract it, and run the executable.

### **Linux**
- Download `Godots-<version>-linux-x86_64.zip` or `Godots-<version>-linux-arm64.zip` from the Releases page, unzip it, and launch the binary directly.

### **macOS**
- Download `Godots-<version>-macos-universal.zip` from the Releases page.
- Unzip and run **Godots.app**.
- macOS may require removing the quarantine flag:
  ```sh
  sudo xattr -r -d com.apple.quarantine /Applications/Godots.app
  ```

> **Note:** The macOS build is not tested by the maintainer. It is provided as-is; use it at your own risk.


---

## **Features**

### **Download & manage any Godot version**
- Fetch any official release from GitHub.
- Keep multiple versions side-by-side.
- Add custom local Godot binaries.

### **Full project manager**
- Add, import, organize, and launch projects.
- Bind specific engine versions to individual projects.
- Launch/edit projects directly with their assigned version.
- Drag & drop `project.godot` or entire project folders.

### **HiDPI / Retina support**
- Sharp, crisp UI on high-resolution displays.

### **Theming**
- Supports custom themes compatible with Godot’s own theming system.
- Guide: 👉 **[Theming Documentation](.github/assets/THEMING.md)**

### **CLI interface**
- Manage projects and versions through the command line.  
  Details: 👉 **[CLI Features](.github/assets/FEATURES.md#cli)**

---

## **License**
MIT License — see `LICENSE.md`.
