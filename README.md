# 🐺 O Covil · Covilcord

**O ponto de encontro privado da guilda O Covil.** Uma alternativa ao Discord que roda na nossa própria máquina: sem nuvem de empresa, sem telemetria, sem plano pago e sem ninguém lendo as nossas conversas.

![License](https://img.shields.io/badge/license-AGPL--3.0-green)
![Node](https://img.shields.io/badge/node-18%20to%2026-brightgreen)
![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20Linux%20%7C%20macOS-lightgrey)

Uma pessoa roda o servidor. Todo o resto da guilda entra com um código. Mensagens, arquivos e voz nunca passam pela infraestrutura de terceiros.

![Tela de login do Covilcord com a identidade da guilda](docs/img/covil-login.png)

![Interface do chat do Covilcord com o tema da guilda](docs/img/covil-chat.png)

---

## Tutorial: como hostear o servidor do Covil

Hostear significa deixar o Covil no ar para a guilda entrar. Uma pessoa hospeda, todo o resto só abre o link e entra, sem instalar nada. Existem três jeitos de hospedar. Escolha o seu:

| Opção | Custo | Fica online | Dificuldade | Para quem serve |
|---|---|---|---|---|
| 1. No seu PC, com Cloudflare Tunnel | Grátis | Só enquanto o PC estiver ligado | Fácil | Testar hoje e usar nas noites de raid |
| 2. Oracle Cloud Always Free | Grátis para sempre | 24 horas, mesmo com o PC desligado | Média | O Covil oficial da guilda, sempre no ar |
| 3. Rede local, sem internet | Grátis | Só enquanto o PC estiver ligado | Muito fácil | Quem está na mesma casa ou no mesmo Wi-Fi |

### Antes de tudo: primeiro acesso e conta de administrador

Vale para as três opções. Depois de subir o servidor pela primeira vez:

1. Abra **https://localhost:3000** no navegador da máquina que hospeda. Na opção Oracle, abra o endereço público da máquina.
2. Na primeira vez o navegador mostra um aviso de certificado, dizendo que a conexão não é privada. É esperado, porque o certificado é gerado na própria máquina. Clique em **Avançado** e depois em **Prosseguir**.
3. Na tela de login, crie a conta com o nome de usuário **`admin`** e uma senha forte. O primeiro usuário chamado `admin` vira o dono do servidor, com todos os poderes. Faça esse cadastro antes de convidar qualquer pessoa.
4. Já dentro, crie os canais da guilda: na barra lateral, use o botão de criar canal. Faça canais de texto, como `geral` e `anuncios`, e canais de voz, como `raid` e `papo`.
5. Cada canal tem um **código de convite** nas configurações dele. É esse código, junto com o link do servidor, que você manda para os amigos entrarem.

---

### Opção 1: hostear no seu PC com o .exe e Cloudflare Tunnel

É o jeito mais rápido de colocar a guilda para dentro ainda hoje. O servidor roda no seu Windows e o Cloudflare Tunnel cria um link público seguro para os amigos entrarem de qualquer lugar, sem mexer no roteador e sem mostrar o seu IP.

**Instalar o Covilcord:**

1. Baixe o instalador direto neste link: [Covilcord-Setup.exe](https://github.com/renanmatheuslabrantes/Covilcord/releases/download/v1.0.0/Covilcord-Setup.exe). Ou abra a [página de releases](https://github.com/renanmatheuslabrantes/Covilcord/releases/latest) e baixe o **Covilcord-Setup.exe**.
2. Dê dois cliques no arquivo baixado.
3. Se aparecer a tela azul do SmartScreen dizendo que o Windows protegeu o computador, clique em **Mais informações** e depois em **Executar assim mesmo**. O aviso aparece porque o instalador não tem assinatura digital.
4. Siga o instalador clicando em **Avançar**. Não pede senha de administrador e já traz tudo dentro dele.
5. Abra o Covilcord pelo atalho na Área de Trabalho. Uma janela preta do servidor abre e fica aberta. **Não feche essa janela**, é ela que mantém o Covil no ar.
6. O navegador abre sozinho em **https://localhost:3000**. Faça o primeiro acesso e cadastre o `admin`, como explicado no começo do tutorial.

**Abrir o link público com o Cloudflare Tunnel:**

1. Baixe o programa gratuito **cloudflared**. O jeito mais simples no Windows: abra o terminal, aperte **Windows + R**, digite `cmd` e Enter, e rode:

   ```
   winget install cloudflare.cloudflared
   ```

   Se preferir baixar manualmente, está em https://developers.cloudflare.com/cloudflare-one/connections/connect-networks/downloads/
2. Com o Covilcord aberto e rodando, no terminal rode este comando:

   ```
   cloudflared tunnel --url https://localhost:3000 --no-tls-verify
   ```

3. Espere alguns segundos. O terminal mostra um link público parecido com `https://alguma-coisa.trycloudflare.com`. Esse é o endereço do seu Covil na internet.
4. Deixe essa janela do terminal aberta também. Fechou o terminal, o link cai.

**Chamar a guilda:**

1. No Covilcord, abra as configurações do canal que você quer compartilhar e copie o **código de convite**.
2. Mande para os amigos o link público do túnel junto com o código de convite. Exemplo de mensagem: "Galera, o Covil está no ar: https://alguma-coisa.trycloudflare.com , código do canal geral: XXXXXX. Abre o link, cria sua conta e digita o código."
3. Cada amigo abre o link no navegador, cria a própria conta com nome e senha, sem e-mail, digita o código e já está dentro. Funciona no celular e não precisa instalar nada.

**O que acontece quando desliga o PC:**

1. O Covil sai do ar na hora. Quem estiver dentro é desconectado e ninguém novo consegue entrar.
2. As mensagens, contas e canais **não se perdem**. Ficam salvos na pasta `%APPDATA%\Covilcord` e voltam quando você abrir de novo.
3. Ao ligar de novo, abra o Covilcord, rode o comando do túnel outra vez e **mande o link novo para a guilda**, porque o link muda a cada reinício do túnel.

---

### Opção 2: hostear 24 horas na Oracle Cloud Always Free

É o Covil oficial da guilda: fica no ar dia e noite, com link fixo, mesmo com o seu PC desligado, e sem pagar nada. Dá um pouco mais de trabalho na primeira vez, depois é só usar.

**Criar a conta e a máquina:**

1. Crie a conta em https://www.oracle.com/cloud/free/ . O cadastro pede cartão de crédito só para verificação, sem cobrança.
2. Na escolha da região, selecione **São Paulo**. Essa escolha é permanente, não dá para trocar depois, e São Paulo é a região mais perto da guilda, então a voz fica com menos atraso.
3. No painel da Oracle, crie uma instância de computação com o formato **VM.Standard.A1.Flex**, que é a máquina ARM gratuita: 2 núcleos e 12 GB de memória estão dentro do limite Always Free.
4. Escolha a imagem **Ubuntu** mais recente e baixe a chave SSH que a Oracle gerar. Guarde essa chave, é com ela que você entra na máquina.
5. Se aparecer erro de falta de capacidade ARM, não desanime: tente de novo em outro horário ou outro dia. É comum na região de São Paulo.
6. Anote o **IP público** da máquina que aparece no painel.

**Abrir as portas:**

O Covil usa a porta 3000 e, com domínio, a 443 do HTTPS. É preciso liberar nos dois lugares:

1. No painel da Oracle, abra a rede da máquina, a **VCN**, entre na lista de segurança, a Security List, e adicione regras de entrada, Ingress Rules, liberando TCP nas portas **3000** e **443** para qualquer origem, 0.0.0.0/0.
2. Dentro da máquina, libere também no firewall do Ubuntu. Depois de entrar por SSH, rode:

   ```
   sudo iptables -I INPUT -p tcp --dport 3000 -j ACCEPT
   sudo iptables -I INPUT -p tcp --dport 443 -j ACCEPT
   sudo netfilter-persistent save
   ```

**Instalar e rodar o Covilcord:**

1. Entre na máquina por SSH usando a chave baixada. No Windows, o terminal já tem SSH: `ssh -i caminho-da-chave.key ubuntu@IP-DA-MAQUINA`.
2. Instale o Node.js 22 e o Git:

   ```
   curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
   sudo apt install -y nodejs git
   ```

3. Baixe o Covilcord e instale as dependências:

   ```
   git clone https://github.com/renanmatheuslabrantes/Covilcord.git
   cd Covilcord
   npm ci --omit=dev
   ```

4. Rode o servidor de um jeito que ele continue no ar mesmo fechando o terminal e volte sozinho se a máquina reiniciar. O jeito mais simples é o PM2:

   ```
   sudo npm install -g pm2
   pm2 start server.js --name covilcord
   pm2 save
   pm2 startup
   ```

   O último comando mostra uma linha para copiar e colar no terminal. Cole e aperte Enter. Quem preferir pode usar um serviço do systemd no lugar do PM2, o resultado é o mesmo.
5. Abra no navegador `https://IP-DA-MAQUINA:3000`, aceite o aviso de certificado e cadastre o `admin`, como no começo do tutorial.
6. Gere o código de convite do canal e mande o endereço para a guilda. Nesse ponto já funciona.

**Domínio e HTTPS, para o link ficar bonito e fixo:**

1. Registre um domínio, por exemplo no Registro.br, ou use um subdomínio gratuito de um domínio que a guilda já tenha.
2. No painel do domínio, crie um registro **A** apontando para o IP público da máquina.
3. Instale o Caddy na máquina, que cuida do certificado HTTPS sozinho e de graça, e configure ele para passar as visitas para a porta 3000 do Covilcord. O passo a passo detalhado está no [GUIDE.md](GUIDE.md).
4. Com o domínio funcionando, os amigos entram por um endereço fixo e bonito, sem aviso de certificado.

Aviso honesto: máquina muito ociosa por 7 dias pode ser recolhida pela Oracle. Com o uso normal da guilda isso não deve acontecer, e os backups do Covil protegem os dados de qualquer jeito.

---

### Opção 3: rede local, só para quem está na mesma casa

Para jogar junto na mesma casa ou no mesmo Wi-Fi, nem precisa de internet.

1. Instale e abra o Covilcord no PC que vai hospedar, como na opção 1, e cadastre o `admin`.
2. Descubra o IP local desse PC: abra o terminal, rode `ipconfig` e anote o endereço IPv4, parecido com `192.168.0.10`.
3. Quem estiver na mesma rede abre no navegador `https://192.168.0.10:3000`, trocando pelo IP anotado, aceita o aviso de certificado, cria a conta e digita o código de convite.
4. Se o Windows perguntar sobre o firewall na primeira abertura, permita o acesso na rede privada.
5. Quem está fora da casa não alcança esse endereço. Para a guilda de fora, use a opção 1 ou a 2.

---

### Voz

1. Entre em um canal de voz clicando nele.
2. Na primeira vez, o navegador pede permissão para usar o microfone. Clique em **Permitir**. Se bloquear sem querer, clique no cadeado ao lado do endereço no navegador e libere o microfone.
3. Use os botões da barra inferior para silenciar, ensurdecer e compartilhar a tela.
4. Na mesma rede, a voz funciona de imediato. Entre casas diferentes, algumas conexões de internet atrapalham a voz. Nesse caso o ideal é configurar um servidor **TURN**, que ajuda a voz a atravessar as redes. O coturn é gratuito, roda bem na mesma máquina da Oracle, e o passo a passo está no [GUIDE.md](GUIDE.md).

### Onde ficam os dados e backup

1. No Windows, tudo fica na pasta `%APPDATA%\Covilcord`: contas, mensagens, canais, arquivos e configurações. Para abrir, aperte **Windows + R**, digite `%APPDATA%\Covilcord` e Enter.
2. Para backup manual, feche o Covilcord, copie a pasta inteira para um lugar seguro e abra de novo.
3. O Covilcord tem backup integrado nas configurações de administrador, com agendamento e restauração. Vale ativar, principalmente na Oracle.
4. Desinstalar o programa não apaga a pasta de dados.

### Como atualizar

1. No Windows: baixe o instalador mais recente na [página de releases](https://github.com/renanmatheuslabrantes/Covilcord/releases/latest), feche o Covilcord e rode o instalador novo por cima do antigo. Os dados continuam intactos.
2. Na Oracle: entre por SSH, rode `cd Covilcord && git pull && npm ci --omit=dev` e depois `pm2 restart covilcord`.
3. Faça backup antes de atualizar, por segurança.

### Problemas comuns

**A porta 3000 já está em uso.** Outro programa está usando a porta, ou o Covilcord já está aberto em outra janela. Feche a janela duplicada e tente de novo. Se continuar, reinicie o computador.

**O navegador reclama do certificado.** Clique em **Avançado** e **Prosseguir**. Acontece porque o certificado é gerado na própria máquina. Quem entra pelo link do túnel ou pelo domínio com HTTPS não vê esse aviso.

**O Windows bloqueou o instalador.** É o SmartScreen. Clique em **Mais informações** e **Executar assim mesmo**.

**Meu amigo não consegue conectar.** Confira nesta ordem: o PC que hospeda está ligado, a janela do servidor está aberta, o túnel está rodando, e o link enviado é o link atual do túnel, não um antigo. Na Oracle, confira se as portas 3000 e 443 estão liberadas na VCN e no firewall da máquina.

**O amigo entra, mas a voz não funciona.** Libere o microfone no navegador e, se persistir entre casas diferentes, configure o servidor TURN como explicado na parte de voz.

**Esqueci a senha do admin.** Guarde a senha em lugar seguro desde o cadastro. A recuperação exige mexer direto no banco de dados, como explicado no [GUIDE.md](GUIDE.md).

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
