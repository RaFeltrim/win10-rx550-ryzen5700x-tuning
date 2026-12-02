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

## 🚀 Uso Seguro

1. Execute sempre em **PowerShell como Administrador**.
2. Cada script exporta backup `.reg` automático em `backups\<modulo>_<timestamp>\` (ignorado pelo Git) antes de alterar o registro.
3. Reinicie o Windows após alterações de kernel, BCD ou registro de driver da GPU.
