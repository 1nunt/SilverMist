# Silver Mist

Tema em tons de prata para Windows 11 x64. O dock tem 52 px de altura e ícones de 27 px. O relógio e o player ficam alinhados à direita. A data usa português do Brasil.

## Copie este prompt para seu agente de IA

```text
Instale o Silver Mist no meu Windows 11 a partir de https://github.com/1nunt/SilverMist. Leia o README e revise o Setup.ps1. Faça backup e use fontes oficiais. Detecte os monitores, resolução, escala, orientação e posição sem alterar meu arranjo. Aplique o tema completo na tela principal com YASB, relógio, player, busca, Explorer, Iniciar e notificações. Use a mesma barra nativa compacta do Windows com Windhawk em todas as telas, mostrando todos os apps abertos e os indicadores prateados. Se houver uma segunda tela vertical, aplique Portrait/Mist.png em Preencher somente nela e centralize o relógio com data no alto usando as coordenadas do diagnóstico. Desative apenas os skins antigos Top, Quick, Player e Dock de SilverMist\Portrait. Não duplique a barra superior, o player nem os atalhos. Se a segunda tela for horizontal, preserve o fundo dela e use a mesma barra nativa. Se houver só uma tela, ignore a etapa secundária. Preserve meus atalhos e outros widgets. Peça autorização para elevação e extensões do sistema. Teste com um app aberto em cada tela, confira os indicadores e informe o caminho do backup, como restaurar e qualquer pendência.
```

