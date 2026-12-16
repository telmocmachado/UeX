# UeX — Ubuntu Experience for Windows

[English](README.md)

O UeX abre um desktop XFCE no Windows utilizando WSL2 e TigerVNC, preservando o WSLg nativo.

**Estado: 0.3.0-alpha — experimental, não destinado à produção.** Testes funcionais manuais foram aprovados no Ubuntu 26.04 e no Linux Mint 27 baseado no Ubuntu, em um único equipamento. A versão consolidada ainda exige teste de regressão em instalação limpa.

## Instalação

Requer WSL2 com WSLg, usuário Linux normal com acesso sudo e Ubuntu ou Linux Mint baseado no Ubuntu. LMDE não é suportado. Outras versões ainda não foram validadas. Baixe e extraia o código-fonte e execute:

```bash
bash tests/check-syntax.sh
bash install.sh
uex --doctor
uex --win
```

A primeira inicialização poderá solicitar senha VNC e autenticação sudo. Use também `uex --full`, `uex --stop`, `uex --restart`, `uex --status` e `uex --help`.

## Integração com Windows

No terminal original do WSL, execute `uex --shortcut` para criar atalhos de janela, tela cheia e encerramento por distribuição e usuário. A interoperabilidade com Windows deve estar habilitada. Os nomes de distribuição aceitam letras ASCII, números, pontos, sublinhados e hífens. A remoção automática é uma falha conhecida; remova manualmente os atalhos correspondentes se necessário.

## Validação e limitações

- [Validação Ubuntu](docs/VALIDATION-UBUNTU.md)
- [Validação Linux Mint](docs/VALIDATION-LINUX-MINT.md)
- [Problemas conhecidos](docs/KNOWN-ISSUES.md)
- [Arquitetura](docs/ARCHITECTURE.md)
- [Diagnóstico](docs/TROUBLESHOOTING.md)
- [Planejamento](ROADMAP.md)
- [Histórico](CHANGELOG.md)
- [Contribuições](CONTRIBUTING.md)

Áudio, vídeo, microfone pelo navegador e área de transferência bidirecional foram testados manualmente. Vídeo fluido até 1440p, com leves travamentos em 2160p. A renderização VNC é por software; a aceleração nativa do WSLg é independente. Recomenda-se uma sessão VNC por vez (porta fixa 5902). Chrome e imagens VTA não estão incluídos. Utilize imagens de distribuição confiáveis.

Para desinstalar, encerre o UeX e execute `bash uninstall.sh` na pasta do código-fonte. Configurações pessoais e pacotes da distribuição são preservados; confira os atalhos Windows manualmente.

## Licença

[MIT](LICENSE). Software, marcas e imagens de terceiros mantêm seus respectivos direitos. O UeX é independente e não é produto oficial do Ubuntu, Linux Mint, Microsoft ou Kali Linux.
