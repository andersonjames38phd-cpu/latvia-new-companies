// Latvia New Companies - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// New tech companies
const run = await client.actor('Turboextract/latvia-new-companies').call({
    "registeredWithinDays": 14,
    "keywords": [
        "tech"
    ]
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.name, item.registeredDate, item.city);
}
