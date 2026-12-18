<div align="center">

# Hyprland

<sub>Native Lua Configuration &middot; Scrolling Layout &middot; Liquid Glass &middot; Tide Island</sub>

<br />

[![Hyprland](https://img.shields.io/badge/Hyprland-0.57%2B-a1d39a?style=for-the-badge&logo=hyprland&logoColor=a1d39a&labelColor=10140f)](https://hyprland.org)
[![Lua](https://img.shields.io/badge/Config-Native%20Lua-a6d395?style=for-the-badge&logo=lua&logoColor=a6d395&labelColor=10140f)](hyprland.lua)
[![Arch Linux](https://img.shields.io/badge/OS-Arch%20Linux-a0cfd4?style=for-the-badge&logo=archlinux&logoColor=a0cfd4&labelColor=10140f)](https://archlinux.org)
[![Tide Island](https://img.shields.io/badge/Shell-Tide%20Island-294f1f?style=for-the-badge&labelColor=10140f)](https://github.com/Bimbok/Tide-island-extended)

<p>
  <a href="#previews">Previews</a> &middot;
  <a href="#ecosystem">Ecosystem</a> &middot;
  <a href="#specs">Specs</a> &middot;
  <a href="#architecture">Architecture</a> &middot;
  <a href="#requirements">Requirements</a> &middot;
  <a href="#setup">Setup</a> &middot;
  <a href="#keybinds">Keybinds</a>
</p>

---

## Previews

<table>
  <tr>
    <td align="center" width="50%">
      <img src="Simple/fastfetch.png" alt="System Overview" /><br />
      <sub><b>System Overview</b> &mdash; kitty, fish, fastfetch, and Tide Island</sub>
    </td>
    <td align="center" width="50%">
      <img src="Simple/fyzenor.png" alt="Fyzenor Terminal File Manager" /><br />
      <sub><b>Terminal File Manager</b> &mdash; fyzenor running inside kitty</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <img src="Simple/luciole.png" alt="Luciole File Manager" /><br />
      <sub><b>GUI File Manager</b> &mdash; luciole native Wayland interface</sub>
    </td>
    <td align="center" width="50%">
      <img src="Simple/neovim-cava.png" alt="Neovim and Cava" /><br />
      <sub><b>Editor &amp; Audio</b> &mdash; LazyVim dashboard and cava visualizer</sub>
    </td>
  </tr>
  <tr>
    <td align="center" colspan="2">
      <img src="Simple/obsidian.png" alt="Obsidian" /><br />
      <sub><b>Notes</b> &mdash; Obsidian with blurred Hyprland transparency and Tide Island</sub>
    </td>
  </tr>
</table>

<br />

### Full Setup Demo

<a href="https://youtu.be/6C1CMt7nFLE">
  <img src="https://img.youtube.com/vi/6C1CMt7nFLE/maxresdefault.jpg" alt="Full Hyprland Setup Demo" width="85%" />
</a>
<br />
<sub><b>Video Demo</b> &mdash; walkthrough of the approximate full setup (<a href="https://youtu.be/6C1CMt7nFLE">watch on YouTube</a>)</sub>

---

## Ecosystem

| Component | Role | Repository |
| :--- | :--- | :--- |
| **matugen** | Central wallpaper-driven Material You theming engine powering 15 active templates and live reload hooks | [Bimbok/matugen](https://github.com/Bimbok/matugen) |
| **Tide-island-extended** | Dynamic Island bar, lockscreen (`tide-island-lock`), launcher, spotlight, control center, overview, wallpaper picker, and screen recorder | [Bimbok/Tide-island-extended](https://github.com/Bimbok/Tide-island-extended) |
| **fyzenor** | Modular C++17 terminal file manager with Kitty Graphics previews and Neovim integration | [Bimbok/fyzenor](https://github.com/Bimbok/fyzenor) |
| **nvim** | Neovim configuration built on LazyVim with custom dashboard and terminal integration | [Bimbok/nvim](https://github.com/Bimbok/nvim) |
| **kitty** | Terminal emulator setup with floating (`kitty-float`) and Neovim session profiles | [Bimbok/kitty](https://github.com/Bimbok/kitty) |
| **fish** | Cached Fish shell configuration with Gruvbox `fzf`, lazy `pyenv`, and `eza`/`bat` helpers | [Bimbok/fish](https://github.com/Bimbok/fish) |
| **fastfetch** | Modular system information presets with Kitty Graphics logos and Tmux fallback | [Bimbok/fastfetch](https://github.com/Bimbok/fastfetch) |
| **yazi** | Terminal file manager configuration with Gruvbox Dark theme, custom linemode, Git status, and plugins | [Bimbok/yazi](https://github.com/Bimbok/yazi) |
| **tmux** | Terminal multiplexer configuration with custom Matugen-aware theme, SessionX, Floax, and Vim-style navigation | [Bimbok/tmux](https://github.com/Bimbok/tmux) |
| **mpv** | Wayland media player configuration with VAAPI decoding, smooth motion, Tethys OSC (Matugen), and thumbnails | [Bimbok/mpv](https://github.com/Bimbok/mpv) |
| **luciole** | GPU-native Wayland GUI file manager | [noctalia-dev/luciole](https://github.com/noctalia-dev/luciole) |
| **hyprglass** | Liquid Glass refraction, chromatic aberration, and blur shader plugin for Hyprland | [hyprnux/hyprglass](https://github.com/hyprnux/hyprglass) |

### Previously Used

<sub>No longer part of the active setup; kept for reference.</sub>

<br />

| Component | Role | Repository |
| :--- | :--- | :--- |
| **waybar** | Previous status bar configuration (replaced by Tide Island) | [Bimbok/waybar](https://github.com/Bimbok/waybar) |
| **rofi** | Previous application launcher configuration (replaced by Tide Island) | [Bimbok/rofi](https://github.com/Bimbok/rofi) |

---

## Specs

| Category | Configuration |
| :--- | :--- |
| **Entry Point** | Native Hyprland Lua (`hyprland.lua`); `hyprland.conf` retained only as an empty marker |
| **Layout** | `scrolling` (`column_width = 0.60`, `fullscreen_on_one_column = true`, `follow_focus = true`) |
| **Geometry & Borders** | `gaps_in = 6`, `gaps_out = 12`, `border_size = 2`, `rounding = 25`, `rounding_power = 4` |
| **Blur & Opacity** | Active `0.90` / inactive `0.80`, dim `0.1`, blur `size = 5`, `passes = 2`, `contrast = 1.8` |
| **Animations** | Custom `Silk Motion` curves (`silk`, `silk_in`, `silk_out`, `silk_bloom`) across windows, workspaces, and layers |
| **Color Palette** | Wallpaper-derived tokens in `lua/colors.lua` (`#10140f` surface, `#a1d39a` primary, `#a0cfd4` tertiary) |
| **Plugins** | `hyprglass` (`liquid_glass` preset on `tide-island` and `debug-panel`) and `dynamic_cursors` via `hyprpm` |
| **Idle & Lock** | `hypridle` dims at 2.5m, locks via `tide-island-lock` at 5m, DPMS off at 5.5m, suspends at 30m |
| **Renderer & Cursor** | `WLR_RENDERER=vulkan`, Wayland Ozone hints, `ye-shunguang-zzz-cursors` at size `32` |

---

## Architecture

| Path | Role |
| :--- | :--- |
| `hyprland.lua` | Root configuration entrypoint requiring all active `lua.*` modules |
| `hyprland.conf` | Empty compatibility marker noting `hyprland.lua` is active |
| `hypridle.conf` | Idle timeout listeners, DPMS control, and `tide-island-lock` integration |
| `lua/` | Modular Lua configuration files for visuals, inputs, plugins, and keybinds |
| `Scripts/` | Helper automation (`battery_notify.sh` for low/critical battery alerts) |
| `Simple/` | Rounded-cropped desktop preview screenshots |

<br />

<details>
<summary><strong>Inspect all <code>lua/</code> modules</strong></summary>

<br />

| Module | Responsibility |
| :--- | :--- |
| `lua/animations.lua` | Silk Motion bezier curves and per-leaf animation speeds and styles |
| `lua/appearance.lua` | Gaps, gradient borders, corner rounding, opacity, shadow, and blur settings |
| `lua/autostart.lua` | Starts `hyprpm reload -n`, `awww-daemon`, `hypridle`, and `Scripts/battery_notify.sh` |
| `lua/colors.lua` | Generated Material-style color tokens synced to the active wallpaper |
| `lua/cursor.lua` | Sets `ye-shunguang-zzz-cursors` (`32`) and applies cursor on startup |
| `lua/environment.lua` | Wayland, Vulkan renderer, cursor size, Mozilla, and Electron environment variables |
| `lua/input.lua` | US keyboard layout, touchpad natural scroll, and 3-finger horizontal workspace swipe |
| `lua/keybinds.lua` | App launchers, window management, workspaces, scratchpads, media, and screenshots |
| `lua/layout.lua` | `scrolling`, `dwindle`, and `master` layout tuning |
| `lua/misc.lua` | Disables default Hyprland wallpaper/logo; enables manual resize and drag animations |
| `lua/monitor.lua` | Primary and external (`HDMI-A-1`) monitor mode, position, and scale |
| `lua/permissions.lua` | Reference screencopy and plugin permission rules |
| `lua/plugins.lua` | `hyprglass` (`liquid_glass` preset and layer rules) and `dynamic_cursors` config |
| `lua/settings.lua` | Program aliases (`kitty`, `luciole`, `fyzenor`, `helium-browser`, `discord`, `nvim`) |
| `lua/tide-island.lua` | Quickshell IPC bindings for Tide Island overlays, navigation, and recorder |
| `lua/windowrules.lua` | Floating rules, `special:magic` placement for Discord, and XWayland drag/scaling fixes |

</details>

---

## Requirements

| Layer | Packages & Tools |
| :--- | :--- |
| **Compositor & Shell** | `hyprland` (0.55+ Lua support), `quickshell`, `Tide-island-extended` (`tide-island-lock`), `hypridle`, `awww-daemon`, `matugen` |
| **Plugins** | `hyprpm` with `hyprglass` and `dynamic_cursors` |
| **Core Applications** | `kitty`, `fish`, `tmux`, `fyzenor`, `luciole`, `mpv`, `helium-browser`, `discord`, `neovim` |
| **System Utilities** | `hyprshot`, `brightnessctl`, `wireplumber` (`wpctl`), `playerctl`, `libnotify` (`notify-send`) |

---

## Setup

Clone the repository to `~/.config/hypr`, ensure the dependencies and `hyprpm` plugins are installed, then reload Hyprland:

</div>

```sh
git clone git@github.com:Bimbok/hypr.git ~/.config/hypr
hyprctl reload
```

```sh
bash Scripts/battery_notify.sh
```

<div align="center">

---

## Keybinds

### Core, Windows &amp; Applications

| Binding | Action |
| :--- | :--- |
| <kbd>SUPER</kbd> + <kbd>Q</kbd> | Launch terminal (`kitty`) |
| <kbd>ALT</kbd> + <kbd>Q</kbd> | Launch floating terminal (`kitty-float`) |
| <kbd>SUPER</kbd> + <kbd>SHIFT</kbd> + <kbd>Q</kbd> | Launch Neovim Kitty session |
| <kbd>SUPER</kbd> + <kbd>E</kbd> | Open GUI file manager (`luciole`) |
| <kbd>SUPER</kbd> + <kbd>D</kbd> | Open terminal file manager (`fyzenor`) |
| <kbd>SUPER</kbd> + <kbd>Z</kbd> | Open browser (`helium-browser`) |
| <kbd>SUPER</kbd> + <kbd>A</kbd> | Open Discord (`special:magic` scratchpad) |
| <kbd>SUPER</kbd> + <kbd>C</kbd> | Close active window |
| <kbd>SUPER</kbd> + <kbd>SHIFT</kbd> + <kbd>V</kbd> | Toggle floating state |
| <kbd>SUPER</kbd> + <kbd>P</kbd> / <kbd>SUPER</kbd> + <kbd>SHIFT</kbd> + <kbd>P</kbd> | Pseudo tile / promote column in scrolling layout |
| <kbd>ALT</kbd> + <kbd>TAB</kbd> / <kbd>ALT</kbd> + <kbd>SHIFT</kbd> + <kbd>TAB</kbd> | Cycle windows forward / backward |
| <kbd>SUPER</kbd> + <kbd>Arrows</kbd> | Move window focus |
| <kbd>SUPER</kbd> + <kbd>0-9</kbd> / <kbd>SUPER</kbd> + <kbd>SHIFT</kbd> + <kbd>0-9</kbd> | Switch workspace / move window to workspace |
| <kbd>SUPER</kbd> + <kbd>S</kbd> / <kbd>SUPER</kbd> + <kbd>SHIFT</kbd> + <kbd>S</kbd> | Toggle / move window to `special:magic` |
| <kbd>ALT</kbd> + <kbd>S</kbd> / <kbd>ALT</kbd> + <kbd>SHIFT</kbd> + <kbd>S</kbd> | Toggle / move window to `special:mirage` |
| <kbd>SUPER</kbd> + <kbd>SHIFT</kbd> + <kbd>L</kbd> | Lock session (`tide-island-lock`) |
| <kbd>SUPER</kbd> + <kbd>M</kbd> | Exit Hyprland |
| <kbd>PRINT</kbd> / <kbd>SUPER</kbd> + <kbd>PRINT</kbd> / <kbd>SUPER</kbd> + <kbd>SHIFT</kbd> + <kbd>PRINT</kbd> | Capture output / window / region via `hyprshot` |

### Tide Island Controls

| Binding | Action |
| :--- | :--- |
| <kbd>SUPER</kbd> + <kbd>R</kbd> / <kbd>SUPER</kbd> + <kbd>Space</kbd> | Application launcher / Spotlight |
| <kbd>SUPER</kbd> + <kbd>V</kbd> | Clipboard history |
| <kbd>SUPER</kbd> + <kbd>F</kbd> / <kbd>SUPER</kbd> + <kbd>H</kbd> | Toggle island / island style |
| <kbd>SUPER</kbd> + <kbd>Left</kbd> / <kbd>SUPER</kbd> + <kbd>Right</kbd> | Swipe island left / right |
| <kbd>SUPER</kbd> + <kbd>X</kbd> / <kbd>SUPER</kbd> + <kbd>N</kbd> | Control center / Notification center |
| <kbd>SUPER</kbd> + <kbd>K</kbd> / <kbd>SUPER</kbd> + <kbd>B</kbd> | Calendar / Weather |
| <kbd>SUPER</kbd> + <kbd>I</kbd> / <kbd>SUPER</kbd> + <kbd>U</kbd> | Privacy overlay / Glance |
| <kbd>SUPER</kbd> + <kbd>Tab</kbd> / <kbd>SUPER</kbd> + <kbd>Escape</kbd> | Overview / Power menu |
| <kbd>SUPER</kbd> + <kbd>J</kbd> / <kbd>SUPER</kbd> + <kbd>Down</kbd> / <kbd>SUPER</kbd> + <kbd>T</kbd> | Media player / Clock / Timer |
| <kbd>SUPER</kbd> + <kbd>O</kbd> / <kbd>SUPER</kbd> + <kbd>W</kbd> | File shelf / Wallpaper picker |
| <kbd>SUPER</kbd> + <kbd>G</kbd> / <kbd>SUPER</kbd> + <kbd>SHIFT</kbd> + <kbd>G</kbd> / <kbd>SUPER</kbd> + <kbd>F10</kbd> | Toggle recorder / toggle mic / save replay |

---

## License

<sub>Personal configuration; reuse and modify freely.</sub>

<br />

<sub>Also available (not currently in use): <a href="https://github.com/Bimbok/niri">Bimbok/niri</a> &mdash; a scrollable-tiling Wayland compositor configuration mirroring this setup with Tide Island integration.</sub>

</div>
