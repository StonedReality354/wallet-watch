# Wallet Watch: Perguntas frequentes

## O essencial

### O que é o Wallet Watch?
O Wallet Watch é um painel privado das suas despesas. Importa os seus extratos bancários e ele mostra para onde vai o seu dinheiro: despesas por categoria, mês a mês e semana a semana, comparadas com os seus rendimentos. Também pode acompanhar orçamentos e metas de poupança.

### Preciso de uma conta ou de uma subscrição?
Não. Não há registo, nem conta, nem subscrição. O Wallet Watch é gratuito e funciona inteiramente no seu telemóvel.

### Liga-se ao meu banco?
Não. O Wallet Watch nunca se liga ao seu banco nem a mais nada. É o próprio utilizador que descarrega os extratos do banco e escolhe quais importar.

### Em que telemóveis funciona?
No Android 11 ou mais recente. É instalado a partir do ficheiro APK da página de versões do projeto no GitHub, e as versões seguintes instalam-se como atualizações, sem perder os seus dados.

### O que mostram os dados de exemplo?
Até importar os seus próprios extratos, o painel mostra valores inventados para que veja como tudo funciona. Uma etiqueta de «Dados de exemplo» junto ao título de cada secção lembra-o disso. Ao importar os seus próprios extratos, os dados de exemplo são substituídos.

---

## Importar os seus extratos

### Que ficheiros posso importar?
- **Extratos bancários em PDF**, incluindo os protegidos por palavra-passe.
- **Ficheiros CSV** descarregados do seu banco.
- **Ficheiros Excel** (.xlsx) descarregados do seu banco. Um ficheiro .xls antigo tem de ser guardado primeiro como .xlsx ou CSV.
- **Ficheiros OFX, QFX e QBO**, a transferência que muitos bancos disponibilizam para Quicken, QuickBooks ou Microsoft Money. As datas, os valores e o dinheiro que entra ou sai são lidos exatamente destes ficheiros.
- **Ficheiros QIF**, o formato antigo do Quicken que muitos bancos ainda disponibilizam.

Pode escolher até 12 ficheiros de cada vez. Cada ficheiro pode ter até 20 MB.

### Como importo?
Toque em **Importar** no topo do painel e escolha os seus ficheiros. Num computador, também pode largar os ficheiros em qualquer ponto da página. Com dados CSV, OFX ou QIF, também pode colar o conteúdo do ficheiro na caixa em **Usar os seus próprios dados** e tocar em **Carregar dados colados**.

### Posso verificar o que vai ser importado antes de ser guardado?
Sim. Cada importação abre um ecrã de revisão com as transações encontradas, e nada é guardado até confirmar. Nesse ecrã pode:
- desmarcar qualquer transação que não queira;
- corrigir uma categoria mal adivinhada;
- escolher em que conta ficam as transações;
- escolher **Adicionar aos meus dados** ou **Substituir os meus dados**.

### O que acontece com um PDF protegido por palavra-passe?
O Wallet Watch pede a palavra-passe. Escolha **Abrir** para ler o ficheiro, ou **Ignorar este ficheiro** para o deixar de fora e continuar com os outros. A palavra-passe serve apenas para abrir o ficheiro. Nunca é guardada.

### Posso parar uma importação a meio?
Sim. Feche a janela «A ler os extratos» ou use o gesto Voltar do telemóvel. A leitura para de imediato e nada dessa importação é guardado.

### E se importar o mesmo extrato duas vezes?
O Wallet Watch reconhece as transações que já estão nos seus dados, mesmo as que mudou de nome. Aparecem assinaladas no ecrã de revisão e desmarcadas, por isso nada é adicionado duas vezes.

### Porque é que não consegue ler alguns PDF?
Os extratos digitalizados, que são imagens de páginas, não têm texto que o Wallet Watch possa ler. Descarregue antes o extrato do seu banco em PDF, CSV, Excel, OFX ou QIF.

### O que precisa um ficheiro CSV ou Excel?
Cada transação precisa de uma data, uma descrição e um valor:
- uma coluna de comerciante ou beneficiário pode servir de descrição;
- uma coluna de débitos pode servir de valor;
- se o ficheiro tiver uma coluna de categoria, o Wallet Watch usa-a; caso contrário, adivinha cada categoria a partir da descrição;
- num ficheiro Excel, é lida cada folha com estas colunas, e as linhas acima dos nomes das colunas são ignoradas.

