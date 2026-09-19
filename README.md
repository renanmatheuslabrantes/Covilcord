# ⬡ O COVIL

**Uma alternativa privada ao Discord que roda na sua própria máquina.** Sem nuvem,
sem conta de empresa, sem telemetria e sem plano pago. Gratuito para sempre.

![Version](https://img.shields.io/github/v/release/ancsemi/Haven?label=version&color=blue)
![License](https://img.shields.io/badge/license-AGPL--3.0-green)
![Node](https://img.shields.io/badge/node-18%20to%2026-brightgreen)
![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20Linux%20%7C%20macOS-lightgrey)

Uma pessoa roda o servidor. Todos os outros entram com um código. Mensagens, arquivos
e voz nunca passam pela infraestrutura de terceiros.

<img width="1917" height="948" alt="Interface de chat do O Covil" src="https://github.com/user-attachments/assets/0c85ca6c-f811-43db-a26b-9b66c418830e" />

---

## Comece em cerca de um minuto

**Docker**

```bash
docker run -d -p 3000:3000 -v haven_data:/data ghcr.io/ancsemi/haven:latest
```

**Windows**, sem Docker: baixe o arquivo zip, extraia-o e clique duas vezes em
**`Start Haven.bat`**. Ele instala o Node.js automaticamente se necessário.

**Linux / macOS**, no Docker: `chmod +x start.sh && ./start.sh`

Depois abra `https://localhost:3000`, cadastre-se com o usuário `admin`, crie um
canal e compartilhe o código. O aviso de certificado na primeira abertura é esperado;
clique em **Avançado** e depois em **Prosseguir**.

[Deploy em um clique na nuvem pelo Zeabur](https://zeabur.com/templates?repoURL=https://github.com/ancsemi/Haven) · [pelo RepoCloud](https://repocloud.io/details/Haven/) · [guia completo de instalação](GUIDE.md)

---

## Três formas de entrar

| | |
|---|---|
| 🖥️ **[O Covil Desktop](https://github.com/ancsemi/Haven-Desktop/releases/latest)** | Windows e Linux. Compartilhamento de áudio por aplicativo, troca de dispositivo durante a chamada, notificações nativas e suporte à bandeja do sistema. Também pode **rodar o servidor**. |
| 📱 **[O Covil para Android](https://play.google.com/store/apps/details?id=com.havenapp.mobile&gl=US)** | Disponível no Google Play. Aplicativo nativo, não um simples wrapper web. Chat completo, voz e notificações push. Desenvolvido por [Amnibro](https://github.com/Amnibro). |
| 🌐 **Qualquer navegador** | Nada para instalar. Envie um link e a pessoa já pode entrar. Funciona em celulares. |

Os aplicativos e o navegador conversam com o mesmo servidor e exibem o mesmo conteúdo,
então ninguém precisa instalar nada para participar.

**Quer conhecer antes?** O [servidor da comunidade](https://haven.moviethingy.xyz/?invite=da0b9be7)
está aberto; não é necessário código, basta se cadastrar. Hospedado por voluntários,
com agradecimentos a MutantRabbit.

---

## Por que usar

| | Discord | O Covil |
|---|---------|-------|
| Hospedagem | Nuvem deles | Sua máquina |
| Conta | E-mail e telefone | Sem e-mail, sem verificação |
| Suas mensagens | Armazenadas pela Discord Inc. | Nunca saem do seu servidor |
| Custo | Nitro e impulsos | Gratuito, sem plano pago |
| Telemetria | Análises e rastreamento | Nenhuma |
| Código-fonte | Fechado | Aberto, AGPL-3.0 |

---

## O que você recebe

**Vindo do Discord**

- **Importe todo o histórico do seu servidor** de dentro do O Covil. Todos os canais,
  tópicos, publicações de fórum, reações, mensagens fixadas e anexos. Cole um token,
  escolha um servidor e pronto.
- **Ferry, uma ponte bidirecional com o Discord.** As mensagens passam nos dois sentidos
  entre um canal do O Covil e um canal do Discord, usando o nome real de cada pessoa.
  Amigos que ainda não estão prontos para sair do Discord continuam conversando com quem saiu.

**Conversas**

- Chat de voz ponto a ponto, para que o áudio nunca passe pelo servidor. Volume por
  usuário, silenciar, ensurdecer, supressão de ruído e indicadores de fala.
- Compartilhamento de tela com várias pessoas ao mesmo tempo em uma grade. Festas para
  assistir juntos também funcionam.
- Ouça junto com reprodução sincronizada do Spotify, YouTube e SoundCloud, ou use um
  reprodutor de música diretamente no canal de voz.
- Tópicos, respostas, reações, mensagens fixadas, edição, menções, enquetes, busca,
  prévias de links, blocos de código e spoilers.
- Mensagens diretas com **criptografia de ponta a ponta**. As chaves privadas nunca saem
  do navegador, então nem mesmo quem hospeda o servidor pode lê-las.
- Presença detalhada para mostrar o que as pessoas estão jogando ou ouvindo, via Steam,
  Last.fm ou Spotify. Desativada até ser ligada e nunca gravada no banco de dados.

**Do seu jeito**

- 26 temas integrados, seletor de cores, ciclo RGB e efeitos visuais combináveis,
  como CRT, chuva da Matrix e neve.
- Sistema de plugins e temas, para adicionar os seus sem precisar criar um fork.
- Figurinhas e emojis personalizados, personas (envie mensagens como outro personagem),
  soundboard e formatos e bordas de avatar.
- Marca do servidor, opções de layout da barra lateral e controles de tamanho e densidade da fonte.
- 8 idiomas incluídos, traduzidos pela comunidade.

**Administração**

- **Atualizações em um clique dentro do aplicativo.** O Covil faz um backup antes da
  atualização e reinicia sozinho.
- **Backups integrados**, agendados ou sob demanda, com restauração.
- **Login único** via OpenID Connect, permitindo usar Authentik, Keycloak, Authelia e Auth0.
- **Bots e webhooks** com uma API REST. Envie mensagens, reproduza sons, registre comandos
  slash, entre em canais de voz e receba callbacks assinados.
- Cargos com permissões por canal. Expulsão, silenciamento temporário, banimento, banimento
  por IP, modo lento, filtro de links do automod, registro de auditoria e API de moderação.
- Contas de convidado, links de convite e códigos de entrada por canal com rotação automática.
- Notificações push, incluindo UnifiedPush para quem prefere não usar o Google.
- Suporte integrado a Cloudflare e LocalTunnel, para que amigos possam acessar sem
  redirecionamento de portas.
- Senhas com Bcrypt, autenticação JWT, HTTPS, MFA, logins limitados por taxa e reserva de
  espaço em disco para evitar que um disco cheio trave o servidor.

<img width="1917" height="911" alt="O Covil com temas aplicados" src="https://github.com/user-attachments/assets/79b62980-0822-4e9d-b346-c5a93de95862" />

---

## Documentação

Tudo em detalhes está no **[GUIDE.md](GUIDE.md)**: instalação, Docker, acesso remoto
(redirecionamento de portas, Tailscale, Cloudflare Tunnel e proxies reversos), temas,
voz e TURN, importação do Discord, Ferry, criptografia, backups, configuração,
traduções, API de bots e solução de problemas.

As notas de versão estão em [CHANGELOG.md](CHANGELOG.md).

---

## Contribuição

Issues e pull requests são bem-vindos, incluindo traduções e temas. Ao relatar um
bug, informe também a versão retornada por `https://seu-servidor:3000/api/version`.

## Licença

AGPL-3.0. Gratuito para usar, modificar e compartilhar. Se você publicar uma versão
modificada como serviço de rede, deverá disponibilizar seu código-fonte. Consulte [LICENSE](LICENSE).

---

<p align="center">
  <b>⬡ O Covil</b>. Porque suas conversas pertencem a você.
</p>
