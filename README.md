# Pipeline de Ingestão de Dados (ELT) - DummyJSON para o BigQuery

Este projeto realiza a extração de dados de uma API REST ([DummyJSON](https://dummyjson.com/)) e faz a carga bruta no Google BigQuery utilizando Python.

## 🛠️ Tecnologias Utilizadas
- **Linguagens:** Python 3.12+ (Ingestão) & SQL (Transformação dbt)
- **Data Warehouse:** Google BigQuery
- **Transformação:** dbt
- **CLI / Autenticação:** Google Cloud SDK (`gcloud`)
- **Bibliotecas Principais:** `pandas`, `requests`, `google-cloud-bigquery`, `db-dtypes`
- **Versionamento:** Git & GitHub

## 📂 Estrutura do Repositório
elt_dummyjson/
├── elt_pipeline/          # Pipeline de Ingestão em Python
│   ├── extract_api.py     # Script de extração da API
│   └── requirements.txt   # Dependências do projeto Python & dbt
├── README.md              # Documentação do projeto
└── dbt_transforms/        # Projeto dbt Core (Transformações SQL)
    ├── dbt_project.yml
    ├── models/
    │   ├── staging/       # Limpeza e tipagem dos dados brutos
    │   └── marts/         # Tabelas Fato e Dimensões (Kimball)
    └── tests/             # Testes de qualidade de dados

## 🚀 Estrutura da Ingestão
O script `extract_api.py` realiza os seguintes passos:
1. Extração paginada dos endpoints: `/products`, `/carts` e `/users`.
2. Normalização de dados aninhados (`carts_items`) via Pandas.
3. Carga idempotente (`WRITE_TRUNCATE`) nas tabelas do dataset `dados_brutos` no BigQuery:
   * `raw_products`
   * `raw_carts`
   * `raw_carts_items`
   * `raw_users`

## ⚙️ Como Executar o Projeto (Python)

### 1. Pré-requisitos
* Ter o **Google Cloud CLI (`gcloud`)** instalado na máquina. [(Instruções de instalação da GCP)](https://cloud.google.com/sdk/docs/install)
* Ter acesso a um projeto ativo no Google Cloud Platform com a API do BigQuery habilitada.

### 2. Configuração do Ambiente Python
No terminal, clone o repositório, crie e ative o ambiente virtual:

```bash
# Criar e ativar o venv (Git Bash no Windows)
python -m venv venv
source venv/Scripts/activate

# Instalar dependências
pip install -r requirements.txt