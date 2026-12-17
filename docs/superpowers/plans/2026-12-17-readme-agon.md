# README do Agon — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Publicar o README completo do Agon, com a identidade visual inicial, pronto para a FullCup gerar a campanha a partir dele.

**Architecture:** Só documentação: um `README.md` em português, a imagem da marca em `assets/brand/`, e um diagrama mermaid que o GitHub renderiza.

**Tech Stack:** Markdown (GitHub-flavored), Mermaid.

**Spec:** `docs/superpowers/specs/2026-12-17-readme-agon-design.md`

## Global Constraints

- Seções 2–6 com os títulos: Propósito, O que é, Para quem é, O que a campanha financia, Limites honestos.
- Valores em US$, como campos a preencher (`US$ —`). Nenhum número financeiro inventado.
- Recompensas apenas não financeiras.
- Strava e MyFitnessPal só "via Apple Health / Health Connect". Integração direta só como "parcerias futuras".
- Nenhum nome pessoal nos exemplos de ficha.
- Identidade marcada como provisória (vetor da Depositphotos sem licença).
- Licença: "todos os direitos reservados".

## Review Focus

- Links relativos quebrados (imagem, spec): todo caminho citado precisa existir no repositório.
- Mermaid inválido não renderiza no GitHub: a sintaxe tem que passar no parser.
- O exemplo JSON do template precisa ser JSON válido e cobrir as notações: aquecimento, feeder, top set, back-off, faixa de reps, pirâmide, "10+MAX+MAX", cadência, técnica (rest-pause, drop set), super-série/bi-set, cardio, rodízio sem dia fixo, periodização com deload.
- A FullCup lê o README para preencher a campanha: os títulos das seções 2–6 precisam estar como `##`.

---

### Task 1: Identidade visual no repositório

**Files:**
- Create: `assets/brand/agon-identidade-preview.png` (cópia de `~/Downloads/seven.agon — Laranja@2x.png`)

- [ ] Copiar a imagem e conferir com `file assets/brand/agon-identidade-preview.png` → `PNG image data`.
- [ ] Commit: `docs: identidade visual inicial do Agon (prévia)`.

### Task 2: README

**Files:**
- Modify: `README.md`

- [ ] Escrever as 13 seções da "Estrutura do README" do spec, na ordem dele.
- [ ] Validar o JSON do template: extrair o bloco ```json e rodar `python3 -m json.tool` → sem erro.
- [ ] Validar o mermaid: `npx -y @mermaid-js/mermaid-cli -i <bloco>.mmd -o /tmp/x.svg` → gera o SVG.
- [ ] Conferir os links relativos: cada `](caminho)` local existe.
- [ ] Commit: `docs: README completo do Agon`.
