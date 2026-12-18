# oriole-phosh

Phosh settings for the Google Pixel 6 (`oriole`, Tensor gs101) on Linux.

Part of the unofficial [Pixel 6 port of Nura (formerly postmarketOS)](https://github.com/Rocho-EL-Locho/pixel6-nura-postmarketos-unofficial). Issues go to the main project.

> [!IMPORTANT]
> Code and text in this repository were written largely with AI (Claude). Nura and postmarketOS
> [do not accept AI-generated contributions](https://docs.nura.eco/policies-and-processes/development/ai-policy.html):
> do not submit anything from here to them, not even in parts or rewritten, and do not ask them for help with it.
> This is not an official project of Nura, postmarketOS or Google.

Plasma Mobile is the main user interface of the port; Phosh is kept as the fallback (session choice in the login screen).
These files only matter if you use Phosh.

## What it sets

| File | Installed to | Purpose |
|---|---|---|
| `config/phoc.ini` | `/etc/phosh/phoc.ini` | Fixed scale 2.5 for both outputs (`Unknown-1` = simpledrm fallback, `DSI-1` = gs101-drm) and the panel mode 1080x2400@90Hz. Replaces `/usr/share/phosh/phoc.ini` completely. |
| `config/90_google-oriole.gschema.override` | `/usr/share/glib-2.0/schemas/` | `mobi.phosh.osk scaling=[]`: simpledrm reports a wrong panel size (285x635 mm), so Stevia's automatic scaling would squash the on-screen keyboard. |

- **90 Hz.** The kernel (from r296) runs the panel at 90 Hz like Android and lowers it to 60 Hz after 1.5 s without a new
  frame (switch `gs101_drm.panel_idle`).
- **Back to 60 Hz:** remove the `mode` line from `/etc/phosh/phoc.ini`, or put `gs101_drm.nur_60hz=1` on the kernel
  command line.

## Install and test

```
make check
make install DESTDIR=/tmp/pkg
```

The schema override needs `glib-compile-schemas /usr/share/glib-2.0/schemas` after installation (package trigger).

## Documentation (German)

- [90 Hz port plan](https://github.com/Rocho-EL-Locho/pixel6-nura-postmarketos-unofficial/blob/main/docs/phase5/2026-12-14-5e1-90hz-portierungsplan.md)

## License

GPL-3.0-or-later, see `LICENSE`.
