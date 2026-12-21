# Arquitetura do Projeto de Automação — Robot Framework + Playwright (Page Object Model)

## 1. Visão Geral

Este documento define a arquitetura de referência para a suíte de testes automatizados E2E do site **Automation Testing Practice** (`https://testautomationpractice.blogspot.com/`), utilizando **Robot Framework** com o motor **Playwright** (através da biblioteca oficial `robotframework-browser`), estruturada no padrão **Page Object Model (POM)** e alinhada aos cenários BDD descritos em [app.feature](../app.feature).

---

## 2. Stack Tecnológica

| Componente | Tecnologia / Biblioteca | Finalidade |
| :--- | :--- | :--- |
| Linguagem Base | Python 3.10+ | Runtime do Robot Framework e gerenciamento de dependências |
| Framework de Testes | `robotframework` | Orquestração de suítes, keywords, relatórios e execução por tags |
| Motor de Automação Web | `robotframework-browser` (Playwright) | Automação rápida e resiliente em Chromium, Firefox e WebKit, com suporte nativo a Shadow DOM, iframes, diálogos, downloads, uploads e múltiplas abas |
| Requisições HTTP | `robotframework-requests` | Validação direta de status HTTP para os cenários de *Broken Links* (400–503) |
| Execução Paralela | `robotframework-pabot` | Paralelização de suítes/testes em CI/CD |
| Especificação BDD | Gherkin (`app.feature`) | Documentação viva dos cenários em inglês no padrão Cucumber/BDD |

---

## 3. Arquitetura em Camadas

A arquitetura separa claramente **o que** está sendo testado (cenários BDD), **como** os passos se conectam às páginas (Steps) e **onde** os elementos e interações residem (Page Objects).

```mermaid
flowchart TD
    A["Especificação BDD (app.feature)"] --> B["Suítes de Teste / Runners (tests/*.robot)"]
    B --> C["Camada de Steps BDD (resources/steps/*.resource)"]
    C --> D["Page Objects (resources/pages/*.resource)"]
    D --> E["Base Page & Helpers (resources/pages/base_page.resource)"]
    E --> F["Robot Framework Browser (Motor Playwright)"]
    F --> G["Aplicação Alvo (testautomationpractice.blogspot.com)"]
```

### Responsabilidades por Camada

1. **Especificação (`app.feature`)**: descreve o comportamento esperado em linguagem de negócio (`Given / When / Then`), sem detalhes técnicos de seletores ou bibliotecas.
2. **Suítes de Teste (`tests/`)**: organizam a execução por domínio funcional, definem tags (`smoke`, `forms`, `tables`, `widgets`, `alerts`, `shadow_dom`), hooks de `Setup`/`Teardown` e chamam os passos BDD.
3. **Camada de Steps (`resources/steps/`)**: traduz as sentenças Gherkin para chamadas semânticas nos Page Objects.
4. **Page Objects (`resources/pages/`)**: encapsulam os locators e as ações/validações de cada seção ou módulo da página. **Nenhuma suíte ou step deve acessar locators diretamente.**
5. **Configuração e Massa (`resources/config/`, `data/`)**: centralizam URLs, timeouts, browser padrão e arquivos de apoio (ex.: arquivos de upload).

---

## 4. Estrutura de Diretórios Proposta

```text
robot_automation/
├── app.feature                             # Cenários BDD (Cucumber)
├── docs/
│   └── archictecture.md                    # Documentação de arquitetura
├── data/
│   ├── sample_single.txt                   # Arquivo para teste de upload único
│   └── sample_multi_1.txt                  # Arquivos para teste de upload múltiplo
├── resources/
│   ├── config/
│   │   └── env.resource                    # URLs, browser, headless, timeouts
│   ├── elements/
│   │   ├── navigation_elements.resource    # Locators do cabeçalho e menus
│   │   ├── data_entry_form_elements.resource
│   │   ├── file_upload_elements.resource
│   │   ├── web_tables_elements.resource
│   │   ├── widgets_elements.resource
│   │   ├── alerts_popups_elements.resource
│   │   ├── links_labels_elements.resource
│   │   └── footer_shadow_dom_elements.resource
│   ├── pages/
│   │   ├── base_page.resource              # Gerenciamento de browser, contexto, waits e screenshots
│   │   ├── navigation_page.resource        # Cabeçalho, menu superior e links de rodapé
│   │   ├── data_entry_form_page.resource   # Formulário, radio, checkboxes, selects e date pickers
│   │   ├── file_upload_page.resource       # Upload único e múltiplo
│   │   ├── web_tables_page.resource        # BookTable estática, tabela dinâmica e tabela paginada
│   │   ├── widgets_page.resource           # Wikipedia, botão dinâmico, hover, double click, drag&drop, slider, dropdown e SVG
│   │   ├── alerts_popups_page.resource     # Simple, Confirmation, Prompt alerts, New Tab e Popup Windows
│   │   ├── links_labels_page.resource      # Mobile labels, Laptop links e Broken Links
│   │   └── footer_shadow_dom_page.resource # Formulário em 3 seções, Shadow DOM / Nested Shadow DOM e Visitors
│   └── steps/
│       ├── common_steps.resource           # Steps do Background e navegação
│       ├── form_steps.resource             # Steps do formulário e uploads
│       ├── tables_steps.resource           # Steps das tabelas web
│       ├── widgets_steps.resource          # Steps de alertas, mouse, slider, dropdown e SVG
│       └── footer_steps.resource           # Steps de links, seções do rodapé e Shadow DOM
├── tests/
│   ├── 01_navigation.robot
│   ├── 02_data_entry_form.robot
│   ├── 03_file_upload.robot
│   ├── 04_web_tables.robot
│   ├── 05_alerts_and_popups.robot
│   ├── 06_widgets_interactions.robot
│   ├── 07_links_and_broken_links.robot
│   └── 08_footer_and_shadow_dom.robot
├── results/                                # Relatórios gerados (output.xml, log.html, report.html)
├── requirements.txt
└── .gitignore
```