### Como são calculados os rendimentos?
O dinheiro que entra é dividido entre **Salário** e **Trabalho extra**, ou pelas categorias de rendimentos que criar. Algum dinheiro que entra não conta como rendimento:
- **Transferências e pagamentos de cartão** ficam fora dos rendimentos.
- **Os reembolsos** também não são rendimentos. Cada um reduz a despesa na categoria do que foi comprado.
- **Os juros de poupança** ficam de fora. Cada importação indica quantos pagamentos de juros deixou de fora, para que os possa adicionar se quiser que contem.

### Posso adicionar transações à mão?
Sim. Em **Usar os seus próprios dados**, **Adicionar despesa ou rendimento** permite registar uma despesa, um rendimento ou um reembolso. Escolhe a data, a descrição, a categoria e o valor, e a conta se tiver mais do que uma.

---

## Usar o painel

### Como escolho as datas apresentadas?
Use os botões no topo: **30 dias**, **3 meses**, **6 meses**, **12 meses**, **Este ano** ou **Tudo**. Também pode escrever as suas próprias datas de início e de fim. Todas as secções do painel são atualizadas.

### Como oculto ou mostro categorias?
Toque nas etiquetas de categoria perto do topo do painel. Uma categoria oculta fica fora de todos os gráficos e totais até voltar a tocar nela.

### O que mostra cada secção?

**Maiores despesas**
As suas quatro maiores categorias de despesa nas datas escolhidas, cada uma com a sua parte da despesa e o seu valor semanal. A despesa total, as médias mensal e semanal e a sua maior categoria aparecem junto de **Despesa mensal por categoria**.

**Objetivos**
Os seus orçamentos de despesas e metas de poupança, cada um com o seu progresso. Veja «Objetivos e orçamentos» mais abaixo.

**Despesa mensal por categoria**
Um gráfico de barras empilhadas para cada mês:
- Passe o cursor ou toque num mês para ver o detalhe.
- Toque numa categoria acima do gráfico para a ocultar ou mostrar.
- A linha vermelha tracejada são os seus rendimentos. Um interruptor junto a «Rendimentos» mostra ou oculta a linha.

**Rendimentos**
O dinheiro que entra face a tudo o que gastou:
- quatro caixas: Rendimentos, Gasto, Sobra e a parte dos rendimentos que guardou;
- um gráfico circular com a parte de cada tipo de rendimento (toque ou passe o cursor sobre uma fatia ou uma linha para a destacar);
- **Mostrar gráfico**: um gráfico dos rendimentos mês a mês;
- **Mostrar transações**: os seus rendimentos recebidos, onde pode mudar a categoria de cada pagamento ou criar uma nova categoria de rendimentos.

**Para onde foi**
A parte da sua despesa de cada categoria. Alterne entre as vistas **Círculo**, **Barra** e **Mapa em árvore**, e toque numa categoria para ver as suas transações.

**Resumo semanal**
A despesa semana a semana, com a sua semana média e os seus rendimentos assinalados. Também mostra a despesa média de cada dia da semana e quanto sobra por semana. As semanas vão de segunda a domingo.

**Semana a semana**
As suas semanas completas mais recentes (até oito), cada uma dividida por categoria e comparada com a sua semana média:
- as semanas acima da média aparecem a vermelho, com quanto gastou a mais;
- as semanas abaixo da média aparecem a verde, com quanto gastou a menos.

**Transações**
Todas as transações das datas escolhidas. Pode:
- pesquisar as descrições;
- filtrar por categoria;
- mudar a categoria de qualquer transação;
- mudar o nome de uma transação (ver abaixo).

### Posso mudar o nome de uma transação?
Sim. Mude o nome de uma só transação, ou marque **Mudar também o nome de transações semelhantes** para mudar o nome de todas as transações cuja descrição contenha o texto que escolher. Por exemplo, pode mudar de uma só vez o nome de todos os carregamentos de um passe de transportes.

---

## Categorias

### Que categorias vêm incluídas?
**Despesas:** Alimentação, Transportes, Lazer, Subscrições, Compras, Contas, Saúde, Habitação, Poupança, Investimentos, Empréstimos, Cartões de crédito e Outros.
**Rendimentos:** Salário e Trabalho extra.

