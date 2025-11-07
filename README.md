# Habit

Aplicativo iOS em SwiftUI que demonstra um fluxo básico de autenticação e uma tela principal (Home).

## Visão geral
Este projeto é um exemplo compacto de estrutura de app SwiftUI com as telas e responsabilidades separadas por pastas: Splash, Sign In, Sign Up e Home. É útil como base para iniciar um app com autenticação e navegação por abas.

Principais responsabilidades:
- Tela de Splash controlada por `SplashViewModel` e estado `SplashUIState`.
- Autenticação (Sign In) com `SignInView` e `SignInViewModel`.
- Cadastro (Sign Up) com `SignUpView` e `SignUpViewModel`.
- Tela principal/Home com `HomeView` e `HomeViewModel`.
- Navegação modular via routers (`SignInViewRouter`, `SignUpViewRouter`, `SplashViewRouter`).
- Abas principais em `MainTabView` (em `TabView/MainTabView.swift`).

## Estrutura de pastas (resumida)
- `HabitApp.swift` — ponto de entrada do app (`@main`).
- `Splash/` — View, ViewModel e Model da splash screen.
- `SignIn/`, `SignUp/` — telas de autenticação e cadastro (View / ViewModel / Model / Router).
- `Home/` — tela principal do app.
- `TabView/` — `MainTabView` com a navegação por abas.
- `Common/` — utilitários e tipos compartilhados (ex.: `Gender.swift`).
- `Assets.xcassets/` — ícones e imagens do app (logo em `logo.imageset`).

Arquivos-chave
- `HabitApp.swift` — inicialização e root view.
- `Splash/View/SplashView.swift`, `Splash/ViewModel/SplashViewModel.swift`, `Splash/Model/SplashUIState.swift`.
- `SignIn/View/SignInView.swift`, `SignIn/ViewModel/SignInViewModel.swift`, `SignIn/SignInViewRouter.swift`.
- `SignUp/View/SignUpView.swift`, `SignUp/ViewModel/SignUpViewModel.swift`, `SignUp/SignUpViewRouter.swift`.
- `Home/View/HomeView.swift`, `Home/ViewModel/HomeViewModel.swift`.
- `TabView/MainTabView.swift` — configuração das tabs.

## Como rodar
1. Abra a pasta do projeto no Xcode (abra `Habit.xcodeproj` ou a pasta se for um Swift Package / Xcode project).
2. Selecione um simulador ou dispositivo real.
3. Build & Run (Cmd+R).

Dicas: use as SwiftUI Previews para validar visualmente as views (`SplashView`, `SignInView`, `SignUpView`, `HomeView`).

## Fluxo de navegação
- O app inicia em `SplashView` (controlado por `SplashViewModel`).
- Após um curto delay ou checagem de sessão, a splash navega para Sign In ou diretamente para Home, conforme a lógica do ViewModel.
- `SignInView` permite autenticar; pode navegar para `SignUpView` ou para `HomeView` via routers.
- `SignUpView` realiza cadastro e, ao término, deve redirecionar para `HomeView`.

## Observações e próximos passos
- Substituir delays/prints por chamadas reais a API e armazenamento seguro de tokens.
- Implementar validação robusta nos formulários de Sign Up e Sign In.
- Centralizar estados de loading e erro com componentes reutilizáveis.
- Adicionar testes unitários para ViewModels e utilização de um mock de rede para testes de integração.

## Recursos
- Logo e assets: `Assets.xcassets/logo.imageset`

---

Se quiser, posso também:
- adicionar exemplos de testes unitários para os ViewModels;
- criar um checklist de validação para as telas de autenticação;
- ou adaptar o README para inglês e incluir badges de CI/coverage.

Arquivo atualizado: `README.md`