---

## 5. Padrão Page Object Model (POM) no Robot Framework

Cada arquivo em `resources/pages/` representa uma página ou componente coeso da aplicação e segue a estrutura padrão abaixo:

### Convenções de um Page Object (`*.resource`)

1. **`*** Settings ***`**: importa `Browser`, `base_page.resource` e o respectivo arquivo de locators em `../elements/*_elements.resource`.
2. **`resources/elements/*_elements.resource`**: armazena os locators privados do módulo (prefixados com o nome da página em `UPPER_SNAKE_CASE`, ex.: `${FORM_INPUT_NAME}`).
3. **`*** Keywords ***`**: expõe apenas ações de alto nível e asserções de estado (ex.: `Fill Personal Information`, `Select Gender`, `Verify Static Book Price`).

### Exemplo Conceitual (Data Entry Form)

```robotframework
*** Settings ***
Library     Browser
Resource    base_page.resource

*** Variables ***
${FORM_INPUT_NAME}          id=name
${FORM_INPUT_EMAIL}         id=email
${FORM_INPUT_PHONE}         id=phone
${FORM_INPUT_ADDRESS}       id=textarea
${FORM_SELECT_COUNTRY}      id=country
${FORM_BTN_DATE_SUBMIT}     css=.submit-btn

*** Keywords ***
Fill Name Field
    [Arguments]    ${name}
    Fill Text    ${FORM_INPUT_NAME}    ${name}

Select Country By Label
    [Arguments]    ${country}
    Select Options By    ${FORM_SELECT_COUNTRY}    label    ${country}
```

---

## 6. Estratégias Técnicas Específicas (Playwright / Browser Library)

| Funcionalidade no Site | Abordagem Recomendada na `Browser` Library |
| :--- | :--- |
| **Auto-waiting** | Evitar `Sleep`. Utilizar o auto-wait nativo do Playwright e `Wait For Elements State` (`visible`, `enabled`, `attached`). |
| **Shadow DOM & Nested Shadow DOM** | O motor Playwright perfura Shadow Roots abertos nativamente com seletores encadeados (`#shadow_host >> input[type="text"]` e `#shadow_host >> #nested_shadow_host >> #nested_shadow_content`). |
| **Alerts / Confirm / Prompt** | Registrar o listener antes do clique usando `Handle Future Dialogs    action=accept` (ou `dismiss`, com `prompt_input=...` para Prompt Alert). |
| **New Tab & Popup Windows** | Utilizar `Wait For New Page` ou `Switch Page    NEW` para alternar entre abas/popups e `Close Page` para retornar à janela principal. |
| **Drag and Drop** | Utilizar a keyword nativa `Drag And Drop    ${SOURCE}    ${TARGET}`. |
| **Mouse Hover & Double Click** | Utilizar `Hover    ${LOCATOR}` e `Click With Options    ${LOCATOR}    clickCount=2`. |
| **File Upload** | Utilizar `Upload File By Selector    ${INPUT_LOCATOR}    ${FILE_PATH}` (suporta lista de caminhos para upload múltiplo). |
| **Broken Links (HTTP 400–503)** | Extrair o atributo `href` com `Get Attribute` e validar o status via `RequestsLibrary` (`GET On Session` com `expected_status=anything`). |
| **Tabela Dinâmica** | Ler cabeçalhos dinamicamente para mapear o índice de cada coluna (`CPU (%)`, `Memory (MB)`, `Network (Mbps)`, `Disk (MB/s)`), pois a ordem/valores variam a cada carregamento. |

---

## 7. Ciclo de Vida dos Testes e Boas Práticas

* **Suite Setup / Teardown**: abrir o browser (`New Browser`) uma vez por suíte para ganho de performance e fechar ao final (`Close Browser`).
* **Test Setup / Teardown**: criar um contexto isolado (`New Context` + `New Page`) por cenário, garantindo independência total entre testes (cookies, storage e estado limpo).
* **Evidências em Falha**: configurar `Register Keyword To Run On Failure    Take Screenshot` para capturar automaticamente a tela em qualquer erro.
* **Isolamento de Massa**: manter arquivos de upload dentro de `data/` com caminhos relativos resolvidos via `${CURDIR}` ou `${EXECDIR}`.
* **Tags**: padronizar tags como `@smoke`, `@regression`, `@forms`, `@tables`, `@alerts`, `@shadow_dom`, `@broken_links` para permitir execuções seletivas em pipelines.

---

## 8. Setup e Execução (Referência Rápida)

```bash
# 1. Instalar dependências Python
pip install -r requirements.txt

# 2. Inicializar os binários do Playwright para o Robot Framework Browser
rfbrowser init

# 3. Executar toda a suíte salvando relatórios em results/
robot -d results tests/

# 4. Executar apenas uma tag específica
robot -d results -i smoke tests/

# 5. Executar em paralelo com Pabot
pabot --processes 4 -d results tests/
```
