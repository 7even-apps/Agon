<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/brand/agon-logo-escuro.png">
    <img src="assets/brand/agon-logo-claro.png" alt="seven. AGON" width="560">
  </picture>
</p>

<h1 align="center">Agon</h1>

<p align="center">
  <strong>Seu treino, num só lugar.</strong><br>
  Importe qualquer ficha de musculação, em PDF, foto ou texto, e a IA transforma tudo num treino padronizado, fácil de seguir e sincronizado na nuvem.
</p>

<p align="center">
  <em>Um produto <strong>seven.</strong> · App mobile gratuito · iOS e Android</em>
</p>

> **Status:** em desenvolvimento. Este README é a base da campanha do Agon na [FullCup](https://qa.fullcup.ai/).

---

## Propósito

Quem treina musculação recebe o treino de todo jeito: um PDF do personal, uma planilha baixada, uma foto da ficha da academia, um texto no WhatsApp. Cada um vem num formato e numa notação diferentes, e nenhum foi feito para ser seguido no celular, entre uma série e outra.

Três fichas reais, do mesmo aluno, mostram o tamanho da bagunça:

| Ficha | Como vem escrita |
| --- | --- |
| **Treino ABCD** (PDF de programa personalizado) | Rodízio de 8 sessões sem dia fixo, "1ª passagem pesada 6-10 reps, 2ª passagem volume 10-12", `4×6-8`, técnicas como *rest-pause* e *drop set*, descanso diferente para compostos e isolados, "regra das 12 reps" para subir carga |
| **Ficha F** (ficha de academia) | Super-séries, cadência `01:02`, reps em pirâmide `30 25 20 15 10`, notação como `10+MAX+MAX`, intervalo `60"` |
| **Planilha semanal A–G** (texto) | `2WS, 1FS, 6TS, 2BS` (aquecimento, *feeder*, *top set*, *back-off*), bi-set, HIIT na bike, dia de descanso com vacuum, periodização "1 semana preparatória + 6 de choque + 1 de deload a 60%" |

São três formatos sem nada em comum. Trocar de programa significa recomeçar do zero, e acompanhar o treino vira caçar o arquivo certo na galeria.

**O Agon existe para acabar com isso:** qualquer treino entra, e todos saem no mesmo formato, claros e prontos para usar.

## O que é

O Agon é um app mobile nativo e gratuito que organiza a sua vida de treino em três passos.

### 1. Importar ou criar

- **Importar com IA:** envie um PDF, tire uma foto da ficha ou cole o texto. A IA lê, entende a notação e converte para o **template único do Agon**. Antes de salvar, você revisa e ajusta.
- **Criar com IA:** não tem treino? Conte o seu objetivo, a sua frequência e o equipamento disponível, e a IA monta um programa usando prompts contextualizados e uma base de conhecimento de treino vetorizada.

### 2. Padronizar

Todo treino vira o mesmo **template**: sessões, exercícios, séries por tipo, faixas de repetição, técnicas, descanso, cadência, super-séries, cardio, rodízio e periodização. A IA não inventa um formato novo para cada ficha, ela preenche sempre o mesmo. É isso que deixa o app simples de usar, seja qual for a origem do treino.

### 3. Acompanhar

- **Biblioteca pessoal:** guarde quantos treinos quiser, sincronizados na nuvem.
- **Treino ativo:** escolha qual programa está valendo e por quanto tempo (por exemplo, 8 semanas). O app mostra a sessão do dia e a próxima do rodízio.
- **Goals diários de treino e de refeição:** marque se cumpriu ou não. É **opcional e só para gamificação**, com sequências e conquistas, sem cobrança.
- **Integração com a saúde do aparelho:** atividade e calorias vêm do **Apple Health** (iPhone e Apple Watch) e do **Health Connect** (Android, Samsung Health, Wear OS). Por eles também chegam os dados de apps como **Strava**, **MyFitnessPal** e **Garmin Connect**, que já escrevem nessas centrais.
- **Login simples:** só com **Google** ou **Apple**, sem senha nova para lembrar.

### Como o template fica na tela

```
┌─────────────────────────────────────────┐
│ Treino ABCD · semana 3 de 8      ● ativo │
│ Hoje: A1 — Peito primeiro               │
│ Peito · Ombro · ~55 min                 │
├─────────────────────────────────────────┤
│ 1  Supino inclinado halteres            │
│    2× aquecimento 12 · 4× 6-8           │
│ 2  Supino inclinado Hammer              │
│    3× 8-10 · rest-pause                 │
│ 3  Peck deck            3× 10-12        │
│ 4  Elevação lateral     4× 10-12  R'n'P │
├─────────────────────────────────────────┤
│ Goal do dia   [ ✓ treinei ]  [ refeição ]│
│ Atividade: 412 kcal · Apple Health      │
└─────────────────────────────────────────┘
```

## Para quem é

- **Quem treina com personal ou consultoria online** e recebe o programa em PDF ou planilha.
- **Quem pega a ficha na academia** e hoje vive com a foto dela na galeria.
- **Quem quer começar** e precisa de um treino montado com critério, sem pagar por isso.
- **Personais e consultorias**, no futuro, como canal de entrega dos programas para os alunos (veja o [Roadmap](#roadmap)).

## O que a campanha financia

A campanha financia **construir o Agon e manter a IA rodando** até o app se pagar com anúncios. Ela está dividida em quatro metas, e cada meta só conta como entregue com **commit público e nota de entrega** neste repositório.

| Meta | Entrega | Prova | Valor |
| --- | --- | --- | --- |
| **1. Template + importação por IA** | Template único de treino, importação de PDF, foto e texto, API `Seven.Agon.Api` e login Google/Apple | Os três tipos de ficha do [Propósito](#propósito) importados corretamente, com testes | US$ 80 |
| **2. App MVP** | App Flutter com biblioteca, treino ativo, sessão do dia e sincronização na nuvem | Build de teste (TestFlight e teste interno do Google Play) | US$ 245 |
| **3. Lançamento** | Goals diários e gamificação, Apple Health e Health Connect, anúncios, publicação nas lojas + 3 primeiros meses no ar | App publicado na App Store e no Google Play | US$ 660 |
| **4. Agon Pro** | Plano pago opcional, criação de treino por IA com base vetorizada, Apple Watch + meses 4 a 6 no ar | Plano ativo nas lojas e criação por IA em produção | US$ 600 |
| | | **Total** | **US$ 1.585** |

**Para onde vai o dinheiro, em ordem de prioridade:**

1. **Uso de IA:** no desenvolvimento e em cada importação ou criação de treino.
2. **Infraestrutura:** MongoDB Atlas, hospedagem da API e armazenamento dos arquivos importados.
3. **Contas de desenvolvedor:** Apple Developer Program e Google Play Console.
4. **Lançamento:** página do app, material para as lojas e primeiros testes com usuários.

### Custo estimado

A meta total cobre a construção (~5 meses) e os **6 primeiros meses com o app no ar**. O valor não inclui as horas de desenvolvimento nem a marca.

| Item | Como foi calculado | Valor |
| --- | --- | --- |
| Lojas | Apple Developer US$ 99/ano + Google Play US$ 25 (uma vez) | US$ 124 |
| Construção | ~5 meses × (infra ~US$ 30 + IA de testes ~US$ 40) | US$ 350 |
| Operação | 6 meses × (infra ~US$ 60 + IA ~US$ 90 para ~2 mil usuários ativos) | US$ 900 |
| Margem | ~15%, arredondada por meta | US$ 211 |
| **Total** | | **~US$ 1.585** |

Cada meta recebe a sua parte: as lojas entram na Meta 2 (o TestFlight exige a conta Apple), e a operação se divide entre as Metas 3 e 4.

**Quanto custa a IA por treino importado.** Uma ficha completa gasta cerca de 8 mil tokens de entrada e 8 mil de saída.

| Modelo | Preço por 1M tokens (entrada / saída) | Por importação |
| --- | --- | --- |
| Gemini 3.1 Flash-Lite | US$ 0,25 / 1,50 | ~US$ 0,014 |
| Gemini 2.5 Flash | US$ 0,30 / 2,50 | ~US$ 0,022 |
| Claude Sonnet 4.5 (reserva para fichas difíceis) | US$ 3 / 15 | ~US$ 0,14 |

A conta usa **~US$ 0,03 por operação de IA**, já contando novas tentativas e as fichas que vão para o modelo de reserva.

**Como o custo cresce**, supondo 1,5 operação de IA por usuário ativo por mês:

| Usuários ativos/mês | IA | Infra | Total/mês |
| --- | --- | --- | --- |
| 500 | ~US$ 23 | ~US$ 20 a 45 | ~US$ 45 a 70 |
| 2.000 | ~US$ 90 | ~US$ 45 a 60 | ~US$ 135 a 150 |
| 10.000 | ~US$ 450 | ~US$ 100 a 130 | ~US$ 550 a 580 |

Acima de ~2 mil usuários, quem paga a IA são os anúncios, o limite mensal do plano grátis e o Agon Pro. Um **teto de gasto mensal** no backend corta as chamadas de IA se o mês sair do previsto, então a conta nunca foge do controle.

> Preços consultados em dezembro de 2026 e sujeitos a mudança. A campanha vai publicar o custo real ao fim de cada meta.

**Transparência de custo:** cada chamada de IA já é registrada com modelo, tokens e custo pelo adapter de IA do Seven. O Agon vai publicar **o custo médio de IA por importação**, atualizado a cada meta. É a resposta direta a "como um app gratuito paga a IA?".

**Recompensas (não financeiras):**

- **Testador antecipado:** acesso às builds de teste antes do lançamento.
- **Créditos:** seu nome na tela "Quem apoiou o Agon".
- **Voz no roadmap:** voto nas próximas funcionalidades depois da Meta 4.

## Limites honestos

- **A IA pode ler errado uma ficha.** Foto torta, letra à mão e abreviação inventada pelo personal confundem qualquer modelo. Por isso **nada é salvo sem a sua revisão**: a importação mostra o que entendeu e você corrige antes de confirmar.
- **O Agon não conta repetições** nem vigia sua execução. Ele mostra o treino e deixa você marcar o dia. Quem sabe se a série foi bem feita é você.
- **Não é rede social, não substitui um personal e não é app de dieta.** Os goals de refeição são marcações simples de "cumpri ou não", sem contagem de macros. Quem quiser macros continua no MyFitnessPal, e o Agon lê o que ele grava na saúde do aparelho.
- **Strava e MyFitnessPal chegam por tabela.** A API do MyFitnessPal está fechada para novos parceiros, e os termos do Strava proíbem usar os dados deles em IA. Por isso o Agon lê os dados pelo Apple Health e pelo Health Connect, e só os dados que esses apps já gravam lá.
- **O plano gratuito tem limite mensal de IA.** É ele que mantém o app gratuito. O limite é generoso, e anúncios com recompensa liberam importações extras.

## Modelo de negócio

O Agon é **gratuito de verdade**: biblioteca, treino ativo, goals, integração com a saúde e sincronização não custam nada.

| | Grátis | Agon Pro (opcional) |
| --- | --- | --- |
| Biblioteca, treino ativo, goals, sincronização | ✓ | ✓ |
| Apple Health / Health Connect | ✓ | ✓ |
| Importações e criações por IA | Limite mensal + extras por anúncio com recompensa | Ilimitadas |
| Anúncios | Discretos, nunca durante o treino | Sem anúncios |

- **Anúncios discretos:** aparecem em pontos neutros (biblioteca, tela de conclusão do dia), **nunca no meio da sessão**.
- **Anúncio com recompensa:** "assista e ganhe +1 importação por IA".
- **Agon Pro:** assinatura opcional pelas lojas, usando o licenciamento que o ecossistema Seven já tem.
- **Seus dados não são vendidos.** Dados de treino e de saúde servem só para o app funcionar para você.

## Roadmap

As durações contam a partir da abertura da campanha, em sequência. As datas no calendário dependem de quando ela abrir e de como as metas forem financiadas. Login, IA e licenciamento já existem no ecossistema Seven, e é por isso que a primeira meta é curta.

| Meta | Etapas de construção | Duração |
| --- | --- | --- |
| **1. Template + importação** | Esquema do template e testes com as 3 fichas do [Propósito](#propósito) → `Seven.Agon.Api` + adapter MongoDB → importação de texto → PDF → foto | 3–4 semanas |
| **2. App MVP** | Projeto Flutter e login → biblioteca → importação com revisão → treino ativo e sessão do dia | 4–6 semanas |
| **3. Lançamento** | Goals e gamificação → Apple Health / Health Connect → anúncios → testes com apoiadores → revisão das lojas | 6–8 semanas |
| **4. Agon Pro** | Assinatura nas lojas → criação de treino por IA com base vetorizada → Apple Watch | 4–6 semanas |
| | **Total** | **~4 a 6 meses** |

A Meta 3 é a mais longa porque depende de terceiros: a revisão da App Store e as permissões de dados de saúde costumam pedir ajustes.

**Depois das metas:** compartilhar treino por link, histórico de carga por exercício, modo personal (enviar programas aos alunos) e parcerias diretas com Strava e MyFitnessPal.

--- | --- |
| Meta 1 | Template único, importação por IA (PDF, foto, texto), API e login |
| Meta 2 | App MVP: biblioteca, treino ativo, sincronização |
| Meta 3 | Goals e gamificação, Apple Health / Health Connect, anúncios, lançamento nas lojas |
| Meta 4 | Agon Pro, criação de treino por IA, Apple Watch |
| Depois | Compartilhar treino por link, histórico de carga por exercício, modo personal (enviar programas aos alunos), parcerias diretas com Strava e MyFitnessPal |

---

# Para desenvolvedores

## Arquitetura

O Agon é um produto do ecossistema **seven.** e reaproveita o que já existe e já está testado lá: identidade, licenciamento e o adapter de IA. O domínio próprio do Agon (treinos, biblioteca e goals) vive no **MongoDB Atlas**, porque um treino é naturalmente um documento: cada ficha traz uma estrutura diferente, e um documento flexível acomoda isso melhor que tabelas.

```mermaid
flowchart LR
  subgraph Device["Celular"]
    App["App Flutter Agon"]
    Health["Apple Health / Health Connect"]
    Ads["SDK de anúncios"]
  end

  App -- "lê atividade e calorias" --> Health
  App --> Ads
  App -- "login Google / Apple" --> Emet["Emet<br/>login do Seven"]
  App -- "perfil e licença" --> Abraham["Abraham API<br/>identidade e licenças"]
  App -- "HTTPS + JWT" --> AgonApi["Seven.Agon.Api<br/>.NET 10 Minimal API"]

  AgonApi -- "valida sessão e plano" --> Abraham
  AgonApi --> Mongo[("MongoDB Atlas<br/>treinos, biblioteca, goals<br/>+ Atlas Vector Search")]
  AgonApi --> LLM["Seven.Adapters.LLM<br/>teto de gasto e registro de uso"]
  LLM --> Providers["Provedores de IA"]
```

| Peça | O que faz | Origem |
| --- | --- | --- |
| **App Flutter** | Interface, sessão do dia, goals, leitura da saúde do aparelho, anúncios | Este repositório, seguindo as convenções dos apps Flutter do Seven (`kairos-shared`) |
| **Seven.Agon.Api** | Endpoints do Agon: importação, biblioteca, treino ativo, goals | Novo host no monorepo Seven |
| **Emet** | Login Google/Apple (validação do token do provedor), refresh e sessões | Existente no Seven |
| **Abraham** | Contas, licenças (Agon Pro) e telemetria de erros do app | Existente no Seven |
| **Seven.Adapters.LLM** | Chamadas de IA em 5 provedores, roteamento por propósito, teto de gasto e registro de custo | Existente no Seven |
| **Seven.Adapters.MongoDB** | Persistência do domínio Agon e busca vetorial | Novo adapter no Seven |
| **MongoDB Atlas** | Banco de documentos e Vector Search (base de exercícios e conhecimento de treino) | Serviço gerenciado |

**Por que uma API, e não o app falando direto com o banco:** o Atlas Device Sync (Realm) foi descontinuado. Além disso, a chave de IA e o teto de gasto precisam ficar no servidor, nunca no celular.

### Fluxo de importação

1. O app envia o arquivo (PDF ou imagem) ou o texto para `Seven.Agon.Api`.
2. A API confere o plano do usuário e o limite mensal de IA.
3. Um modelo multimodal lê a ficha e preenche o **template**, sempre no mesmo esquema e com saída estruturada.
4. Os nomes de exercício são normalizados pela busca vetorial ("Pulley frente" = "Puxador frente"), para o histórico e a biblioteca falarem a mesma língua.
5. O resultado passa por validação de esquema, e o que não for válido volta marcado para revisão.
6. O app mostra o rascunho, o usuário revisa e confirma, e o treino entra na biblioteca.

## Template de treino

O template é o coração do Agon: **toda** ficha, de qualquer origem, vira este formato. O exemplo abaixo junta notações das três fichas do [Propósito](#propósito): aquecimento, *feeder*, *top set*, *back-off*, faixa de reps, pirâmide, `10+MAX+MAX`, cadência, técnicas, super-série, cardio, rodízio sem dia fixo e periodização com deload.

```json
{
  "nome": "Treino ABCD",
  "origem": { "tipo": "pdf", "importadoEm": "2026-12-17" },
  "rodizio": { "tipo": "sequencial", "ordem": ["A1", "B1", "C1", "D1", "A2", "B2", "C2", "D2"], "diaFixo": false },
  "periodizacao": [
    { "fase": "preparatória", "semanas": 1 },
    { "fase": "choque", "semanas": 6 },
    { "fase": "deload", "semanas": 1, "cargaPctTopSet": 60, "ateFalha": false }
  ],
  "regras": [
    "Completou todas as séries no topo da faixa? Aumenta a carga na próxima sessão."
  ],
  "sessoes": [
    {
      "id": "A1",
      "nome": "Peito primeiro",
      "grupos": ["peito", "ombro"],
      "duracaoMin": { "min": 50, "max": 60 },
      "descansoSeg": { "compostos": { "min": 120, "max": 180 }, "isolados": { "min": 60, "max": 90 } },
      "blocos": [
        {
          "tipo": "simples",
          "exercicios": [
            {
              "nome": "Supino inclinado com halteres",
              "series": [
                { "tipo": "aquecimento", "quantidade": 2, "reps": { "alvo": 12 }, "cargaPctTopSet": 30 },
                { "tipo": "feeder", "quantidade": 1, "reps": { "alvo": 3 }, "cargaPctTopSet": 85 },
                { "tipo": "top", "quantidade": 4, "reps": { "min": 6, "max": 8 }, "ateFalha": true },
                { "tipo": "backoff", "quantidade": 2, "reps": { "ateFalha": true }, "cargaPctTopSet": 70 }
              ]
            }
          ]
        },
        {
          "tipo": "simples",
          "exercicios": [
            {
              "nome": "Elevação lateral com halteres",
              "series": [{ "tipo": "trabalho", "quantidade": 4, "reps": { "min": 10, "max": 12 }, "tecnica": "rest-pause" }]
            }
          ]
        },
        {
          "tipo": "super-serie",
          "descansoSeg": 60,
          "exercicios": [
            {
              "nome": "Rosca Scott",
              "cadencia": "01:01",
              "series": [{ "tipo": "trabalho", "quantidade": 5, "reps": { "piramide": [30, 25, 20, 15, 10] } }]
            },
            {
              "nome": "Tríceps puxador",
              "cadencia": "01:02",
              "series": [{ "tipo": "trabalho", "quantidade": 4, "reps": { "sequencia": ["10", "MAX", "MAX"] } }]
            }
          ]
        },
        {
          "tipo": "cardio",
          "atividade": "Bike",
          "duracaoMin": 10,
          "protocolo": "HIIT: 1 min máximo / 30 s mínimo"
        }
      ]
    }
  ]
}
```

**Tipos de série:** `aquecimento`, `feeder`, `top`, `backoff`, `trabalho`.
**Repetições:** `alvo`, `min`/`max`, `piramide`, `sequencia` ou `ateFalha`.
**Técnicas:** `rest-pause`, `drop-set`, `bi-set`, `super-serie` e outras que a IA reconhecer, sempre normalizadas.
**Blocos:** `simples`, `super-serie` (inclui bi-set e tri-set) e `cardio`.

## Stack

| Camada | Tecnologia |
| --- | --- |
| App | Flutter (iOS e Android) |
| Login | Google Sign-In e Sign in with Apple, validados no Emet (login do Seven) |
| API | .NET 10 Minimal API (`Seven.Agon.Api`), arquitetura hexagonal do Seven (`Domain` ← `Application` ← `Adapters` ← `Api`) |
| Banco | MongoDB Atlas + Atlas Vector Search |
| IA | `Seven.Adapters.LLM` (Anthropic, Gemini, Vertex AI, OpenAI, Azure OpenAI), com teto de gasto |
| Saúde | Apple HealthKit, Android Health Connect |
| Monetização | SDK de anúncios no app e assinatura Agon Pro pelas lojas |

## Estrutura do repositório

```
.
├── README.md                  # este arquivo
├── assets/
│   └── brand/                 # logo e ícone do app
├── docs/
│   └── superpowers/
│       ├── specs/             # desenhos aprovados
│       └── plans/             # planos de implementação
└── app/                       # app Flutter: base e login prontos (ver app/README.md)
```

O backend (`Seven.Agon.Api` e `Seven.Adapters.MongoDB`) vive no monorepo **seven**, junto com o Abraham e o adapter de IA que ele reaproveita.

## Como contribuir

O projeto está no começo. Por enquanto, a melhor contribuição é **mandar fichas de treino reais** (sem dados pessoais) em formatos que ainda não aparecem aqui: elas viram casos de teste da importação. Abra uma issue com a ficha anexada.

Os desenhos ficam em [`docs/superpowers/specs/`](docs/superpowers/specs/), e cada meta da campanha é entregue com um commit público e uma nota de entrega.

## Marca e licença

<p>
  <img src="assets/brand/agon-icone.png" alt="Ícone do app Agon" width="120">
</p>

- **Marca:** *seven. AGON*, com tipografia condensada em caixa alta.
- **Arquivos:** [`assets/brand/agon-logo-escuro.png`](assets/brand/agon-logo-escuro.png) (logo sobre fundo escuro), [`assets/brand/agon-logo-claro.png`](assets/brand/agon-logo-claro.png) (logo sobre fundo creme) e [`assets/brand/agon-icone.png`](assets/brand/agon-icone.png) (ícone do app: silhueta escura sobre o laranja).
- **Tema:** [`assets/brand/agon-tema.png`](assets/brand/agon-tema.png) (paleta e tipografia, abaixo).
- **Símbolo:** ainda em definição. A silhueta atual é a base da identidade e pode mudar.

### Paleta e tipografia

<p align="center">
  <img src="assets/brand/agon-tema.png" alt="Paleta e tipografia do Agon" width="720">
</p>

| Cor | Hex | Uso |
| --- | --- | --- |
| Preto | `#0F0F0F` | Fundo escuro |
| Superfície | `#1C1C1C` | Cards no escuro |
| Creme | `#F2EDE4` | Fundo claro |
| Tinta | `#141414` | Texto |
| Laranja | `#F26B1D` | Cor primária, botões |
| Laranja escuro | `#B4480B` | Destaque no modo claro |
| Cinza | `#8A8580` | Texto secundário |
| Verde | `#3FB56B` | Recorde, meta batida |

| Fonte | Uso |
| --- | --- |
| [**Oswald**](https://fonts.google.com/specimen/Oswald) | Títulos e números: cargas, séries e tempos aparecem grandes, para ler de longe no meio do treino |
| [**Inter**](https://fonts.google.com/specimen/Inter) | Texto e interface |

As duas fontes são gratuitas no Google Fonts, sob a SIL Open Font License.

### Licença

- **Código e documentação:** © seven. Todos os direitos reservados, até a decisão sobre abrir o código.
