# agon app — app de treino (Flutter)

App do Agon: importa qualquer ficha de musculação e mostra o treino no mesmo formato. Hoje tem login
e a biblioteca vazia ("Meus treinos"); o resto entra pela Meta 2 do README da raiz.

| | |
| --- | --- |
| pacote Dart | `agon` |
| bundle id | `com.seven.agon` (provisório até as contas das lojas) |
| login | Emet `v1/emet/auth/external` (Google e Apple), `applicationCode` `agon-mobile` |
| APIs | Emet (`EMET_API_URL`) · Abraham (`ABRAHAM_API_URL`) · `Seven.Agon.Api` ainda não existe |
| idioma | só `pt` (sem paridade de ARB) |
| Flutter | `.flutter-version` |

## A base é cópia, não dependência

- Veio do app do Eden, que veio do `abraham-mobile`: `api/http` (refresh single-flight no 401,
  `traceparent`, relato de 5xx), `api/auth`, `core/{auth,config,bootstrap,observability,toast}`,
  `analysis_options.yaml`, `tool/coverage.sh`, `tool/comments` e `tool/check-claude-md.sh`.
- Não consome o `kairos_shared`. Correção num dos três apps **não chega aos outros**: bug na base são
  três correções (Agon, Eden, `abraham-mobile`).
- Ficou de fora: login por e-mail e senha, esqueci a senha, troca de senha, alertas de incidente
  (Firebase) e a migração de tokens do `SharedPreferences`.

## A sessão mora no keystore

- `AuthTokenStorage` grava os tokens só no `flutter_secure_storage`, com prefixo `agon_`; no iOS o
  item é `first_unlock_this_device` (não migra por backup). Backup do Android desligado.
- O login é **só** Google e Apple, pelo Emet. Apple só aparece no iOS.
- O refresh desloga localmente em 401/403; falha de rede não desloga.
- **Resposta de refresh só vale para o token que foi enviado.** Se a sessão mudou no meio (saída ou
  outra conta), o resultado é descartado — `test/api/refresh_session_race_test.dart`.
- `requiresPolicyReacceptance` é guardado, mas a tela de aceite dos termos ainda não existe.
- Testes: duplo em memória instalado para a suíte inteira em `test/flutter_test_config.dart`.

## Tema

- `AgonPalette` (`theme/agon_theme.dart`) com as cores do README da raiz. Widget lê cor por
  `context.palette`. Claro e escuro seguem o sistema.
- Títulos e números em Oswald (`AgonTheme.display`), texto em Inter. As duas são fontes variáveis:
  peso por `FontVariation('wght', …)`.
- **O laranja (`primary`) leva texto escuro** (`onPrimary` preto): branco sobre `#F26B1D` não passa no
  contraste. Destaque em texto usa `accent` (laranja escuro no claro, laranja no escuro).
- A silhueta da marca é `assets/images/agon_figure.png`, uma máscara tingida por `AgonFigure`.

## Comandos

```bash
cp assets/env/env.example assets/env/local.env   # o asset é declarado no pubspec
flutter pub get
flutter analyze          # tem de sair limpo; nunca silencie com // ignore_for_file
./tool/coverage.sh --check 85   # o gate real do CI, sobre a cobertura REAL
(cd tool/comments && dart pub get && dart run bin/comments.dart --check)   # sem comentários
bash tool/check-claude-md.sh    # este arquivo contra o código
flutter build apk --debug && flutter build ios --debug --no-codesign
```

- **Coverage:** gate de **85%** via `tool/coverage.sh` (exclui as localizações geradas).
- `dart format` só depois do `flutter pub get`: sem o `very_good_analysis` resolvido ele formata
  com o estilo errado.

## Sem comentários

- Nada de comentário — nem `//`, nem doc comment `///`, nem TODO. Intenção vai no nome; o porquê vai
  no PR, no commit ou em `docs/`.
- Só sobrevivem marcadores que uma ferramenta lê: lista `_allowed` em
  `tool/comments/lib/comments.dart` (mudar passa por review).
- Gate: `dart run bin/comments.dart --check`, no job `flutter` da CI. `--fix` remove, `--verify <ref>`
  prova que só comentário saiu.

## Armadilhas

- **Release do Android sem `android/key.properties` falha de propósito** (`checkReleaseSigning`).
  Não volte para a chave de debug.
- **`compileSdk = 37`** por causa do `flutter_secure_storage` 11.
- **`AppConfig` falha rápido** se a URL de uma API resolver para localhost num build de release.
- O URL scheme do Google no iOS vem de `ios/Flutter/Google.xcconfig` (gitignorado, opcional).
- **O repo é público: PR de fork roda sempre no `ubuntu-latest`.** O `CI_RUNNER_LINUX` da org só vale
  para push e PR do próprio repo (`runs-on` do `app.yml`), para código de terceiros nunca chegar a
  um runner self-hosted. Não simplifique para o `runs-on` dos repos privados.
- **Build de release quebra onde o debug passa.** Upgrade de Flutter, `compileSdk` ou plugin só está
  verificado depois de `flutter build apk --release`.
