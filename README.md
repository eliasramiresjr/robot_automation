# Automation Testing Practice — Robot Framework + Playwright

Suíte de testes automatizados E2E para o site [Automation Testing Practice](https://testautomationpractice.blogspot.com/), desenvolvida com **Robot Framework** e **Browser Library (Playwright)** utilizando o padrão **Page Object Model (POM)** e escrita **BDD (Cucumber/Gherkin)**.

---

## Stack Tecnológica

- **Python 3.10+**
- **Robot Framework** (`robotframework>=7.0`)
- **Robot Framework Browser / Playwright** (`robotframework-browser>=18.0.0`)
- **RequestsLibrary** (`robotframework-requests>=0.9.7`) — validação HTTP para *Broken Links*
- **Pabot** (`robotframework-pabot>=2.18.0`) — execução paralela

---

## Estrutura do Projeto

```text
robot_automation/
├── .gemini/
│   ├── agents/
│   │   └── test-runner.md          # Agente QA para execução e diagnóstico (robot-test-runner)
│   └── skills/
│       └── code-review/SKILL.md    # Skill de revisão de código
├── data/                           # Massa de teste para uploads (sample_single.txt, sample_multi_*.txt)
├── docs/
│   ├── app.feature                 # Especificação BDD em inglês (Cucumber)
│   └── archictecture.md            # Documentação da arquitetura em camadas
├── resources/
│   ├── config/
│   │   └── env.resource            # URL base, browser, modo headless, timeout e diretório de saída
│   ├── elements/                   # Locators isolados por domínio (*_elements.resource)
│   ├── pages/                      # Page Objects com ações e validações (*_page.resource)
│   └── steps/                      # Step Definitions BDD (*_steps.resource)
├── tests/                          # Suítes de teste (.robot) — 8 suítes, 29 cenários
├── results/                        # Relatórios e evidências geradas na execução
└── requirements.txt
```

Para mais detalhes sobre as camadas e convenções, consulte [docs/archictecture.md](docs/archictecture.md).

---

## Suítes de Teste

| Suíte | Cobertura | Cenários |
| :--- | :--- | :---: |
| `tests/01_navigation.robot` | Cabeçalho, menu principal e links de navegação | 2 |
| `tests/02_data_entry_form.robot` | Formulário pessoal, radio, checkboxes, selects e date pickers | 5 |
| `tests/03_file_upload.robot` | Upload de arquivo único e múltiplos arquivos | 2 |
| `tests/04_web_tables.robot` | Tabela estática, tabela dinâmica e tabela paginada | 3 |
| `tests/05_alerts_and_popups.robot` | Simple, Confirmation, Prompt alerts, novas abas e popups | 4 |
| `tests/06_widgets_interactions.robot` | Wikipedia, botão dinâmico, hover, double click, drag & drop, slider, dropdown e SVG | 8 |
| `tests/07_links_and_broken_links.robot` | Links externos e validação de status HTTP (*Broken Links*) | 2 |
| `tests/08_footer_and_shadow_dom.robot` | Formulários de rodapé, Shadow DOM / Nested Shadow DOM e contador de visitantes | 3 |
| **Total** | | **29** |

---

## Pré-requisitos e Instalação

1. Instale as dependências Python:
   ```bash
   pip3 install -r requirements.txt
   ```

2. Inicialize os binários do Playwright para a Browser Library:
   ```bash
   rfbrowser init
   ```

---

## Configuração (`resources/config/env.resource`)

As variáveis padrão podem ser sobrescritas via linha de comando com `-v NOME:VALOR`:

| Variável | Valor Padrão | Descrição |
| :--- | :--- | :--- |
| `HEADLESS` | `${False}` | Executa com navegador visível (`False`) ou em modo headless (`True`) |
| `BASE_URL` | `https://testautomationpractice.blogspot.com/` | URL da aplicação alvo |
| `BROWSER` | `chromium` | Engine do Playwright (`chromium`, `firefox`, `webkit`) |
| `DEFAULT_TIMEOUT` | `15s` | Timeout padrão da Browser Library |
| `RESULTS_DIR` | `${EXECDIR}/results` | Diretório de saída dos relatórios |

---

## Executando os Testes

### Modo padrão (visual / headed, conforme `env.resource`)
```bash
robot -d results tests/
```

### Modo headless
```bash
robot -d results -v HEADLESS:True tests/
```

### Alterar o navegador
```bash
robot -d results -v BROWSER:firefox tests/
```

### Executar uma suíte específica
```bash
robot -d results tests/02_data_entry_form.robot
```

### Executar por tag
```bash
# Apenas testes marcados com a tag smoke
robot -d results -i smoke tests/
```

### Execução paralela com Pabot
```bash
pabot --processes 4 -d results tests/
```

---

## Relatórios

Após a execução, os arquivos são gerados na pasta `results/`:
- `results/report.html` — resumo visual da execução
- `results/log.html` — log detalhado passo a passo (com screenshots automáticos em caso de falha)
- `results/output.xml` — saída estruturada para integrações CI/CD
- `results/playwright-log.txt` — log interno do Playwright
- `results/test_report.md` — relatório consolidado em Markdown (gerado pelo agente `robot-test-runner`)

---

## CI/CD (GitHub Actions)

O workflow [ci-cd.yml](.github/workflows/ci-cd.yml) automatiza a validação, execução dos testes e publicação dos relatórios:

- **Gatilhos**:
  - `push` e `pull_request` na branch `main`
  - `workflow_dispatch`: execução manual permitindo escolher `browser` (`chromium`, `firefox`, `webkit`), `tags` (ex.: `smoke`) e `processes` (paralelismo do Pabot)
- **CI (`e2e-tests`)**:
  1. Configura Python 3.11, Node.js 20 e instala `requirements.txt`
  2. Inicializa o Playwright com dependências de sistema (`rfbrowser init --with-deps`)
  3. Executa validação estática (`robot --dryrun --outputdir results/dryrun tests/`)
  4. Roda a suíte em paralelo com Pabot em modo headless (`-v HEADLESS:True`)
  5. Publica a pasta `results/` como artifact (`robot-results`) mesmo em caso de falha
- **CD (`deploy-report`)**:
  - Em execuções na branch `main` (exceto PRs), publica os relatórios (`report.html` e `log.html`) no **GitHub Pages**.
  - *Pré-requisito no GitHub*: em **Settings → Pages → Build and deployment**, selecione **Source: GitHub Actions**.
