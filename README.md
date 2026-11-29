# Deploy and Host Brave (Cloud Browser) on Railway

[![Deploy on Railway](https://railway.com/button.svg)](https://railway.com/new/template/brave-browser?referralCode=sLjDXb&utm_medium=integration&utm_source=button&utm_campaign=brave-browser)

This template runs a full desktop [Brave](https://brave.com/) browser in the cloud, streamed to any device through the [linuxserver.io](https://docs.linuxserver.io/images/docker-brave/) Selkies web interface. Open your Railway domain, log in, and you're inside a real browser running on the server — bookmarks, extensions, downloads, and sessions persist between visits.

## 4-Profile Quad-Window Layout (2x2 Grid)

Instead of a single window, this image supports launching **4 separate Brave profiles tiled in a 2x2 grid** (filling the top-left, top-right, bottom-left, and bottom-right of your screen).

- **Isolated Sessions:** Each quadrant runs its own independent profile directory (`/config/profiles/profile1` through `profile4`) with isolated logins, cookies, extensions, bookmarks, and theme colors.
- **Persistent:** All 4 profile data directories persist on the `/config` volume across redeployments and container restarts.
- **Dynamic Auto-Tiling:** Automatically detects client screen resolution upon connection and seamlessly tiles the windows to fit the viewport.
- **Re-Tiling Utility:** Run `tile-quad-profiles` in the terminal anytime to re-align all windows.

### Layout Configuration

| Environment Variable | Default | Description |
|---|---|---|
| `QUAD_PROFILE` | `true` | Set to `true` (default) for 4 profiles tiled 2x2; set to `false` for single maximized window |
| `BRAVE_URL_1` | `""` | Optional starting URL for Profile 1 (Top-Left) |
| `BRAVE_URL_2` | `""` | Optional starting URL for Profile 2 (Top-Right) |
| `BRAVE_URL_3` | `""` | Optional starting URL for Profile 3 (Bottom-Left) |
| `BRAVE_URL_4` | `""` | Optional starting URL for Profile 4 (Bottom-Right) |
| `BRAVE_URL` | `""` | Fallback starting URL for any window without a specific URL set |

To revert to traditional single maximized window mode, set the environment variable:
```
QUAD_PROFILE=false
```

## About Hosting Brave

The service streams a GPU-less desktop Brave over WebSockets with the linuxserver.io Selkies stack. Access is gated by HTTP basic auth (`CUSTOM_USER` / generated `PASSWORD`), and browser profiles persist on a volume at `/config`. The `--disable-dev-shm-usage` flag is pre-set in `BRAVE_CLI` so Brave runs happily within container shared memory.

## Common Use Cases

- **Multi-Account Browsing:** Keep 4 distinct accounts/profiles open side-by-side simultaneously (e.g., personal, work, monitoring, research).
- **Dashboard & Multi-Stream Monitoring:** Monitor 4 different pages, feeds, or dashboards at once in a single browser tab.
- **Disposable browsing environment:** Isolated from your real machine and network — open links without them touching your device.
- **Persistent browser session:** Stable egress IP to stay logged in to sites, resume downloads, and keep tasks running 24/7.

## Dependencies for Brave Hosting

- None — single service, no database

### Deployment Dependencies

- [linuxserver.io Brave image docs](https://docs.linuxserver.io/images/docker-brave/)
- [Selkies project](https://github.com/selkies-project)

### Implementation Details

**First use:** open your Railway domain, log in with `CUSTOM_USER` and the generated `PASSWORD` (service Variables tab), and the desktop appears with all 4 profile windows open. On touch devices, use the sidebar for keyboard and gestures.

Notes and limits:

- Keep the login strong: an open cloud browser is a proxy for whoever finds it. The password gate is the whole security model — don't remove it.
- Rendering is CPU-based (no GPU on Railway). Fine for browsing and light video; not for WebGL-heavy work.
- **Memory Requirements:** Running 4 concurrent profiles uses more memory than a single tab. Allocate at least 2 GB (recommended 2–4 GB on Railway or Render) for smooth multitasking.
- Traffic egresses from the hosting provider's IP range — sites that block datacenter IPs may object.
- Abuse note: this is a browser, not an anonymizer. Use it within terms of service and applicable laws.

## Why Deploy Brave on Railway?

Railway is a singular platform to deploy your infrastructure stack. Railway will host your infrastructure so you don't have to deal with configuration, while allowing you to vertically and horizontally scale it.
