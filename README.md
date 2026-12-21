# Automation Testing Practice — Robot Framework + Playwright

Suíte de testes automatizados E2E para o site [Automation Testing Practice](https://testautomationpractice.blogspot.com/), desenvolvida com **Robot Framework** e **Browser Library (Playwright)** utilizando o padrão **Page Object Model (POM)** e escrita **BDD (Cucumber/Gherkin)**.

---

## Stack Tecnológica

- **Python 3.10+**
- **Robot Framework** (`robotframework`)
- **Robot Framework Browser / Playwright** (`robotframework-browser`)
- **RequestsLibrary** (`robotframework-requests`) — validação HTTP para *Broken Links*
- **Pabot** (`robotframework-pabot`) — execução paralela

---

## Estrutura do Projeto

```text
robot_automation/
├── data/                           # Arquivos estáticos e massa de teste (uploads)
├── docs/
│   ├── app.feature                 # Especificação BDD em inglês (Cucumber)
│   └── archictecture.md            # Documentação da arquitetura em camadas
├── resources/
│   ├── config/
│   │   └── env.resource            # URL base, browser, modo headless e timeouts
│   ├── elements/                   # Locators isolados por domínio (*_elements.resource)
│   ├── pages/                      # Page Objects com ações e validações (*_page.resource)
│   └── steps/                      # Step Definitions BDD (*_steps.resource)
├── tests/                          # Suítes de teste (.robot)
├── results/                        # Relatórios gerados (output.xml, log.html, report.html, test_report.md)
└── requirements.txt
```

Para mais detalhes sobre as camadas e convenções, consulte [docs/archictecture.md](docs/archictecture.md).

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

## Executando os Testes

### Modo padrão (headless)
```bash
robot -d results tests/
```

### Modo visual (abrindo o navegador)
```bash
robot -d results -v HEADLESS:False tests/
```

### Executar uma suíte específica
```bash
robot -d results -v HEADLESS:False tests/02_data_entry_form.robot
```

### Executar por tags
```bash
# Apenas testes de smoke
robot -d results -i smoke tests/

# Apenas testes de tabelas ou Shadow DOM
robot -d results -i tables tests/
robot -d results -i shadow_dom tests/
```

### Execução paralela com Pabot
```bash
pabot --processes 4 -d results tests/
```

---

## Relatórios

Após a execução, os relatórios são gerados na pasta `results/`:
- `results/report.html` — resumo visual da execução
- `results/log.html` — log detalhado passo a passo (com screenshots automáticos em caso de falha)
- `results/output.xml` — saída estruturada para integrações CI/CD
- `results/test_report.md` — relatório consolidado em Markdown (quando executado pelo agente `robot-test-runner`)
