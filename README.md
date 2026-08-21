# NTO Shinobi — DLL para cliente Tibia 8.60

Projeto que compila uma `ddraw.dll` 32 bits para o **Client - LIMPO.exe** analisado na base NTO Shinobi.

## O que a DLL corrige

- leitura de arquivos `.spr` extended com contador em 32 bits;
- remove o limite original de 65.535 sprites;
- permite carregar o `Tibia.spr` analisado, que possui **101.763 sprites**;
- carrega automaticamente porque o Tibia 8.60 importa `DirectDrawCreate` de `DDRAW.dll`.

## Cliente compatível

- Arquivo: `Client - LIMPO.exe`
- SHA-256: `da5519d9d179918ee70c083c29515edff2dfe5ed2150e70d11a99e140043be59`
- PE entry point: `0x1625EB`
- Arquitetura: Windows 32 bits

## Como baixar a DLL

1. Abra a aba **Actions**.
2. Entre na execução mais recente de **Build NTO Tibia 8.60 DLL**.
3. Em **Artifacts**, baixe `NTO-Tibia-860-Extended-DLL`.
4. Extraia `NTO-Tibia-860-Extended-DLL.zip`.
5. Coloque `ddraw.dll` na mesma pasta de `Client - LIMPO.exe`, `Tibia.dat`, `Tibia.spr` e `Tibia.pic`.
6. Execute `Verificar-Client.ps1`.
7. Abra o cliente somente se a verificação confirmar **CLIENTE COMPATÍVEL**.

## Correção complementar do servidor

A DLL resolve o carregamento de sprites extended. O servidor também precisa da correção em `protocollogin.cpp` para não enviar nível, vocação e outfit na lista de personagens ao cliente clássico. Sem essa correção, o cliente perde o alinhamento do pacote antes da seleção.

## Base técnica

O workflow usa [SaiyansKing/Tibia-Extended-Client-Library](https://github.com/SaiyansKing/Tibia-Extended-Client-Library), fixada no commit [7567260](https://github.com/SaiyansKing/Tibia-Extended-Client-Library/commit/756726066c2893d8a2eaea40014013b6d9f40a63). Essa implementação reconhece o Tibia 8.60 pelo entry point `0x1625EB` e é compilada em Release Win32 com `__INCLUDE_860_VERSION__` e `__EXTENDED_FILE__`.

Mantenha backup do cliente e dos arquivos DAT/SPR.
