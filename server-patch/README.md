# Correção do servidor para cliente clássico

O arquivo `protocollogin.cpp` desta pasta foi ajustado a partir do código-fonte enviado da base NTO Shinobi.

## Problema confirmado

O servidor acrescentava estes campos em cada registro da lista de personagens:

- nível;
- vocação;
- outfit.

O OTC entende essa extensão. O cliente Tibia 8.60 original espera que o registro termine depois da porta do jogo. Os bytes extras deslocam o cursor e causam:

```text
Debug Assertion 8.60 Utils.cpp 531
Last Packet Types: 100
Communication.cpp 1343 (Count = 3)
Position<=Size-Length
```

O tipo decimal `100` é o opcode hexadecimal `0x64`, lista de personagens.

## O que foi corrigido

O servidor agora preserva o `operatingSystem` enviado no login:

- OTClient continua recebendo nível, vocação e outfit;
- cliente clássico recebe apenas nome, mundo, IP e porta, como exige o protocolo 8.60.

## Como aplicar

1. Pare o servidor.
2. Faça backup de `srv/source/protocollogin.cpp`.
3. Substitua-o pelo arquivo desta pasta.
4. Abra `srv/source/msvc/TheOTXServer.sln`.
5. Compile em Release x64, mantendo as mesmas bibliotecas usadas pela base.
6. Substitua somente `srv/TheOTXServer.exe` pelo novo executável.
7. Inicie o servidor.
8. Teste primeiro o OTC e depois o cliente clássico.

Somente trocar o arquivo-fonte sem recompilar o servidor não altera o executável.
