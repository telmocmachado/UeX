# UeX — Ubuntu Experience for Windows

[English](README.md)

O UeX é um projeto experimental para abrir um desktop XFCE completo do Ubuntu sobre o Windows, utilizando WSL2 e TigerVNC, sem substituir o WSLg.

**Estado: pré-alpha (0.1.0 em desenvolvimento).** A prova de conceito funciona em um notebook com Ubuntu 26.04.1 LTS; o instalador e o comando UeX ainda não foram publicados.

## Objetivos
- Instalação simples e reproduzível, com dependências mínimas.
- Modos janela e tela cheia, com atalhos opcionais no Windows.
- Servidor VNC restrito ao localhost e desktop executado sem privilégios de root.
- Isolamento dos sockets X11 por namespace de montagem privado.
- Preservação do WSLg, de outras distribuições e das configurações do usuário.
- Personalização opcional VTA Edition, separada do núcleo.

## Uso previsto (ainda indisponível)
```bash
bash install.sh
uex --win
uex --full
uex --status
uex --stop
```

## Documentação
- [Arquitetura](docs/ARCHITECTURE.md)
- [Diagnóstico](docs/TROUBLESHOOTING.md)
- [Planejamento](ROADMAP.md)
- [Histórico](CHANGELOG.md)
- [Contribuições](CONTRIBUTING.md)

Licença do código: [MIT](LICENSE). Marcas e imagens de terceiros não são automaticamente abrangidas.

## Atalhos no Windows (experimental)

No terminal original do WSL, após a instalação, execute `uex --shortcut` para criar atalhos de janela, tela cheia e encerramento para a distribuição e o usuário Linux atuais. Execute `uex --remove-shortcut` antes de desinstalar. A interoperabilidade com Windows deve estar habilitada. A criação de atalhos ainda aguarda validação prática; use nomes de distribuição com letras ASCII, números, pontos, sublinhados ou hífens.

## Compatibilidade experimental com Linux Mint

Esta branch aceita Linux Mint com `ID_LIKE` contendo `ubuntu`. A versão experimental 0.3.0-dev-mint ainda exige testes de instalação, sessão gráfica e integração com Windows. LMDE não está incluído. A branch main permanece inalterada.
