# Azure production path (AZ-204)

- Host the front end on Azure Static Web Apps or Azure App Service.
- Expose `/api/products` and `/api/orders` through Azure Functions.
- Store catalogue and order data in Azure Database for MySQL Flexible Server.
- Read the MySQL connection string from Azure Key Vault using a system-assigned managed identity. Do not place database credentials in JavaScript.
- Use API Management for validation, throttling and versioning when external clients are introduced.
- Send traces, dependencies and exceptions to Application Insights.
- Use deployment slots for App Service and GitHub Actions with workload identity federation for CI/CD.
- Add Azure Cache for Redis only when measured catalogue traffic justifies it.
