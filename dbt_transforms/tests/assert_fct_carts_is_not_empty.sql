select count(*) as total_rows
from {{ ref('fct_carts') }}
having count(*) = 0