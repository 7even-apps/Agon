# README do Agon e identidade inicial — desenho curto

## Intenção e porquê

Escrever o README completo do Agon (marca *seven.*) e adicionar a identidade visual inicial ao repositório.
O repositório vai ser cadastrado na FullCup (crowdfunding de projetos de IA, em homologação) para um teste
ponta a ponta da plataforma. O README é a página que apoiadores leem primeiro, e depois é a porta de entrada
de quem vai construir.

## Objetivos

- Explicar com clareza o problema, a solução e o objetivo do Agon para apoiadores e investidores (primeira metade).
- Descrever a arquitetura e o roadmap para desenvolvedores (segunda metade).
- Mostrar a identidade visual (logo e ícone) no topo.

## Não-objetivos

- Nenhum código de produto, scaffold ou dependência nesta entrega.
- Nenhum número financeiro real: os valores da captação ficam como campos a preencher.

## Anti-objetivos

- Prometer integração direta com o Strava ou o MyFitnessPal (a API do MFP está fechada e os termos do Strava proíbem usar os dados em IA).
- Vender o Agon como contador de repetições, rede social, substituto de personal ou app de dieta com macros.

## Restrições

- Stack definida pelo usuário: Flutter, MongoDB, login só com Google e Apple, app gratuito com anúncios.
- O MongoDB Atlas Device Sync foi descontinuado, então o app fala com uma API própria.
- A silhueta da marca é uma prévia da Depositphotos: o README marca a identidade como provisória até a licença.

## Abordagens consideradas

- **A. Produto Seven todo em Postgres.** Reuso máximo e um banco só, mas abandona o MongoDB.
- **B. Produto Seven com o domínio do Agon em MongoDB. ← escolhida.** Login (Abraham, JWKS Google/Apple), licenciamento (Agon Pro via Stripe ou Mercado Pago) e IA (`Seven.Adapters.LLM`, com teto de gasto) vêm do Seven. Os treinos, a biblioteca e os goals ficam no MongoDB Atlas, com o Atlas Vector Search, por meio de um `Seven.Adapters.MongoDB` novo. Treino é documento: as notações variam muito.
- **C. Repositório próprio com tudo duplicado.** Independente e visível, mas refaz login, IA e licenciamento.

## Decidido na conversa

- Público: os dois, com apoiadores e investidores primeiro.
- Modelo: gratuito com anúncios discretos (nunca no meio do treino; anúncio com recompensa dá +1 importação),
  limite mensal de IA no plano grátis e Agon Pro opcional (sem anúncios, IA ilimitada). Os dados não são vendidos.
- Integrações de saúde via **Apple Health e Health Connect**. Por eles chegam Apple Watch, Samsung Health,
  Strava, MyFitnessPal e Garmin. Integração direta com Strava e MFP fica como "parcerias futuras".
- Backend: host `Seven.Agon.Api` (.NET 10 Minimal API) no monorepo Seven. Este repositório guarda o README,
  a documentação e o app Flutter (seguindo as convenções do `kairos-shared`).
- Captação em quatro metas (a FullCup aceita de 2 a 5, cada uma fechada com commit público e nota de entrega):
  **1. Template + importação por IA** (PDF/foto/texto → template, com a API e o login) → **2. App MVP** (biblioteca,
  treino ativo, sincronização) → **3. Lançamento** (goals, gamificação, Apple Health/Health Connect, anúncios, lojas)
  → **4. Agon Pro** (plano pago, criação por IA com base vetorizada, Apple Watch).
- Valores em US$, como campos a preencher. Recompensas apenas não financeiras (testador antecipado, nome nos
  créditos, voto no roadmap), porque a FullCup proíbe preço, desconto ou licença como recompensa.
- Transparência: registro público do custo de IA por importação (já sai do registro de uso do `Seven.Adapters.LLM`).

## Estrutura do README

As seções 2 a 6 seguem os títulos que a FullCup usa para preencher a campanha a partir do README.

1. Logo + tagline + aviso de status (em desenvolvimento, campanha na FullCup)
2. Propósito (o problema, com os três exemplos reais de ficha anonimizados)
3. O que é (importar → padronizar → acompanhar; funcionalidades; exemplo do template único)
4. Para quem é
5. O que a campanha financia (metas com entregas e prova, uso dos recursos, valores em US$ a preencher, recompensas não financeiras, registro público de custo de IA)
6. Limites honestos (o que o Agon não é; a IA pode errar a leitura de uma ficha e o usuário revisa antes de salvar; dependência de Apple Health/Health Connect; identidade provisória)
7. Modelo de negócio
8. Roadmap
9. — Para desenvolvedores —
10. Arquitetura (diagrama mermaid: app Flutter → Seven.Agon.Api → Abraham / LLM / MongoDB Atlas; Health Kit/Connect no device)
11. Modelo do template de treino (exemplo em JSON cobrindo séries por tipo, técnica, super-série, rodízio, periodização)
12. Stack, estrutura do repositório e como contribuir
13. Marca e licença

## Fica para quem escreve

- O texto final, o tom e o exemplo de template, desde que cubram as notações dos três PDFs.
- A licença do repositório: proposta "todos os direitos reservados" até decidir open source.

## Ativos

- `assets/brand/agon-identidade-preview.png`, copiado de `~/Downloads/seven.agon — Laranja@2x.png`.
