# Data dictionary - stg.licenses

| Column | Type | Meaning |
| --- | --- | --- |
| license_id | VARCHAR(20) | Unique license number, e.g. LIC-0001 |
| business_name | VARCHAR(200) | Registered business name |
| license_type | VARCHAR(50) | Retailer, Cultivator, Product Manufacturer, Microbusiness, Transporter |
| county | VARCHAR(50) | County of the licensed premises |
| status | VARCHAR(20) | Current license status; trimmed and uppercased before reporting |
| issued_date | DATE | Date the license was issued |
| expires_date | DATE | Date the license expires |
| loaded_at | DATETIME2 | When the row was loaded by the nightly job |
