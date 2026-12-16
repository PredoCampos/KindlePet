# Como contribuir com o KindlePet

**Português (Brasil)** · [English](CONTRIBUTING.en.md) · [Instalação e primeiros passos](README.md)

Para mudar uma frase, comece pelo [arquivo de português brasileiro](kindlepet.koplugin/kindlepet/locales/pt_br.lua). Para testar o resultado no computador, veja [como abrir o simulador](README.md#como-experimentar-no-computador). As instruções abaixo usam a pasta principal do repositório como ponto de partida.

## Como o plugin funciona

O KOReader carrega [`main.lua`](kindlepet.koplugin/main.lua), que registra o KindlePet no menu de ferramentas, acompanha a leitura e abre a tela do bichinho. Quando você atinge uma meta, o jogo calcula as recompensas, salva o progresso e mostra um aviso.

| Arquivo ou pasta | O que você encontra |
| --- | --- |
| [`_meta.lua`](kindlepet.koplugin/_meta.lua) | Nome, descrição e versão exibidos pelo KOReader. |
| [`catalog.lua`](kindlepet.koplugin/kindlepet/catalog.lua) | Espécies, alimentos, intervalos entre ações e requisitos para crescer. |
| [`engine.lua`](kindlepet.koplugin/kindlepet/engine.lua) | Cálculos de saciedade, higiene, humor, saúde, crescimento e recompensas. |
| [`reading_tracker.lua`](kindlepet.koplugin/kindlepet/reading_tracker.lua) | Tempo de leitura obtido do banco `statistics.sqlite3` do KOReader ou do cronômetro da sessão. |
| [`storage.lua`](kindlepet.koplugin/kindlepet/storage.lua) | Leitura e gravação do progresso em `settings/kindlepet.lua`, fora da pasta do plugin. |
| [`i18n.lua`](kindlepet.koplugin/kindlepet/i18n.lua) e [`locales/`](kindlepet.koplugin/kindlepet/locales/) | Detecção do idioma, seleção manual e textos do jogo. |
| [`pet_screen.lua`](kindlepet.koplugin/kindlepet/pet_screen.lua) e [`ui_helpers.lua`](kindlepet.koplugin/kindlepet/ui_helpers.lua) | Tela principal, animações, posição dos elementos e áreas de toque. |
| [`settings_dialogs.lua`](kindlepet.koplugin/kindlepet/settings_dialogs.lua) | Configurações, nome do bichinho, instruções e histórico. |
| [`feed_dialog.lua`](kindlepet.koplugin/kindlepet/feed_dialog.lua) e [`mood_menu_dialog.lua`](kindlepet.koplugin/kindlepet/mood_menu_dialog.lua) | Despensa, carinho e menu de brincadeiras. |
| [`minigame_dialog.lua`](kindlepet.koplugin/kindlepet/minigame_dialog.lua) e [`rps_dialog.lua`](kindlepet.koplugin/kindlepet/rps_dialog.lua) | Jogo dos copos e pedra, papel e tesoura. |
| [`goal_popup.lua`](kindlepet.koplugin/kindlepet/goal_popup.lua) | Aviso da meta de leitura no canto inferior esquerdo. |
| [`bookshelf_modules/kindlepet.lua`](kindlepet.koplugin/bookshelf_modules/kindlepet.lua) e [`simpleui_module.lua`](kindlepet.koplugin/kindlepet/simpleui_module.lua) | Cartões do Bookshelf e do SimpleUI. |
| [`assets/sprites/`](kindlepet.koplugin/assets/sprites/) e [`assets/sprites_color/`](kindlepet.koplugin/assets/sprites_color/) | Imagens em preto e branco e em cores. |

## Como editar uma frase

Cada mensagem tem uma chave, como `msg_petted`. Edite apenas o texto entre aspas e salve o arquivo em UTF-8. Neste exemplo, o jogo substitui `%s` pelo nome do bichinho e `%d` pelos pontos de humor.

```lua
msg_petted = "%s adorou o carinho! +%d de humor.",
```

Se o nome for Jujuba e a ação render 12 pontos, a tela exibirá **Jujuba adorou o carinho! +12 de humor.** Preserve a ordem dos campos e use `%%` para exibir o sinal de porcentagem em uma mensagem formatada. Prefira frases curtas nos botões e nos cartões da despensa.

## Como adicionar um idioma

1. Na [pasta de traduções](kindlepet.koplugin/kindlepet/locales/), copie `en.lua` para um arquivo com o código do idioma. Use letras minúsculas e separe a região com um sublinhado, como em `pt_br.lua`.
2. Traduza os valores e mantenha as chaves. O texto de `instructions_body` ocupa várias linhas entre `[[` e `]]`.
3. Acrescente `lang_name_<código>` em todos os arquivos da pasta. Use o nome que a pessoa reconhece no próprio idioma.
4. Em [`i18n.lua`](kindlepet.koplugin/kindlepet/i18n.lua), inclua o código em `I18n.SUPPORTED_LOCALES` e a chave correspondente em `I18n.LOCALE_NAMES`. O jogo usa essa lista para montar o menu e validar a escolha salva.
5. Execute `luajit tools/test_i18n.lua`. Confira a detecção automática e a seleção manual no KOReader. A detecção procura primeiro a variante regional e depois o idioma base.
6. Se criar um guia no novo idioma, inclua links para ele nos outros guias. O arquivo `README.md` é a versão em português do Brasil.

O plugin oferece seis opções de idioma. O simulador oferece português brasileiro, espanhol e inglês. Ele lê as mensagens de uma linha entre aspas duplas dos arquivos Lua. Para acrescentar um idioma ao simulador, atualize `SIM_LANGUAGES` e os textos exclusivos de `SIM_TEXT` em [`tools/simulator.py`](tools/simulator.py), mantendo a mesma ordem.

## Como adicionar um bichinho

1. Em [`tools/generate_sprites.py`](tools/generate_sprites.py), use uma espécie de `ANIMAL_SPECS` como modelo. Crie uma grade de 24 × 24 pixels para cada fase (`baby`, `young` e `adult`). O ponto representa o fundo, `#` marca o contorno e `g` indica a sombra.
2. Prepare os sete quadros de cada fase (`happy`, `happy_blink`, `happy_talk`, `eat`, `eat2`, `sad` e `sad_blink`). Feche o contorno com pixels vizinhos na horizontal ou na vertical. Se dois trechos só se tocarem na diagonal, a cor pode vazar para o fundo.
3. Defina as cores do corpo e dos detalhes em `SPECIES_COLOR_PALETTES` com o par `(body_rgb, accent_rgb)`.
4. Registre o identificador em `Catalog.SPECIES_ORDER` e `Catalog.VALID_SPECIES` no [catálogo](kindlepet.koplugin/kindlepet/catalog.lua). Acrescente `species_<identificador>` a cada tradução e inclua a espécie em `SPECIES_ORDER` no simulador.
5. Gere as imagens e confira todas as fases em preto e branco e em cores.

## Como adicionar um alimento

1. Inclua o identificador em `FOOD_IDS` e desenhe o ícone em `render_food_png()` no gerador de imagens.
2. Cadastre o alimento em `Catalog.FOOD_ORDER` e `Catalog.FOODS`. Defina o peso no sorteio e os efeitos na saciedade, no humor e na higiene.
3. Adicione `food_<identificador>` a cada tradução. Para testar o alimento no simulador, inclua-o também em `FOOD_ORDER` e `FOODS` no arquivo Python.
4. A despensa atual tem duas colunas e quatro linhas. Se passar de oito itens, ajuste a grade em `feed_dialog.lua` e confira se todos os alimentos aparecem na tela.

## Como testar e gerar o pacote

Use o Python 3 com Pillow para as imagens e o simulador. A janela do simulador também precisa do Tkinter. Os testes do plugin usam LuaJIT. Para executar os scripts `.sh`, use Bash. Os comandos abaixo usam `python3`. No Windows, o executável pode se chamar `python`.

### Verificar a tradução e o jogo

```sh
luajit tools/test_i18n.lua
python3 tools/simulator.py --self-test
python3 tools/simulator.py --language pt_br
```

O primeiro teste verifica as chaves, os campos variáveis, a detecção do idioma e a escolha salva. O segundo abre os arquivos de imagem e testa o ciclo de vida do bichinho. O terceiro abre o simulador com controles para avançar o tempo e simular a leitura.

Para conferir a sintaxe de todos os arquivos Lua, execute em Bash.

```bash
find kindlepet.koplugin -name '*.lua' -print0 | while IFS= read -r -d '' arquivo
do
    luajit -e "assert(loadfile('$arquivo'))" || exit 1
done
```

### Gerar as imagens

Execute `python3 tools/generate_sprites.py` apenas se tiver alterado os desenhos. O gerador apaga e recria os arquivos PNG das duas pastas de saída. Guarde eventuais edições manuais antes de executar o comando.

### Conferir a tela no Linux

Em um computador Linux x86_64, o comando `bash tools/install_koreader_linux.sh` baixa o KOReader em `.local-koreader/` e abre uma janela com as proporções da tela do Kindle de 6 polegadas. O script cria um link simbólico na pasta de plugins do KOReader. Se já houver uma pasta real do KindlePet nesse destino, ele interrompe a instalação para preservar a cópia existente.

### Montar o ZIP para instalar

```sh
bash tools/package_release.sh
```

O script gera e verifica `dist/kindlepet.koplugin.zip`. Ao descompactar, você deve encontrar **`kindlepet.koplugin/main.lua`**. Siga o [passo a passo de instalação](README.md#instalação-no-kindle) para copiar o plugin para o aparelho.
