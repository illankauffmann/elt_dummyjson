# ELT Data Ingestion Pipeline: DummyJSON to BigQuery

This project extracts data from the [DummyJSON](https://dummyjson.com/) REST API and loads raw data into Google BigQuery using Python. dbt is used to transform the raw data into staging and mart models.

## Technologies

- **Languages:** Python 3.12+ for ingestion and SQL for dbt transformations
- **Data warehouse:** Google BigQuery
- **Transformation:** dbt Core
- **Authentication:** Google Cloud CLI (`gcloud`)
- **Main Python libraries:** `pandas`, `requests`, `google-cloud-bigquery`, and `db-dtypes`
- **Version control:** Git and GitHub

## Repository structure

```text
elt_dummyjson/
├── elt_pipeline/
│   ├── extract_api.py       # DummyJSON extraction and BigQuery load script
│   └── requirements.txt     # Python dependencies
├── dbt_transforms/          # dbt Core transformation project
│   ├── dbt_project.yml
│   ├── macros/
│   ├── models/
│   │   ├── staging/         # Raw-data cleaning and type casting
│   │   └── marts/           # Fact and dimension tables
│   └── tests/               # Data-quality tests
├── .gitignore
└── README.md
```

## Ingestion pipeline

The `extract_api.py` script performs the following steps:

1. Retrieves paginated data from the `/products`, `/carts`, and `/users` endpoints.
2. Normalizes nested cart product data into the `cart_items` DataFrame using pandas.
3. Loads the data into the `dados_brutos` BigQuery dataset. The `WRITE_TRUNCATE` load mode replaces existing table contents.

The pipeline creates or replaces these tables:

- `raw_products`
- `raw_carts`
- `raw_carts_items`
- `raw_users`

## Run the ingestion pipeline

### Prerequisites

- Python 3.12 or later
- [Google Cloud CLI](https://cloud.google.com/sdk/docs/install)
- Access to a Google Cloud project with the BigQuery API enabled
- Permission to write to the `dados_brutos` dataset

### Setup

Clone the repository, create a virtual environment, and install the Python dependencies:

```bash
python -m venv venv
```

Activate the virtual environment:

```bash
# Git Bash on Windows
source venv/Scripts/activate

# PowerShell on Windows
.\venv\Scripts\Activate.ps1
```

Install the dependencies:

```bash
pip install -r elt_pipeline/requirements.txt
```

Authenticate with Google Cloud:

```bash
gcloud auth application-default login
```

Before running the script, update `project_id` and `dataset_id` in `elt_pipeline/extract_api.py` for your Google Cloud environment if needed.

Run the pipeline from the repository root:

```bash
python elt_pipeline/extract_api.py
```

## dbt transformations

The dbt project is located in `dbt_transforms`. Configure the `dummyjson` profile in your `~/.dbt/profiles.yml`, then run:

```bash
cd dbt_transforms
dbt build
```
