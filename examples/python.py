"""Latvia New Companies - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# New SIAs in Rīga in 30 days
run = client.actor("Turboextract/latvia-new-companies").call(run_input={
    "registeredWithinDays": 30,
    "companyForms": [
        "SIA"
    ],
    "cities": [
        "Rīga"
    ]
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("name"), item.get("registeredDate"), item.get("city"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
