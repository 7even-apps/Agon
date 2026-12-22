# App Flutter: base e login (começo da Meta 2), desenho curto

## Intenção

Começar o app do Agon pelo primeiro passo da Meta 2 ("Projeto Flutter e login"): um projeto Flutter em
`app/` com a base já testada no ecossistema Seven e o login com Google e Apple funcionando em iOS e Android.

## Decisões

- **De onde veio a base (decisão do usuário):** do mesmo jeito que o app do Eden, que por sua vez veio do
  `abraham-mobile`. O código foi copiado do `app/` do Eden, que já é essa base limpa, e não referenciado.
- **O que veio:** cliente HTTP com renovação de token no 401 (single-flight), `traceparent` e relato de
  5xx; a sessão em `flutter_secure_storage`; `AppConfig` com proteção contra localhost em release; o
  relato de erros do cliente; os toasts; o lint estrito (`very_good_analysis`); a medição de cobertura
  sem os arquivos gerados; o CI.
- **O que ficou de fora:** o mesmo que no Eden: login por e-mail e senha, esqueci a senha, troca de
  senha, alertas de incidente com Firebase e a migração de tokens antigos.
- **Decisões minhas:**
  - pacote `agon`, bundle `com.seven.agon` (provisório), `applicationCode` `agon-mobile`;
  - só pt-BR;
  - tema claro e escuro seguindo o sistema, com a paleta do README e as fontes da marca (Oswald e Inter
    embarcadas, variáveis);
  - laranja como cor primária com texto escuro, porque branco sobre `#F26B1D` não passa no contraste;
  - ícone em 1024 px a partir da silhueta de `assets/brand/agon-logo-claro.png`, preta sobre o laranja,
    e a mesma silhueta como máscara tingida dentro do app;
  - a tela inicial é "Meus treinos", a biblioteca, vazia por enquanto;
  - Apple só no iOS;
  - release do Android que falha sem `key.properties`;
  - CI no GitHub Actions com format, analyze e cobertura real mínima de 85%.

## O que existe ao fim

- Uma tela de login e a "Meus treinos" vazia, com a opção de sair.
- 105 testes e 86% de cobertura real.
- O app compila para Android e iOS.

## Pendências fora do código

- Cadastrar `agon-mobile` no Emet.
- Criar os clientes OAuth do Google (Web, iOS e Android com o SHA-1).
- Habilitar Sign in with Apple no App ID.
- Criar a chave de upload do Android.
- Criar a tela de aceite dos termos (`requiresPolicyReacceptance`).
- Trocar a silhueta do ícone quando o símbolo definitivo da marca sair (a de hoje é de baixa resolução).
