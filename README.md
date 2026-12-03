[github_repository_readme.md](https://github.com/user-attachments/files/35834321/github_repository_readme.md)
# Salesforce XML Account Importer

A lightweight **Visualforce + Apex** utility for parsing XML files and bulk-inserting standard Salesforce `Account` records. Built using Salesforce's native `DOM.Document` and `DOM.XmlNode` classes, complete with sample datasets for quick testing.

---

## Features

* **Attribute-Based XML Parsing:** Uses `DOM.XmlNode.getAttributeValue()` to map XML attributes directly onto standard Salesforce `Account` fields.
* **Bulk-Safe DML:** Collects all parsed records into a `List<Account>` and performs a single `insert` operation to respect Salesforce governor limits.
* **Type Casting:** Converts numeric XML string attributes into `Decimal` (`AnnualRevenue`) and `Integer` (`NumberOfEmployees`).
* **Ready-to-Use Sample Data:** Includes a 40-record XML sample dataset modeled after heavy construction and infrastructure businesses across India (**TerraBuild Equipment**).

---

## Repository Structure

```text
salesforce-xml-account-importer/
├── force-app/main/default/
│   ├── classes/
│   │   └── xmldff.cls                          # Apex controller for XML parsing & bulk insert
│   └── pages/
│       └── AccountXmlUpload.page               # Visualforce file upload UI
├── sample-data/
│   ├── salesforce_accounts_attributes_40.txt   # 40 Account records (XML attribute format)
│   └── salesforce_accounts_40.txt              # 40 Account records (XML child-element format)
└── README.md
```

---

## Supported Standard Account Fields

The parser maps the following standard `Account` API fields from each `<Account>` node:

| XML Attribute | Salesforce Field API Name | Data Type |
| :--- | :--- | :--- |
| `Name` | `Name` | Text |
| `AccountNumber` | `AccountNumber` | Text |
| `Type` | `Type` | Picklist |
| `Industry` | `Industry` | Picklist |
| `Rating` | `Rating` | Picklist |
| `Phone` | `Phone` | Phone |
| `Website` | `Website` | URL |
| `AnnualRevenue` | `AnnualRevenue` | Currency (`Decimal`) |
| `NumberOfEmployees` | `NumberOfEmployees` | Integer (`Integer`) |
| `BillingStreet` | `BillingStreet` | Textarea |
| `BillingCity` | `BillingCity` | Text |
| `BillingState` | `BillingState` | Text |
| `BillingPostalCode` | `BillingPostalCode` | Text |
| `BillingCountry` | `BillingCountry` | Text |

### Sample XML Format

```xml
<?xml version="1.0" encoding="UTF-8"?>
<Accounts>
  <Account 
    Name="Apex Infrastructure Ltd." 
    AccountNumber="ACC-1001" 
    Type="Customer - Direct" 
    Industry="Construction" 
    Rating="Hot" 
    Phone="+91-22-40128801" 
    Website="https://www.apexinfra.in" 
    AnnualRevenue="450000000" 
    NumberOfEmployees="320" 
    BillingStreet="Plot 14, MIDC Andheri East" 
    BillingCity="Mumbai" 
    BillingState="Maharashtra" 
    BillingPostalCode="400093" 
    BillingCountry="India" />
</Accounts>
```

---

## How to Deploy & Test

### 1. Deploy to Your Salesforce Org
* **Via Salesforce CLI / VS Code:**
  ```bash
  sf project deploy start --source-dir force-app
  ```
* **Via Developer Console:**
  1. Create a new Apex Class named `xmldff` and paste the contents of `xmldff.cls`.
  2. Create a new Visualforce Page named `AccountXmlUpload` and paste the contents of `AccountXmlUpload.page`.

### 2. Run the Importer
1. Open the Visualforce page by navigating to:
   ```text
   https://<your-domain>.my.salesforce.com/apex/AccountXmlUpload
   ```
2. Click **Choose File** and select `sample-data/salesforce_accounts_attributes_40.txt`.
3. Click **Upload & Insert**.
4. Open the **Accounts** tab in Salesforce to verify that all 40 records were created.

---

## License

This project is open-source and available under the [MIT License](https://opensource.org/licenses/MIT).
