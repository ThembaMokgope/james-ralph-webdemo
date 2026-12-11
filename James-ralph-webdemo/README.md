# James Ralph Casio ecommerce concept

Responsive HTML, CSS and JavaScript storefront with a MySQL schema and an AZ-204-aligned Azure production design.

## Run locally
`python3 -m http.server 8080` then open `http://localhost:8080`.

## Important scope
This is a portfolio prototype, not a live Shopify theme or production checkout. Product model names are based on the current James Ralph catalogue. Prices, stock and images are demonstration data and must be replaced with approved commercial data. Product visuals are illustrative. The JR wordmark is a code-built presentation mark; obtain and use an authorised brand asset before public commercial deployment.

## MySQL
Import `database/schema.sql` into MySQL 8.0. The browser currently reads `js/products.js`; in production, replace that import with an Azure Functions API backed by Azure Database for MySQL. Never expose MySQL credentials in client-side JavaScript.
