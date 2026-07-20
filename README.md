# ahk-ellipsoid-vol

Script [AutoHotkey v2](https://www.autohotkey.com/) para cálculo automático do volume elipsoide de nódulos/lesões diretamente em laudos radiológicos, em qualquer aplicativo com seleção de texto (Word, navegador, sistema de laudo). Selecione a medida, pressione **Alt+V**, e o volume é calculado e adicionado ao final do texto — sem sair do editor.

## Exemplo

Texto selecionado:

```
3,2 x 2,1 x 1,9 cm
```

Depois de `Alt+V`:

```
3,2 x 2,1 x 1,9 cm, com volume de 6,7 cm³
```

Sem unidade informada, o `cm` assumido é anexado tanto à medida quanto ao volume:

```
3,2 x 2,1 x 1,9
```

Depois de `Alt+V`:

```
3,2 x 2,1 x 1,9 cm, com volume de 6,7 cm³
```

## Pré-requisitos

- Windows
- [AutoHotkey v2.0 ou superior](https://www.autohotkey.com/download/) instalado

## Instalação

1. Baixe o arquivo [`VolumeElipsoide.ahk`](./VolumeElipsoide.ahk).
2. Dê duplo-clique no arquivo para carregar o script (um ícone verde "H" aparece na bandeja do sistema).
3. (Opcional) Para o script carregar automaticamente ao ligar o Windows, coloque um atalho para o arquivo na pasta de inicialização (`Win+R` → `shell:startup`).

## Uso

1. Selecione um texto no formato `Y x Z x W [unidade]` (as medidas de um nódulo/lesão).
2. Pressione `Alt+V`.
3. O texto selecionado é substituído por ele mesmo acrescido de `, com volume de V [unidade]³`.

### Formatos aceitos

| Recurso | Aceito |
|---|---|
| Separador decimal | vírgula (`3,2`) ou ponto (`3.2`) |
| Separador entre medidas | `x` ou `X`, com qualquer quantidade de espaços ao redor |
| Unidade | `mm`, `cm`, `m`, ou nenhuma (assume `cm`) |

Exemplos válidos: `3,2 x 2,1 x 1,9 cm`, `3.2x2.1x1.9mm`, `12 X 8 X 5 m`, `3,2 x 2,1 x 1,9` (sem unidade → `cm`).

Quando uma unidade é informada, o texto original é preservado exatamente como digitado (separador decimal, espaçamento e unidade não são alterados) — apenas o volume é acrescentado ao final. Quando **nenhuma** unidade é informada, o `cm` assumido é anexado ao final da medida (além de aparecer no volume).

### Texto fora do padrão

Se o texto selecionado não for exatamente três números separados por `x`/`X` (com unidade opcional ao final), o script não faz **nada**: sem beep, sem tooltip, sem caixa de mensagem, sem alterar o clipboard ou a seleção. Isso evita interferência ao usar `Alt+V` sobre texto qualquer por engano.

## Fórmula

```
V = X × Y × Z × 0,5236
```

Fórmula clássica do volume de um elipsoide (π/6 ≈ 0,5236), aplicada às três medidas do nódulo/lesão. O resultado é arredondado para 1 casa decimal e exibido com vírgula, no padrão brasileiro, independentemente do separador usado na medida original. A unidade do volume acompanha a unidade da medida (ex.: medida em `mm` gera volume em `mm³`; sem unidade informada, assume-se `cm`/`cm³`).

## Atalho e conflitos

O atalho padrão é `Alt+V`. Não há atalho reservado do Windows para essa combinação (diferente de `Alt+Tab`, `Alt+F4`, `Alt+Esc`, `Alt+Space`, por exemplo). Alguns programas usam `Alt` seguido de uma tecla como atalho de menu ("access key"), mas isso é sequencial — pressionar `Alt` e `V` **simultaneamente** é interceptado pelo AutoHotkey antes de virar um atalho de menu do aplicativo, então na prática não há conflito.

Se ainda assim `Alt+V` colidir com algum atalho específico de um aplicativo que você usa, troque o atalho editando a primeira linha executável do script:

```ahk2
!v::VolumeElipsoide()
```

Por exemplo, para usar `Ctrl+Alt+V`:

```ahk2
^!v::VolumeElipsoide()
```

## Como funciona

O AutoHotkey não tem uma forma universal de ler o "texto selecionado" em qualquer aplicativo, então o script usa a área de transferência: copia a seleção (`Ctrl+C`), calcula o volume, cola o resultado (`Ctrl+V`) e restaura o conteúdo original da área de transferência logo em seguida. O efeito para o usuário é transparente — a área de transferência volta ao que estava antes do `Alt+V`.

## Limitações conhecidas

- Depende de `Ctrl+C`/`Ctrl+V` funcionarem no aplicativo de destino (funciona na grande maioria dos editores, navegadores e sistemas de laudo; campos protegidos ou alguns terminais podem não suportar).
- Windows apenas (AutoHotkey não roda em macOS/Linux).

## Licença

[MIT](./LICENSE)
