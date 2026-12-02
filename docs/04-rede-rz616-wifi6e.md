# 04 — Rede `RZ616 Wi-Fi 6E 160MHz` (MSI B550)

## Ajustes (`scripts/otimizar_rede_rz616.ps1`)
1. Detecta dinamicamente a interface `Wi-Fi 6E` / `RZ616` ativa (`Get-NetAdapter`) e seu `InterfaceGuid`.
2. Exporta backup `.reg` da subchave `Class\{4d36e972-e325-11ce-bfc1-08002be10318}\XXXX` e de `Tcpip\Parameters\Interfaces\<GUID>`.
3. Aplica:
   - `Disable-NetAdapterPowerManagement` + `PnPCapabilities = 24` (impede desligamento por economia de energia).
   - `TcpAckFrequency = 1` e `TCPNoDelay = 1` no GUID ativo (reduz latência de pequenos pacotes / Nagle off).
   - `NetworkThrottlingIndex = 0xFFFFFFFF` e `SystemResponsiveness = 0` em `Multimedia\SystemProfile`.
- **Resultado verificado:** link `RZ616 Wi-Fi 6E 160MHz` em `600,5 Mbps` (`PnPCapabilities = 24`, `TcpAckFrequency = 1`, `TCPNoDelay = 1`) e ping médio `1.1.1.1` de `34,6 ms` (`min 15 ms`).
