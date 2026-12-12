
# Franchise360 – Customer 360 View

##  Project Overview

**Franchise360** is a Salesforce-based customer and franchise management application designed to help retail franchise managers understand customer behaviour, monitor purchases, and analyse business performance across multiple branches.

The application centralizes customer and purchase information in Salesforce, allowing staff to manage customer transactions and managers to gain valuable insights into customer preferences, purchasing patterns, and branch performance.

##  Project Objectives

- Centralize customer information across multiple franchise branches.
- Identify new and returning customers using their mobile numbers.
- Track customer purchase history and spending patterns.
- Analyse customer preferences and purchasing behaviour.
- Monitor branch-wise sales performance.
- Help managers make data-driven business decisions.

##  Key Features

### 1. Customer Management
- Centralized customer records.
- Customer identification using mobile numbers.
- Identification of new and existing customers.
- Customer purchase history tracking.

### 2. Purchase Management
- Create and manage customer purchase records.
- Associate purchases with the respective customers.
- Track purchase status and transaction details.
- Automatically update customer purchasing information.

### 3. Customer Segmentation
- Calculate total customer spending.
- Track the number of purchases.
- Monitor the last purchase date.
- Classify customers based on spending, purchase frequency, and purchase recency.
- Identify inactive customers based on 90 days of purchase inactivity.

### 4. Manager Dashboard

The Lightning Web Component dashboard provides managers with a centralized overview of business performance.

Dashboard features include:
- Key Performance Indicators (KPIs).
- Total customers and purchases.
- Total revenue.
- Branch-wise performance analysis.
- Top-selling product categories.
- Customer purchasing insights.

### 5. Salesforce Automation
- Salesforce Flows for purchase management.
- Automatic updates of customer information.
- Purchase-related business process automation.
- Customer activity tracking.

##  Technology Stack

| Technology | Purpose |
|---|---|
| Salesforce CRM | Customer and franchise management |
| Apex | Backend business logic |
| Lightning Web Components (LWC) | Dashboard user interface |
| SOQL | Salesforce data retrieval |
| Salesforce Flow | Business process automation |
| Salesforce CLI | Deployment and development |
| Visual Studio Code | Development environment |
| Git & GitHub | Version control and project hosting |

##  Salesforce Data Model

The project uses custom Salesforce objects to manage business information.

| Object | Description |
|---|---|
| Customer | Stores customer information and insights |
| Purchase | Stores customer purchase transactions |
| Purchase Item | Stores individual items included in purchases |
| Product | Maintains product information |
| Branch | Represents individual franchise locations |
| Customer Preferences | Stores customer preferences |

##  Technical Implementation

### Apex Development
- Developed Apex controllers to retrieve dashboard information.
- Used SOQL queries to fetch customer and purchase records.
- Implemented backend logic for dashboard KPIs and branch analysis.

### Lightning Web Components
- Developed a franchise manager dashboard using LWC.
- Integrated Apex controllers with Lightning Web Components.
- Displayed business KPIs and sales analytics.

### Salesforce Flow
- Automated purchase creation processes.
- Updated customer purchasing information.
- Supported customer segmentation and activity tracking.

##  Project Structure

```text
force-app/
└── main/
    └── default/
        ├── classes/
        │   ├── Franchise360DashboardController.cls
        │   └── TransactionExitDashboardController.cls
        │
        ├── lwc/
        │   └── franchise360view/
        │       ├── franchise360view.html
        │       ├── franchise360view.js
        │       └── franchise360view.js-meta.xml
        │
        ├── objects/
        └── flows/
```

##  Development Setup

### Prerequisites
- Salesforce Developer Org
- Visual Studio Code
- Salesforce CLI
- Salesforce Extension Pack
- Git

### Clone Repository

```bash
git clone https://github.com/Priyanshkin/franchise360.git
```

### Authorize Salesforce Org

```bash
sf org login web
```

### Deploy Salesforce Source

```bash
sf project deploy start --source-dir force-app
```

## 🔗 GitHub Repository

**Repository:** https://github.com/Priyanshkin/franchise360

## 📈 Future Enhancements

- Advanced customer behaviour analytics.
- Personalized product recommendations.
- Automated customer loyalty programs.
- Advanced sales forecasting.
- Enhanced branch comparison reports.

##  Project Outcome

Franchise360 provides a centralized customer management and business analytics solution for retail franchise operations.

It helps managers understand customer behaviour, identify purchasing patterns, analyse branch performance, and make informed business decisions using Salesforce CRM capabilities.
