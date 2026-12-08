import requests  # Library for importing API data
import pandas as pd
import logging  # Standard Python library used to create logs
from google.cloud import bigquery  # Used to upload data to BigQuery


# Configures the logger.
logging.basicConfig(
    level=logging.INFO,  # Displays INFO or more severe logs (WARNING, ERROR, CRITICAL); everything except DEBUG
    format="%(asctime)s - %(levelname)s - %(message)s",  # Defines the message format: date/time, level, and message
    handlers=[
        logging.FileHandler("ingestion.log", encoding="utf-8"),  # Saves logs to the ingestion.log file
        logging.StreamHandler(),  # Also displays logs in the terminal
    ],
)


# 1. FUNCTIONS
# A. Creating the generic API data import function
def fetch_api_data(endpoint, limit=20):
    """Import data from an API and return a pandas DataFrame.

    Args:
        endpoint (str): API endpoint to access. Example: ``products``, ``carts``,
            or ``users``.
        limit (int): Maximum number of records returned per page. Example:
            ``limit=20`` retrieves 20 records per page.
        skip (int): Number of records to skip for pagination. Example: ``skip=0``
            starts at record 0.

    Returns:
        list: A list of dictionaries containing the data imported from the API.
    """
    logging.info("Starting extraction for endpoint: %s", endpoint)
    base_url = f"https://dummyjson.com/{endpoint}"
    skip = 0
    records = []

    # Retrieve data in batches of `limit` until there is no more data to return.
    while True:
        try:
            response = requests.get(
                base_url, params={"limit": limit, "skip": skip}, timeout=10
            )  # Fetching data
        except requests.exceptions.RequestException as error:
            logging.error("Unable to connect to API [%s]: %s", endpoint, error)
            raise ConnectionError(f"Unable to connect to API: {error}") from error

        if response.status_code != 200:
            logging.error("Request failed. Status code: %s", response.status_code)
            raise ConnectionError(
                f"Request failed. Status code: {response.status_code}"
            )

        try:
            # response.json() is a dictionary, so we use the endpoint key to get the data.
            # response.json()[endpoint] returns a list of dictionaries that we use to create the DataFrame.
            # Example response.json(): {"products": [{dict1}, {dict2}, ..., {dict100}], "total": 100, "skip": 0, "limit": 30}
            items = response.json()[endpoint]
        except KeyError as error:
            raise ValueError(
                f"Key '{endpoint}' was not found in the API response."
            ) from error

        records.extend(items)  # Concatenates the retrieved data to the `records` list
        skip += limit  # Updates `skip` for the next page

        # If item_count < limit, no records remain for the next loop, so we can exit.
        if len(items) < limit:
            break

    logging.info(
        "Extraction completed for %s. Total records: %s", endpoint, len(records)
    )
    return records


# B. FULL PIPELINE EXECUTION
def load_to_bigquery(dataframe, table_name):
    """Load a DataFrame into a BigQuery table, replacing existing data."""
    logging.info("Starting load for table %s in BigQuery...", table_name)

    # The client automatically uses the authentication created by `gcloud auth`.
    project_id = "project-0a44a85e-57b4-45af-830"  # GCP (Google Cloud Platform) project ID
    dataset_id = "dados_brutos"  # Dataset (schema)

    client = bigquery.Client(project=project_id)  # Client used to interact with BigQuery
    table_id = f"{project_id}.{dataset_id}.{table_name}"

    job_config = bigquery.LoadJobConfig(
        write_disposition=bigquery.WriteDisposition.WRITE_TRUNCATE  # Overwrites the table if it already exists
    )

    job = client.load_table_from_dataframe(dataframe, table_id, job_config=job_config)
    job.result()  # Waits for the load to finish

    logging.info("Table %s loaded successfully!", table_name)


# 2. FULL PIPELINE EXECUTION
if __name__ == "__main__":
    logging.info("--- STARTING INGESTION PIPELINE ---")

    # A. Importing data from the API
    products = fetch_api_data("products")
    carts = fetch_api_data("carts")
    users = fetch_api_data("users")

    # B. Creating the cart_items DataFrame from the `products` column in the `carts` DataFrame
    cart_items = pd.json_normalize(
        carts,
        record_path=["products"],  # Column that will be exploded into multiple rows
        meta=["id", "userId"],  # Parent-table columns that will be kept in the child table
        meta_prefix="cart_",  # Prefix added before parent-table column names (for example, cart_id and cart_userId)
    )

    # C. Creating the product DataFrames
    products_dataframe = pd.DataFrame(products)
    carts_dataframe = pd.DataFrame(carts).drop(
        columns=["products"]
    )  # The `products` column was exploded into the `cart_items` table, so it is not needed in the `carts` DataFrame
    users_dataframe = pd.DataFrame(users)
    cart_items_dataframe = pd.DataFrame(cart_items)

    # D. Loading the DataFrames into BigQuery
    load_to_bigquery(products_dataframe, "raw_products")
    load_to_bigquery(carts_dataframe, "raw_carts")
    load_to_bigquery(cart_items_dataframe, "raw_carts_items")
    load_to_bigquery(users_dataframe, "raw_users")

    logging.info("--- PIPELINE COMPLETED SUCCESSFULLY ---")
