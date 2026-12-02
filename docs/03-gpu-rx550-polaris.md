# 03 — GPU AMD Radeon RX 550 4 GB (Polaris / GCN 4)

## Ajustes (`scripts/otimizar_rx550.ps1`)
- **MPO (Multi-Plane Overlay) desativado:** `OverlayTestMode = 5` em `HKLM\SOFTWARE\Microsoft\Windows\Dwm`, eliminando stuttering, flickering e telas pretas em DirectX 12 / navegadores.
- **ULPS (Ultra Low Power State) desativado:** `EnableUlps = 0` detectado dinamicamente na subchave do adaptador `RX 550` / `Polaris` em `HKLM\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}\XXXX`, evitando quedas bruscas de clock.
- **Limites operacionais recomendados:** manter teto de VRAM efetiva `<= 3.200 MiB`, shaders `Wave64` e upscaling `FSR 1.0`.
- **Benchmark 60s verificado (`benchmarks/ryzen5700x-rx550-60s.txt`):** `603,07 FPS` médios, `173,47 FPS` 1% Low, frametime médio `1,66 ms`, clock cravado em `1300 / 1626 MHz` e `0` TDRs (`MaxTemp = 80,0 °C` — recomendada curva de fan mais agressiva no Adrenalin para manter `< 75 °C`).
