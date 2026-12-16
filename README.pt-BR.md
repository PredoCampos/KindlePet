<div align="center">

# KindlePet em português do Brasil

**Leia um pouco por dia, ganhe lanches e acompanhe seu bichinho do ovo até a fase adulta.**

[Español](README.es.md) • [English](README.md) • [Français](README.fr.md) • [Italiano](README.it.md) • [Português (Portugal)](README.pt.md) • **Português (Brasil)**

<img src="docs/screenshots/pet_screen.png" alt="Tela principal do KindlePet original" width="300" />

</div>

O KindlePet é um plugin do **KOReader**. Esta versão acrescenta o português brasileiro ao [projeto de Leonin04](https://github.com/Leonin04/KindlePet) e mantém os desenhos, as regras e os dados do jogo original.

## Instalação no Kindle

O Kindle precisa ter o **KOReader** instalado e funcionando. O plugin abre dentro dele.

1. Feche o KOReader e conecte o Kindle ao computador por USB.
2. [Baixe o ZIP deste fork](https://github.com/PredoCampos/KindlePet/archive/refs/heads/main.zip) e extraia a pasta `KindlePet-main/kindlepet.koplugin`. Se já tiver o pacote `kindlepet.koplugin.zip`, extraia a pasta que está na raiz dele.
3. Copie apenas a pasta **`kindlepet.koplugin`** para **`koreader/plugins/`** no Kindle. Confira se o arquivo `koreader/plugins/kindlepet.koplugin/main.lua` está nesse caminho, sem pastas duplicadas.
4. Ejete o Kindle, abra o KOReader e acesse **Ferramentas → KindlePet**.

Se você já usa o KindlePet, faça uma cópia de segurança de `koreader/settings/kindlepet.lua` antes de substituir a pasta do plugin. O bichinho, os alimentos, a sequência e o histórico ficam nesse arquivo. Uma atualização pela loja ou pelos lançamentos do projeto original pode substituir a tradução deste fork.

<details>
<summary>Onde instalar em outros aparelhos</summary>

| Plataforma | Pasta do plugin |
| --- | --- |
| Kindle | `/mnt/us/koreader/plugins/kindlepet.koplugin` |
| Kobo | `.adds/koreader/plugins/kindlepet.koplugin` |
| Android | `/sdcard/koreader/plugins/kindlepet.koplugin` |
| PocketBook | `applications/koreader/plugins/kindlepet.koplugin` |
| Linux e macOS | `~/.config/koreader/plugins/kindlepet.koplugin` |

</details>

## Como escolher o idioma

Na primeira instalação, o KindlePet acompanha o idioma do KOReader. Com **Português do Brasil** (`pt_BR`), o jogo já abre em português brasileiro. O código `pt` continua selecionando o português de Portugal.

Se você já tinha o jogo, ele mantém o idioma salvo. Toque na **engrenagem → Configurações gerais → Idioma**. Cada toque na segunda opção muda o idioma e reabre o menu. Pare em **Português (Brasil)**. Se estiver em espanhol, comece por **Ajustes generales → Idioma**. Em português de Portugal, o caminho é **Definições gerais → Idioma**.

Para conferir a tradução, toque em **Testar aviso de meta**. O aviso de demonstração aparece por cinco segundos e não altera a despensa.

## Como jogar

Toque no ovo, escolha um nome e descubra qual dos dez bichinhos nasceu. Pode ser um cachorro, gato, galinha, rã, axolote, esquilo, dragão, coruja, cobra ou hamster.

| Toque em | O que acontece |
| --- | --- |
| Bichinho | Você faz carinho e melhora o humor. Pode repetir a cada 30 minutos. |
| Garfo e faca | A despensa abre. Escolha um lanche para aumentar a saciedade. |
| Sabonete | Você limpa o chão e melhora a higiene. |
| Carinha feliz | Você pode fazer carinho, jogar o jogo dos copos ou brincar de pedra, papel e tesoura. Cada jogo tem seu próprio intervalo de uma hora. Até cinco partidas por dia rendem pontos de humor. |
| Seta no canto superior esquerdo | Veja quantos dias e minutos de leitura faltam para o bichinho crescer. |
| Relógio | Consulte o histórico dos seus bichinhos. |
| Engrenagem | Ajuste a meta, o idioma, as cores e as animações. Em **Meu bichinho**, você pode mudar o nome ou recomeçar com outro ovo. |

### Leitura e recompensas

A meta inicial é de **30 minutos por dia**. Você pode ajustá-la entre 5 e 240 minutos. Ao bater a meta, o bichinho aparece no canto inferior esquerdo da tela e você ganha de um a três lanches. O desafio extra do dia pede mais 15, 20 ou 25 minutos e vale mais um ou dois lanches.

A despensa tem maçã, onigiri, hambúrguer, lámen, sorvete, bolo, chá verde e bala dourada. A cada três dias seguidos de meta cumprida, você ganha um item especial. A **bala dourada** recupera uma sequência de leitura perdida sem alterar o humor nem a saciedade.

### Crescimento e cuidados

Com a saúde em dia, o bichinho passa de bebê a jovem aos dois dias com 30 minutos de leitura acumulados. Vira adulto aos sete dias com 180 minutos. Mesmo sem atingir esses tempos de leitura, ele pode crescer aos quatro e aos dez dias de vida.

Procure visitá-lo uma ou duas vezes por dia. Sem cuidados, ele pode adoecer depois de cerca de dois ou três dias e morrer após cinco ou seis. O histórico guarda a lembrança dele. Você mantém a despensa ao começar com outro ovo. Enquanto o bichinho estiver vivo, dá para recomeçar manualmente uma vez a cada 24 horas.

### Tela e atalhos

O modo automático usa preto e branco ou cores conforme o aparelho. Você também pode escolher o modo em **Configurações gerais**. Para abrir o jogo com um gesto, procure **KindlePet** na categoria **Geral** do gerenciador de gestos do KOReader.

Se você usa o [Bookshelf](https://github.com/AndyHazz/bookshelf.koplugin), ative **Mostrar no Bookshelf** na engrenagem. Pressione o cartão na estante para escolher a moldura ou exibir só o bichinho. Com o [SimpleUI](https://github.com/doctorhetfield-cmd/simpleui.koplugin), ative **Mostrar no SimpleUI** para colocar um cartão na tela inicial. Toque no cartão para abrir o jogo.

<details>
<summary>Capturas do projeto original em outros idiomas</summary>

| Tela principal | Despensa |
| :---: | :---: |
| <img src="docs/screenshots/pet_screen.png" width="280" alt="Bichinho e indicadores" /> | <img src="docs/screenshots/food_pantry.png" width="280" alt="Alimentos na despensa" /> |

![Jogo dos copos e aviso da meta](docs/screenshots/minigame_and_popup.png)
![Cores, brincadeiras e pedra, papel e tesoura](docs/screenshots/color_and_rps.png)
![Animais e cartão do Bookshelf](docs/screenshots/animals_and_bookshelf.png)

</details>

## Como experimentar no computador

Com Python 3, Tkinter e Pillow, abra o terminal na pasta do projeto e execute o simulador em português brasileiro.

```sh
python tools/simulator.py --language pt_br
```

Use **+15 min de leitura** duas vezes para testar o aviso da meta inicial. Os botões **Animal** e **Fase** permitem conferir os nomes. O simulador tem um jogo de adivinhar a direção e usa dados de teste separados. Para conferir os dois minijogos do plugin e a aparência na tela de tinta eletrônica, abra o KindlePet no KOReader.

## Como editar a tradução

As frases ficam em [`pt_br.lua`](kindlepet.koplugin/kindlepet/locales/pt_br.lua). Para mudar o que aparece quando o bichinho recebe carinho, edite o texto de `msg_petted`. Mantenha `%s` no lugar do nome e `%d` no lugar dos pontos. A chave à esquerda do sinal de igual identifica a mensagem no programa.

Para criar outra tradução, copie [`en.lua`](kindlepet.koplugin/kindlepet/locales/en.lua), traduza os valores e acrescente o nome do idioma a todos os catálogos. Registre o código em `SUPPORTED_LOCALES` e `LOCALE_NAMES` no [seletor de idiomas](kindlepet.koplugin/kindlepet/i18n.lua). O jogo usa essa mesma lista para validar o idioma salvo.

Na raiz do repositório, rode `luajit tools/test_i18n.lua` para verificar os textos e a seleção de idioma. Para montar o ZIP de instalação, use `bash tools/package_release.sh`. O arquivo fica em `dist/kindlepet.koplugin.zip`. O [guia de contribuição](CONTRIBUTING.md) explica a estrutura do projeto e os testes locais.