### Posso criar as minhas próprias categorias?
Sim. Pode criar até 30, cada uma com o seu nome, ícone e cor. Ao criar uma, escolhe se é de **Despesas** ou de **Rendimentos**. Pode adicionar uma categoria a partir de qualquer um destes sítios:
- **Definições → As suas categorias → Adicionar categoria**;
- a ligação **Adicionar uma categoria personalizada** em Para onde foi;
- a ligação **Adicionar uma categoria de rendimentos** acima dos seus rendimentos recebidos;
- **Nova categoria de rendimentos…** no fim da lista de categorias de um rendimento. Isto move esse pagamento para a nova categoria.

As suas categorias aparecem em todos os gráficos, listas e exportações, tal como as incluídas.

### O que acontece se eliminar uma das minhas categorias?
- As suas despesas passam para **Outros**.
- Os seus rendimentos passam para **Trabalho extra**.

Antes de eliminar o que quer que seja, é-lhe dito quantas transações vão ser movidas.

---

## Objetivos e orçamentos

### Que tipos de objetivos posso definir?
Toque em **Definir um objetivo** para adicionar qualquer um dos dois tipos:
- **Orçamento de despesas:** um limite para uma categoria por semana, mês ou ano, um orçamento por categoria. É comparado com a semana, o mês ou o ano que inclui o fim das datas escolhidas.
- **Meta de poupança:** um valor a atingir, com nome, uma data de início e uma data de fim opcional. Pode ter até três. O dinheiro colocado em Poupança entre essas datas conta para elas. Se tiver mais do que uma meta de poupança, a mais antiga é preenchida primeiro.

Uma linha fina na barra de progresso de cada objetivo mostra onde estaria a um ritmo constante. Pode editar ou eliminar um objetivo a qualquer momento.

---

## Contas

### Posso manter separadas contas bancárias diferentes?
Sim. Pode ter até 12 contas:
- adicione uma com o botão **+** no topo;
- escolha uma conta ao importar, para que os extratos fiquem nela;
- dê um nome a cada conta nas Definições.

### Posso ver todas as minhas contas juntas?
Sim. **Combinar contas** mostra-as como uma só, e **Separar contas** volta a separá-las. Também pode mostrar ou ocultar cada conta. Se as suas contas estiverem em moedas diferentes, ao combiná-las é pedida uma taxa de câmbio para cada uma e tudo é apresentado numa só moeda a essas taxas. O que está guardado em cada conta não muda, e **Alterar taxas** permite atualizá-las. Para ver uma conta noutra moeda, use o botão com duas moedas e setas ao lado do nome (**Copiar noutra moeda**): escolha a moeda, introduza a taxa e é criada uma cópia da conta com todos os valores convertidos. A original fica como estava.

### O que acontece se remover uma conta?
As suas transações são eliminadas com ela. Primeiro é-lhe pedido que confirme.

---

## À sua maneira (Definições)

### O que posso mudar nas Definições?
Abra as Definições com o botão da roda dentada no menu (três pontos), no topo do painel.

| Definição | O que pode mudar |
|---|---|
| **Idioma** | Qualquer um dos idiomas da app, cada um apresentado no seu próprio idioma com uma bandeira, ou **Automático** para seguir o telemóvel. Os idiomas escritos da direita para a esquerda, como o árabe, são apresentados nesse sentido. As datas e os valores seguem o idioma. |
| **Esquema de cores** | **Noite** (um fundo ameixa escuro com cores vivas) ou **Dia** (um fundo claro e suave, fácil de ler à luz do dia). |
| **Tamanho da interface** | Textos, gráficos e botões em tamanho Pequeno, Normal, Grande ou Muito grande. |
| **Disposição do painel** | Suba ou desça secções, oculte as que não usa ou toque em **Repor ordem**. Também pode reorganizar as secções diretamente no painel com o botão **Organizar secções**. |
| **Marcadores de categoria** | Mostre as categorias com cores, ícones ou ambos nas etiquetas, legendas, dicas e lista de transações. Os gráficos usam sempre cor. |
| **As suas categorias** | Adicione, edite ou elimine as suas próprias categorias. |
| **Cores das categorias** | Dê uma nova cor a qualquer categoria, a partir das amostras, da roda de cores ou de um código de cor. A alteração aplica-se em todo o lado, nos dois esquemas. Se duas categorias ficarem difíceis de distinguir, é avisado. **Repor todas as cores** volta às cores predefinidas. |
| **Contas** | Mude o nome das contas ou remova-as. |
| **Logótipo da app** | Quatro logótipos: Carteira vigilante, Mostrador do dinheiro, Pulso WW e Lupa dos gastos. No telemóvel, o logótipo que escolher é também o ícone do ecrã principal. Cada um existe a cores e monocromático. O ícone do ecrã inicial muda quando sai da app. |
| **Bloqueio da app** | Como desbloqueia a app (veja «Segurança» mais abaixo). |
| **Os seus dados** | **Apagar todos os meus dados** (ver abaixo). |
| **Repor app** | Repõe todas as definições predefinidas e remove as categorias que adicionou (o seu conteúdo passa para categorias predefinidas). As suas transações, contas e objetivos são mantidos. |

