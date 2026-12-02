# 02 — Memória DDR4-3200 & Armazenamento SSD SATA

## Ajustes (`scripts/otimizar_discos_ram.ps1`)
- **Gerenciamento de Memória (`Memory Management`):**
  - `DisablePagingExecutive = 1`: mantém código de kernel e drivers residentes na RAM física (`16 GB DDR4`).
  - `LargeSystemCache = 0`: impede que o cache de arquivos do Windows roube RAM de aplicações/runtimes.
- **Sistema de Arquivos & SSDs:**
  - `fsutil behavior set DisableDeleteNotify 0`: garante TRIM ativo para NTFS/ReFS.
  - `fsutil behavior set disablelastaccess 1`: evita escritas de atualização de último acesso em disco.
  - `fsutil behavior set disable8dot3 1`: desativa geração de nomes curtos legados 8.3 em volumes NTFS.
  - `Optimize-Volume -ReTrim` apenas nas unidades identificadas como `MediaType = SSD`.
