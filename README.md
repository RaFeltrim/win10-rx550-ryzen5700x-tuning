# ⚡ Windows 10 Tuning — Ryzen 7 5700X, B550, DDR4-3200 & RX 550

Suíte modular, auditável e 100% reversível de otimizações para **Windows 10 Pro (Build 19045)** em plataforma **AMD Zen 3 (AM4)** mantendo GPU **AMD Radeon RX 550 4 GB (Polaris / GCN 4)** e armazenamento multi-SSD SATA.

## 📌 Hardware Alvo

| Componente | Especificação |
| :--- | :--- |
| **Sistema Operacional** | Microsoft Windows 10 Pro (`10.0.19045`, boot UEFI) |
| **CPU** | AMD Ryzen 7 5700X (`8C/16T`, Zen 3, AVX2 / FMA3 / BMI1/2) |
| **Placa-Mãe** | MSI B550 GAMING WIFI6E (`MS-7C56`, Resizable BAR, PBO, A-XMP) |
| **Memória RAM** | 16 GB Netac DDR4-3200 (`CL16-20-20-40`, A-XMP Profile 1, FCLK/UCLK 1:1 `1600 MHz`) |
| **GPU** | AMD Radeon RX 550 4 GB (Polaris 12 / Lexa, `Wave64`, MPO & ULPS desativados) |
| **Rede Wi-Fi** | RZ616 Wi-Fi 6E 160MHz (`PnPCapabilities=24`, Nagle off) |
| **Armazenamento** | 3x SSDs SATA (`C:` 240 GB, `D:` 960 GB, `E:` 240 GB, TRIM ativo) |

## 🗂️ Estrutura

- `docs/01-cpu-ryzen7-5700x-b550.md` + `scripts/apply_zen3_tweaks.ps1`
- `docs/02-memoria-ddr4-armazenamento.md` + `scripts/otimizar_discos_ram.ps1`
- `docs/03-gpu-rx550-polaris.md` + `scripts/otimizar_rx550.ps1`
- `docs/04-rede-rz616-wifi6e.md` + `scripts/otimizar_rede_rz616.ps1`
- `scripts/rollback_tweaks.ps1` — restaura backups `.reg` e padrões do Windows.
- `benchmarks/ryzen5700x-rx550-60s.txt` — log bruto dos benchmarks reais (GPU 60s, CPU 1T/16T, SSD `D:`, Wi-Fi 6E).

## 📊 Benchmarks Reais Medidos

### GPU OpenGL + ADL (`RX 550 4 GB`, 60s em `1280x720`)
| Métrica | `i7-3770` Baseline | `i7-3770` Tunado | **`Ryzen 7 5700X` + `B550`** | Ganho Total |
| :--- | :---: | :---: | :---: | :--- |
| **Avg FPS** | `212,92 FPS` | `539,72 FPS` | **`603,07 FPS`** (`36.185` frames) | **`+183,2%`** (`+11,7%` vs. tunado) |
| **1% Low FPS** | `58,73 FPS` | `150,90 FPS` | **`173,47 FPS`** | **`+195,4%`** (`+15,0%` vs. tunado) |
| **Frametime Médio / P99** | `4,70 ms / 14,47 ms` | `1,85 ms / 4,92 ms` | **`1,66 ms / 5,22 ms`** | **`-64,7%`** no médio |
| **Clock GPU / Mem** | `561 / 1478 MHz` | `1071 / 1500 MHz` | **`1300 / 1626 MHz`** (cravado) | **`+131,7%`** |
| **Temp. Máxima / TDRs** | `59,0 °C` / — | `66,0 °C` / `0` | **`80,0 °C`** / **`0` TDRs** | Ajustar curva de fan `< 75 °C` |

### CPU, SSD & Rede (`RZ616 Wi-Fi 6E`)
- **CPU (`Ryzen 7 5700X`, 8C/16T):** scaling paralelo `16T` de **`10,02×`** (`3.701,9 ms` 1T vs. `5.909,7 ms` 16T).
- **SSD `D:` (`Reeinno ST960GB`):** escrita sequencial real (`WriteThrough`) de **`332,7 MB/s`**; cópia RAM 1T `5,46 GB/s`.
- **Rede (`RZ616 Wi-Fi 6E 160MHz`):** link em **`600,5 Mbps`** (`4,16×` vs. `144,4 Mbps` anterior), ping `1.1.1.1` médio `34,6 ms`.

## 🚀 Uso Seguro

1. Execute sempre em **PowerShell como Administrador**.
2. Cada script exporta backup `.reg` automático em `backups\<modulo>_<timestamp>\` (ignorado pelo Git) antes de alterar o registro.
3. Reinicie o Windows após alterações de kernel, BCD ou registro de driver da GPU.