Pode ser usada qualquer moeda do mundo. Uma importação define-a quando o ficheiro indica em que moeda está (um ficheiro OFX, uma coluna de moeda, uma moeda no nome de uma coluna ou no formato dos números, ou símbolos como € ou ₹ junto aos valores). Também pode escolher a **moeda** em **Usar os seus próprios dados**, no painel. Se uma importação tiver extratos em mais de uma moeda, ou numa moeda diferente da dos seus dados, o ecrã de verificação oferece-se para os converter: escolha a moeda a usar e introduza a taxa de cada uma das outras, por exemplo a que o seu banco aplicou. As taxas não são procuradas online. Converter os seus dados para uma nova moeda também converte os orçamentos e objetivos, e da próxima vez é-lhe sugerida a última taxa usada. Se escolher **Não converter**, os valores em cada outra moeda vão para uma conta própria, nessa moeda, para que moedas diferentes nunca sejam somadas. Os orçamentos e objetivos ficam na sua moeda principal.

### Porque é que as categorias têm estas cores?
As cores predefinidas foram escolhidas por uma pesquisa feita por computador, para que cada categoria pareça o mais diferente possível de todas as outras, nos dois esquemas, incluindo para pessoas com daltonismo vermelho-verde. As categorias também têm ícones e nomes, por isso nunca depende só da cor.

---

## Exportar

### Posso tirar os meus dados do Wallet Watch?
Sim. Toque em **Partilhar ou exportar** e escolha:
- **O que incluir:** transações, gráficos e objetivos;
- **O formato:** um relatório PDF, uma imagem (PNG), um ficheiro CSV, um livro do Excel ou uma folha de cálculo OpenDocument.

No telemóvel, o Android pergunta onde guardar o ficheiro. Para o enviar diretamente para outra app, como o email ou uma app de mensagens, toque em **Partilhar com uma app**.

### Os ficheiros exportados estão protegidos?
**Não.** Um ficheiro exportado é um ficheiro comum, onde quer que o guarde. Não está encriptado nem está protegido pelo bloqueio da app. Trate-o como um extrato bancário em papel: guarde-o num local seguro e apague-o quando já não precisar dele. O mesmo vale para um ficheiro que partilha: a app com que o partilha recebe uma cópia normal.

---

## Armazenamento de dados e privacidade

### Onde ficam guardados os meus dados?
Apenas no seu telemóvel, no armazenamento privado do Wallet Watch, que as outras apps não conseguem ler. O Wallet Watch não tem servidores e nada é alguma vez enviado.

### O Wallet Watch pode enviar os meus dados para algum lado?
Não. A app não tem a permissão de internet do Android, por isso é o próprio Android que bloqueia qualquer ligação que a app tente fazer. Como segunda proteção, a página dentro da app tem uma política de segurança que também bloqueia os pedidos de rede. A app usa o tipo de letra do seu telemóvel, e o leitor de PDF e as bandeiras dos idiomas vêm dentro dela, por isso nada é descarregado enquanto a usa.

### Os meus dados estão incluídos nas cópias de segurança do telemóvel?
Não. A cópia de segurança na nuvem e a transferência entre telemóveis estão desativadas para o Wallet Watch, por isso os seus dados não podem sair do telemóvel numa cópia de segurança.

**Tenha em conta:** como não há cópia de segurança, os seus dados não são copiados para mais lado nenhum. Se perder ou repuser o telemóvel, perdem-se. Exporte uma cópia se quiser ter uma, e guarde-a num local seguro (veja «Os ficheiros exportados estão protegidos?»).

