# 🐺 O Covil · Covilcord

**O ponto de encontro privado da guilda O Covil.** Uma alternativa ao Discord que roda na nossa própria máquina: sem nuvem de empresa, sem telemetria, sem plano pago e sem ninguém lendo as nossas conversas.

![License](https://img.shields.io/badge/license-AGPL--3.0-green)
![Node](https://img.shields.io/badge/node-18%20to%2026-brightgreen)
![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20Linux%20%7C%20macOS-lightgrey)

Uma pessoa roda o servidor. Todo o resto da guilda entra com um código. Mensagens, arquivos e voz nunca passam pela infraestrutura de terceiros.

![Tela de login do Covilcord com a identidade da guilda](docs/img/covil-login.png)

![Interface do chat do Covilcord com o tema da guilda](docs/img/covil-chat.png)

---

## Baixar e rodar no Windows

### Opção 1: instalador .exe (recomendado)

1. Baixe o **Covilcord-Setup.exe** na página de releases: https://github.com/renanmatheuslabrantes/Covilcord/releases/latest
2. Execute o instalador. Ele não pede permissão de administrador e já traz o Node embutido, então não precisa instalar nada antes.
3. Se o Windows SmartScreen mostrar um aviso, clique em **Mais informações** e depois em **Executar assim mesmo**. O aviso aparece porque o instalador não tem assinatura digital.
4. Abra pelo atalho **Covilcord** na Área de Trabalho ou no Menu Iniciar. O navegador abre sozinho em **https://localhost:3000**.
5. O aviso de certificado na primeira abertura é esperado. Clique em **Avançado** e depois em **Prosseguir**.
6. Cadastre-se com o usuário **`admin`**, que é quem ganha os poderes de administrador. Crie os canais da guilda e pronto.

Os dados do servidor ficam em `%APPDATA%\Covilcord` e não são apagados ao desinstalar. Fechar a janela do servidor tira o Covil do ar até você abrir de novo.

### Opção 2: ZIP do código

1. Nesta página do GitHub, clique em **Code** e depois em **Download ZIP**.
2. Extraia a pasta onde quiser, por exemplo na Área de Trabalho.
3. Clique duas vezes em **`Start Haven.bat`**. Se o Node.js não estiver instalado, ele pergunta e instala sozinho: é só apertar **Y**, fechar a janela e clicar no Start de novo.
4. Quando aparecer que o servidor está rodando, abra **https://localhost:3000** no navegador.
5. O aviso de certificado na primeira abertura é esperado. Clique em **Avançado** e depois em **Prosseguir**.
6. Cadastre-se com o usuário **`admin`**, que é quem ganha os poderes de administrador. Crie os canais da guilda e pronto.

Os dados ficam salvos na sua máquina, na pasta do aplicativo. Fechar a janela do servidor tira o Covil do ar até você abrir de novo.

**Linux e macOS:** com Docker, rode `docker run -d -p 3000:3000 -v haven_data:/data ghcr.io/ancsemi/haven:latest`, ou sem Docker, `npm install` e `npm start` nesta pasta. O guia completo está em [GUIDE.md](GUIDE.md).

---

## Como os amigos entram

Quem roda o servidor compartilha o endereço e o **código de entrada** de um canal. Cada pessoa abre o link no navegador, cria a própria conta com nome de usuário e senha, sem e-mail e sem verificação, e já está dentro. Não precisa instalar nada, e funciona no celular.

Para amigos de fora da sua rede entrarem, o servidor precisa estar alcançável pela internet. As opções, da mais simples para a mais completa:

- **Cloudflare Tunnel:** o próprio Covil tem suporte integrado em Configurações, Admin do servidor. Ele gera um endereço público seguro sem mexer no roteador e sem expor o seu IP.
- **Abrir a porta no roteador:** funciona, mas expõe o IP da sua casa. Prefira o túnel.
- **Servidor na nuvem:** veja a opção gratuita abaixo. Fica online 24 horas, mesmo com o seu PC desligado.

---

## Voz e compartilhamento de tela

- Chat de voz ponto a ponto: o áudio vai direto entre os participantes, sem passar pelo servidor. Volume por usuário, silenciar, ensurdecer e supressão de ruído.
- Compartilhamento de tela com várias pessoas ao mesmo tempo, ótimo para mostrar build, rota de farm ou o boss da raid.
- Na mesma rede, a voz funciona de imediato. Para a voz funcionar bem entre redes diferentes, principalmente com quem entra pelo celular, o ideal é configurar um servidor **TURN** em Configurações, Admin, Voz e Conectividade. O coturn é gratuito e pode rodar junto com o Covil. O passo a passo está no [GUIDE.md](GUIDE.md).

---

## O que mais tem aqui

- Canais de texto, tópicos, respostas, reações, mensagens fixadas, menções, enquetes e busca.
- Mensagens diretas com **criptografia de ponta a ponta**: nem quem hospeda o servidor consegue ler.
- Figurinhas e emojis personalizados, cargos com permissões por canal, moderação completa e registro de auditoria.
- Bots e webhooks com API REST.
- Backups integrados, agendados ou sob demanda, com restauração.
- Importação do histórico de um servidor do Discord e ponte bidirecional com um canal do Discord, para quem ainda não migrou continuar conversando com a guilda.
- 8 idiomas incluídos, com a interface em português.

---

## Tema da guilda

O Covilcord já nasce com a cara da guilda O Covil: preto profundo, dourado, o lobo no escudo, fundo do New World na tela de login e títulos na fonte medieval Crusades, os mesmos assets do [site da guilda](https://ocovilmmorpg.lovable.app/). Quem entrar novo já cai nesse tema.

Os outros temas continuam disponíveis nas configurações de cada usuário. O administrador pode trocar o tema padrão em Admin, Branding, quando quiser.

---

## Deixar online de graça: Oracle Cloud Always Free

Para o Covil ficar no ar 24 horas sem custo, a melhor opção é a **Oracle Cloud Always Free**: uma máquina virtual ARM com 2 núcleos, 12 GB de memória, 200 GB de disco e 10 TB de tráfego por mês, sem prazo para acabar. Isso sobra para o Covil e ainda roda o servidor de voz TURN na mesma máquina.

Os poréns, sendo honesto:

- O cadastro pede cartão de crédito para verificação, mesmo sem cobrar.
- A região escolhida no cadastro é permanente, então escolha **São Paulo**.
- Às vezes falta capacidade ARM na região e é preciso tentar de novo outro dia.
- Máquina muito ociosa por 7 dias pode ser recolhida pela Oracle. Com o uso normal da guilda não deve ser problema, e os backups integrados protegem os dados.

As hospedagens gratuitas de aplicativo, como Render, Railway e Koyeb, não servem bem aqui: elas dormem depois de minutos sem uso e não guardam os dados direito.

---

## Créditos

O Covilcord é um fork do **[Haven](https://github.com/ancsemi/Haven)**, criado por ancsemi e contribuidores, com tradução para português, a identidade visual da guilda O Covil e ajustes para o nosso uso. Todo o mérito da base é do projeto original.

## Licença

AGPL-3.0. Gratuito para usar, modificar e compartilhar. Se você publicar uma versão modificada como serviço de rede, deverá disponibilizar o código-fonte. Consulte [LICENSE](LICENSE).

---

<p align="center">
  <b>🐺 O Covil</b>. Porque as conversas da guilda pertencem à guilda.
</p>