O agente precisa ter acesso local ao Windows. [Abrir só o prompt](PROMPT.txt) · [Baixar o pacote](https://github.com/1nunt/SilverMist/archive/refs/heads/main.zip)

![Papel de parede do Silver Mist, lírio prateado](LirioSilver.png)

## Preparar o PC

1. Extraia o pacote. Use a conta de quem vai usar o tema. Confira a versão do Windows, os monitores, a escala e a presença de outros modificadores da barra. Registre o fundo atual, o tema do Flow, os skins ativos e a posição de cada widget. Salve uma cópia de Rainmeter.ini antes de mover os skins.
2. Instale e abra uma vez [YASB](https://github.com/amnweb/yasb/releases), [Rainmeter](https://www.rainmeter.net/), [Flow Launcher](https://github.com/Flow-Launcher/Flow.Launcher/releases) e [Windhawk](https://windhawk.net/). Preserve instalações existentes. Para o player, instale [WebNowPlaying](https://github.com/keifufu/WebNowPlaying-Rainmeter/releases) no Rainmeter e conecte uma fonte de mídia compatível. Para música no navegador, configure a extensão WebNowPlaying.
3. No catálogo do Windhawk, instale e habilite os cinco mods da tabela. Confira se são compatíveis com a compilação local. Use a barra centralizada do Windows. Os mods afetam a máquina e podem interferir em outros temas.

| Mod | Função |
| --- | --- |
| taskbar-icon-size | Área de 70 px e botões de 54 px |
| windows-11-taskbar-styler | Dock flutuante e ícones monocromáticos |
| windows-11-start-menu-styler | Menu Iniciar |
| start-menu-all-apps | Lista de aplicativos |
| windows-11-notification-center-styler | Calendário e notificações |

4. Para o Explorer, verifique a compatibilidade do [ExplorerBlurMica](https://github.com/Maplespe/ExplorerBlurMica/releases). Se aprovado, extraia a versão oficial em pasta permanente, siga o registro do projeto e informe a pasta da DLL ao script. Sem esse parâmetro o tema mantém a configuração de transparência do Explorer intacta.

## Aplicar

No PowerShell de 64 bits, dentro da pasta extraída, faça o diagnóstico sem gravar alterações.

```powershell
.\Setup.ps1
```

Revise o código e os avisos. Em PowerShell elevado na mesma conta, execute **uma** das opções. Ajuste os caminhos se usar instalações personalizadas.

```powershell
.\Setup.ps1 -Apply
# Ou, com ExplorerBlurMica e caminho personalizado dos skins
.\Setup.ps1 -Apply -ExplorerDir 'C:\Apps\ExplorerBlurMica\Release' -Skins "$HOME\Documents\Rainmeter\Skins"
```

O script salva os arquivos substituídos e valores anteriores em uma pasta exclusiva em `%LOCALAPPDATA%\SilverMist\Backups`. Anote o caminho exibido. Ele copia as configurações do YASB, os skins, a busca, o fundo e os ícones e escreve as opções dos mods e dos ícones do Explorer. A instalação dos aplicativos e a ativação visual ficam a cargo do agente ou do usuário.

## Ativar e verificar

- Selecione `%LOCALAPPDATA%\SilverMist\LirioSilver.png` como plano de fundo no Windows. Use o modo escuro e ative os efeitos de transparência. O tema é fixo.
- Recarregue o YASB. Confira a barra de 36 px no monitor principal, com volume, rede, relógio e central de controle. No Flow Launcher, escolha SilverMist em Settings → Theme e abra a busca. O XAML foi preparado com Flow 2.1.4.
- No Rainmeter, atualize a lista de skins. Carregue SilverMist → Clock → Clock.ini e Music → Music.ini. Para 1920 × 1080, posicione em (1510, 95) e (1519, 325). Em outros tamanhos, alinhe os centros a 225 px da direita e mantenha ao menos 15 px entre as caixas de 370 × 215 e 353 × 172. Ajuste pela área útil. Toque uma música e confira capa, progresso e pausa.
- Confira a transparência do dock, Iniciar, calendário e pastas. Se necessário, encerre a sessão depois de salvar seu trabalho. O dock preserva os apps fixados. Há ícones para Iniciar, Explorer, Firefox, PowerShell, Spotify, Windhawk e Codex. Outros apps podem manter as cores. Para personalizar as pastas individuais, use os arquivos de Icons nas propriedades das pastas compatíveis.
- Habilite a inicialização dos widgets com o Windows conforme a preferência do usuário. O cursor ElegantDark depende de um pacote separado e pode ser selecionado nas propriedades do mouse se disponível. O [Layer](https://github.com/1nunt/Layer/releases/latest) é opcional para trocar wallpapers. Nenhuma chave de API é necessária para o tema.

## Segundo monitor

O diagnóstico mostra as telas detectadas e as coordenadas do relógio. Com duas ou mais telas, `-Apply` salva e configura `MMTaskbarEnabled=1` e `MMTaskbarMode=0`. Com uma única tela, preserva esses valores. O Windhawk aplica o mesmo estilo às barras nativas, com indicadores visíveis também no monitor principal.

### Ativação pelo agente

1. Use a área de trabalho estendida. Confira em **Configurações → Personalização → Barra de tarefas → Comportamentos** se a barra aparece em todas as telas e se os aplicativos abertos aparecem em todas as barras. Preserve o alinhamento físico dos monitores. Se a mudança não aparecer, salve o trabalho e entre novamente na sessão.
2. Se encontrar uma instalação anterior, descarregue no Rainmeter somente `SilverMist\Portrait\Top`, `Quick`, `Player` e `Dock` desse grupo. Se o dock antigo ocultou a barra nativa, encerre a sessão e entre novamente. Não execute o antigo SecondaryBar.ps1. Deixe o YASB apenas na principal.
3. Em uma tela secundária vertical, o instalador copia [o fundo vertical](Portrait/Mist.png) para `%LOCALAPPDATA%\SilverMist\Portrait\Mist.png`. Em Personalização → Plano de fundo, escolha Imagem e atribua o fundo ao monitor correto pelo menu de contexto. Use **Preencher** para evitar bordas. O ajuste de encaixe do Windows é global, portanto confira também o enquadramento da tela principal. Se a segunda tela for horizontal, preserve seu fundo e pule o relógio vertical.
4. Atualize os skins no Rainmeter. Carregue `SilverMist\Portrait\Time\Time.ini` e use X e Y indicados pelo diagnóstico. A caixa mede 600 × 215 e usa os dígitos da pasta Clock. Em 1080 × 1920, a origem da caixa fica 240 px à direita e 238 px abaixo da origem da tela. Some a origem real, inclusive se negativa. Confira o alinhamento com a escala local. Se houver várias telas verticais, escolha uma para o relógio.
5. Abra uma janela em cada monitor. Confirme que os dois aplicativos aparecem nas duas barras, que o indicador acompanha a janela ativa e que só existe uma barra inferior em cada monitor.

## Restaurar

Descarregue Clock, Music e, se ativo, Portrait\Time e selecione o tema anterior do Flow. Use apenas o backup criado localmente para essa instalação. A restauração sobrescreve edições posteriores nos itens gerenciados.

```powershell
.\Setup.ps1 -Restore "$env:LOCALAPPDATA\SilverMist\Backups\SUBSTITUA-PELO-ID"
```

Reponha o fundo de cada monitor, o modo de encaixe, a posição dos widgets e as preferências manuais anotadas. Recarregue o YASB. Desabilite apenas os mods adicionados para o tema e, se instalado para esse fim, use o desinstalador oficial do ExplorerBlurMica. A restauração não desinstala programas nem extensões.