### Que dados guarda o Wallet Watch?
- **Dados importados:** as suas transações, contas, categorias, orçamentos e objetivos.
- **Definições de apresentação:** idioma, esquema, tamanho, disposição, marcadores e cores.

Ambos são guardados encriptados (veja a secção seguinte).

Os ficheiros dos seus extratos não são guardados. O Wallet Watch lê as transações que contêm, e os ficheiros originais ficam onde os escolheu.

### O Wallet Watch recolhe estatísticas ou mostra anúncios?
Não. Não há rastreio, nem estatísticas de utilização, nem anúncios, nem relatórios de falhas.

---

## Encriptação

### Os meus dados estão encriptados?
Sim. Tudo o que o Wallet Watch guarda é encriptado antes de ser escrito no armazenamento: as suas transações, contas, categorias, orçamentos, objetivos e definições.

### Como são encriptados?
- **O algoritmo:** AES-256-GCM, uma norma muito utilizada. O AES-256 mantém os dados em segredo. O GCM deteta também se o ficheiro guardado foi adulterado, para que os dados alterados sejam recusados em vez de carregados.
- **A chave:** uma chave de dados aleatória de 256 bits, criada no seu telemóvel quando configura o bloqueio da app.
  - Nunca é guardada tal como é. Fica bloqueada pelo seu código ou padrão e pelo bloqueio de ecrã do telemóvel, e só está em memória enquanto a app está desbloqueada.
  - Esses bloqueios usam chaves guardadas no armazenamento de chaves do Android (Android Keystore), que na maioria dos telemóveis é suportado por hardware seguro, separado do resto do sistema.
  - O bloqueio por código só funciona enquanto o telemóvel está desbloqueado. Com o telemóvel bloqueado, os dados não podem ser desencriptados, nem pelo Wallet Watch.
- **Um novo valor aleatório em cada gravação:** cada gravação é encriptada com um novo valor aleatório, por isso guardar os mesmos dados duas vezes nunca produz o mesmo ficheiro encriptado.

### Alguém poderia ler os meus dados se copiasse os ficheiros do meu telemóvel?
Não. Só obteria dados encriptados. Sem o seu código, padrão ou bloqueio de ecrã, e sem chaves que não podem ser retiradas do armazenamento de chaves do telemóvel, não podem ser desencriptados.

### O meu código ou padrão da app é guardado?
Nunca. Em vez disso, é ele que bloqueia a chave de dados:
- o código ou padrão passa primeiro por PBKDF2-SHA256 com um sal aleatório, ajustado para que cada tentativa demore cerca de 0,7 segundos no seu telemóvel, o que torna lento adivinhar;
- depois, o resultado é selado com HMAC-SHA256, usando uma segunda chave que fica no armazenamento de chaves do Android e não pode ser exportada.

A chave de dados fica bloqueada com esse resultado. Por isso, só se pode adivinhar no seu telemóvel, uma tentativa lenta de cada vez, e sem o código ou padrão certo a chave de dados não pode ser recuperada, nem por alguém com controlo total do telemóvel.

### Como se mantém seguro o desbloqueio por impressão digital ou rosto?
O hardware seguro do telemóvel verifica ele próprio a sua impressão digital, rosto ou bloqueio de ecrã, e só então liberta a chave que abre os seus dados, por isso simular uma mensagem de "sucesso" num telemóvel adulterado não chega. O telemóvel também limita tentativas erradas repetidas. Se usar o desbloqueio por impressão digital e remover o bloqueio de ecrã do telemóvel, o Android apaga essa chave e os dados deixam de poder ser abertos.

### O que acontece à encriptação quando apago os meus dados?
Apagar os seus dados tem dois passos:
1. Cada cópia dos ficheiros encriptados é substituída por bytes aleatórios e depois apagada.
2. A chave de dados é substituída por uma nova.

O armazenamento do telemóvel pode por vezes guardar fragmentos antigos depois de um ficheiro ser substituído. No entanto, depois de a chave ser destruída, nenhum fragmento que reste pode alguma vez ser desencriptado. Se escolheu manter as suas definições, estas voltam a ser guardadas com uma chave totalmente nova.

---

## Segurança

