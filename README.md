Franchise360 -- Customer 360 View
A Salesforce-based customer and franchise management application designed to help retail franchise managers understand customer behaviour, monitor purchases, and analyse business performance across multiple branches.
Project Overview
Franchise360 centralizes customer and purchase information in Salesforce. Staff can register customers and record purchases, while managers can use a dashboard to review customer activity and branch-level performance.
The project is designed for a growing retail business operating across multiple franchise locations. It aims to make customer information easier to access and help managers make informed decisions using purchase history, customer preferences, and sales insights.
Key Features
Centralized customer records: Maintain customer information in Salesforce and identify returning customers.
Purchase management: Record customer purchases and associate purchase records with the relevant customer.
Customer insights: Track information such as total spending, purchase frequency, and last purchase date.
Customer segmentation: Support customer classification using spending, purchase frequency, and recency of purchases.
Branch-wise analysis: Review business performance across franchise branches.
Manager dashboard: Display key business indicators, including customer and purchase metrics.
Top-selling product categories: Present product-category sales insights to help managers understand customer demand.
Salesforce automation: Use Flow to support purchase-related processes and keep relevant customer information updated.
Technology Stack
Salesforce Platform
Apex
Lightning Web Components (LWC)
SOQL
Salesforce Flow
Salesforce Object Manager
Salesforce CLI
Visual Studio Code
Git and GitHub
Salesforce Data Model
The application uses custom Salesforce objects and relationships to organize business data.
Object / Record Type                Purpose
Customer                            Stores customer information and customer-level insights.
Purchase                            Stores purchase transactions and links them to customers.
Purchase Item                       Represents products included in a purchase.
Product                             Stores product information used in purchase records.
Branch                              Represents a franchise location.
Customer Preferences                Stores customer preference information associated with a customer.
Object API names and field names may vary according to the Salesforce org configuration.
Automation and Business Logic
Salesforce Flow is used to support operational processes, including purchase creation and updating customer-level information. Customer insights include:
Total spending
Number of purchases
Last purchase date
Customer segment
Inactive-customer identification based on purchase recency
The project uses Apex and SOQL to retrieve and aggregate Salesforce data for dashboard presentation.
Manager Dashboard
The Lightning Web Component dashboard provides managers with a consolidated view of business performance. It includes:
Key performance indicators (KPIs)
Branch-wise performance analysis
Top-selling product categories
Customer and purchase insights
The dashboard uses an Apex controller to retrieve data from Salesforce and display it through Lightning Web Components.
Project Structure
This repository contains a Salesforce DX project. The source code is organized in the Salesforce project structure, with Apex classes and Lightning Web Components maintained under the force-app source directory.
Typical source locations include:
force-app/
└── main/
    └── default/
        ├── classes/
        │   └── Franchise360DashboardController.cls
        └── lwc/
            └── franchise360view/
Additional Salesforce metadata, such as custom objects, fields, flows, and other components, may also be present in the project.
Development Setup
Install Visual Studio Code.
Install the Salesforce Extension Pack.
Install the Salesforce CLI.
Clone this repository:
git clone https://github.com/Priyanshkin/franchise360.git
Open the project folder in Visual Studio Code.
Authorize the Salesforce org:
sf org login web
Retrieve, edit, and deploy Salesforce source using Salesforce CLI commands.
For example, to deploy the local Salesforce source to the currently selected org:
sf project deploy start --source-dir force-app
Deploy only after checking that the target org is the correct org. Salesforce metadata dependencies and org-specific configuration may need to be set up before deployment.
Repository
GitHub: https://github.com/Priyanshkin/franchise360
Project Goal
To provide franchise managers with a centralized customer view and useful sales insights, helping them understand customer behaviour, identify purchasing patterns, compare branch performance, and make better business decisions.
