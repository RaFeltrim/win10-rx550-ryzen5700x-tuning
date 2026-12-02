# 03 — GPU AMD Radeon RX 550 4 GB (Polaris / GCN 4)

## Ajustes (`scripts/otimizar_rx550.ps1`)
- **MPO (Multi-Plane Overlay) desativado:** `OverlayTestMode = 5` em `HKLM\SOFTWARE\Microsoft\Windows\Dwm`, eliminando stuttering, flickering e telas pretas em DirectX 12 / navegadores.
- **ULPS (Ultra Low Power State) desativado:** `EnableUlps = 0` detectado dinamicamente na subchave do adaptador `RX 550` / `Polaris` em `HKLM\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}\XXXX`, evitando quedas bruscas de clock.
- **Limites operacionais recomendados:** manter teto de VRAM efetiva `<= 3.200 MiB`, shaders `Wave64` e upscaling `FSR 1.0`.