### Como bloqueio a app?
O Wallet Watch abre sempre bloqueado. Na primeira utilização, escolhe como o desbloquear:
- **Impressão digital ou rosto**, com o bloqueio de ecrã do telemóvel como alternativa;
- **Um código** só para o Wallet Watch, de 6 a 8 algarismos (códigos fáceis como 123456 são recusados);
- **Um padrão** só para o Wallet Watch, ligando pelo menos 6 pontos.

Pode mudar isto mais tarde em **Definições → Bloqueio da app**. Antes, ser-lhe-á pedido que confirme que é você.

### Quando volta a bloquear?
Assim que sai da app: ao mudar de app, ao ir para o ecrã principal ou ao desligar o ecrã. Fica desbloqueado por um breve momento enquanto escolhe ficheiros para importar ou onde guardar uma exportação. O mesmo acontece enquanto a lista de partilha está aberta. Quando usa Voltar no painel, é-lhe perguntado se quer **Sair** da app ou **Bloquear**, o que a mantém aberta atrás do bloqueio.

### E se alguém continuar a tentar adivinhar o meu código ou padrão?
Após 5 tentativas erradas, cada novo erro obriga a esperar. A primeira espera é de 30 segundos e cada uma das seguintes duplica, até cerca de 32 minutos. Mudar a hora do telemóvel não encurta a espera. Cada tentativa exige também trabalho extra propositado, por isso adivinhar continua lento mesmo para quem contorne as esperas.

### Esqueci-me do código ou do padrão. E agora?
Toque em **Esqueceu-se do código?** ou **Esqueceu-se do padrão?** no ecrã de bloqueio:
- **Se o telemóvel tiver bloqueio de ecrã:** confirme com ele e escolha uma nova forma de desbloquear. Os seus dados são mantidos.
- **Se o telemóvel não tiver bloqueio de ecrã:** a única forma de voltar a entrar é apagar os seus dados de despesas e recomeçar. Não é possível anular.

### Alguém pode fazer uma captura de ecrã das minhas finanças?
Não. As capturas e a gravação de ecrã estão bloqueadas no Wallet Watch, e a app aparece em branco na vista de apps recentes. Enquanto está aberto, o Wallet Watch oculta também as janelas flutuantes de outras apps, para que não possam ser desenhadas por cima para o levar a tocar em algo.

### Outras apps ou sites podem entrar no Wallet Watch?
Não. Só a página integrada do Wallet Watch pode funcionar dentro da app. As ligações para outras páginas e o acesso a outros ficheiros estão bloqueados. Os ficheiros que escolhe para importar são lidos apenas pelo código da própria app.

### Como apago tudo?
Vá a **Definições → Os seus dados → Apagar todos os meus dados**. Isto apaga de forma permanente e segura as suas transações, contas, categorias e objetivos, como descrito em «O que acontece à encriptação quando apago os meus dados?». Pode marcar **Repor também as minhas definições** para apagar também o esquema, o tamanho, a disposição, os marcadores e as cores das categorias. Não é possível anular.

Desinstalar o Wallet Watch também apaga todos os seus dados e chaves.

---

## A versão web

### Existe uma versão que funcione num navegador?
O Wallet Watch começou como uma página web, e essa versão continua a funcionar num navegador. No entanto, as proteções da app para telemóvel não se aplicam lá:
- não há bloqueio da app;
- não há encriptação com o armazenamento de chaves;
- as capturas de ecrã não são bloqueadas.

Num navegador, os seus dados ficam no armazenamento desse navegador no seu computador e não são enviados para lado nenhum, mas não estão encriptados. Para dados financeiros reais, use a app Android.

---

## Ajuda

### Onde posso ver o que mudou em cada versão?
O número da versão está no fundo das Definições. O registo de alterações na página do projeto no GitHub lista todas as alterações de cada versão.

### O código-fonte do Wallet Watch é público?
Sim. Todo o código-fonte está no GitHub sob a licença PolyForm Noncommercial License 1.0.0. Pode usá-lo, alterá-lo e partilhá-lo para uso pessoal, investigação e outros fins não comerciais, mas não vendê-lo nem ganhar dinheiro com ele de qualquer outra forma. Usa duas bibliotecas de terceiros, ambas incluídas na app e com as suas próprias licenças: o pdf.js da Mozilla (licença Apache 2.0) para ler os PDF, e o flag-icons (licença MIT) para as bandeiras dos idiomas.
