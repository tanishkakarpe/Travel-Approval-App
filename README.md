# Travel Approval Management System

A Salesforce-based Travel Approval Management System designed to manage employee travel requests, approval workflows, and travel expenses. The application also integrates an external currency exchange API to automatically convert expenses into Indian Rupees (INR).

## Project Overview

The application helps organizations manage the complete travel approval process, from submitting travel requests to tracking approval status and recording expenses.

It combines Salesforce Administration, Apex Development, and REST API Integration.

## Key Features

### 1. Travel Request Management
- Create and manage employee travel requests.
- Maintain travel purpose, department, destination, and trip dates.
- Track travel request status.

### 2. Automated Travel Approval
- Salesforce Approval Process for travel requests.
- Track approval history.
- Manage approval status.

### 3. Expense Management
- Create expense records linked to travel approvals.
- Record expense type, original amount, and currency.
- Maintain exchange rate and conversion date.
- Automatically calculate the equivalent expense amount in INR.

### 4. Currency Exchange API Integration
- Integrated the Frankfurter API using Apex HTTP Callouts.
- Retrieve live exchange rates for supported currencies.
- Convert USD, EUR, and GBP expenses into INR.
- Store the exchange rate, converted amount, and conversion date.
- Used Queueable Apex to perform asynchronous callouts for non-INR expenses.

### 5. Automation and Validation
- Record-triggered Flow to identify out-of-state travel.
- Validation rule to ensure the trip end date is after the start date.
- Apex trigger to handle expense currency conversion.

### 6. Reports and Dashboards
- Travel Requests by Department.
- Travel Requests by Month.
- Dashboard to monitor travel request information.

## Technologies Used

| Category | Technologies |
|---|---|
| CRM Platform | Salesforce |
| Administration | Custom Objects, Fields, Page Layouts, Flow Builder |
| Development | Apex Classes, Apex Triggers |
| Asynchronous Processing | Queueable Apex |
| Query Language | SOQL |
| Integration | REST API, HTTP Callouts, JSON |
| External API | Frankfurter API |
| Version Control | Git and GitHub |
| Development Tools | Salesforce CLI, VS Code |

## Apex Components

| Component | Purpose |
|---|---|
| CurrencyExchangeService | Retrieves exchange rates and performs currency conversion |
| ExpenseCurrencyConversionJob | Performs asynchronous currency conversion and updates expense records |
| ExpenseItemTrigger | Handles expense conversion when expense records are created or updated |

## Currency Conversion Workflow

1. User creates an Expense Item.
2. User enters the original expense amount.
3. User selects the expense currency.
4. The Apex trigger identifies the currency and processes the conversion.
5. For non-INR currencies, Queueable Apex performs an HTTP callout to the Frankfurter API.
6. The exchange rate is retrieved and the amount is converted into INR.
7. The converted amount, exchange rate, and conversion date are saved in Salesforce.

**API Endpoint Example:**

`https://api.frankfurter.dev/v2/rate/usd/inr`

## Project Screenshots

### Travel Approval Dashboard
![Dashboard](Screenshot/DashBoard.png)

### Travel Request Details
![Travel Request Details](Screenshot/Details%20of%20approval%20request.png)

### Add Expense
![Add Expense](Screenshot/Add%20expense.png)

### Approval History and Expense Items
![Approval History](Screenshot/Approval%20History%20%2Cexpense%20item.png)

### Flow Automation
![Flow](Screenshot/Flow.png)

### List View
![List View](Screenshot/List%20View.png)

### Reports
![Travel Requests by Department](Screenshot/Travel%20Request%20by%20Department.png)

![Travel Requests by Month](Screenshot/Report%20Travel%20request%20by%20month.png)

### Schema Builder
![Schema Builder](Screenshot/Scehma%20builder.png)

### Validation Rule
![Validation Rule](Screenshot/Validation%20Date.png)

## Salesforce Deployment

This project uses Salesforce DX structure.

To retrieve metadata:

```bash
sf project retrieve start --manifest manifest/travel-approval-package.xml --target-org TravelApp
```

To deploy metadata to a connected Salesforce org:

```bash
sf project deploy start --manifest manifest/travel-approval-package.xml --target-org TravelApp
```

## Learning Outcomes

- Hands-on experience with Salesforce Administration.
- Developed Apex classes and triggers.
- Implemented asynchronous processing using Queueable Apex.
- Integrated an external REST API with Salesforce.
- Worked with Salesforce Flows and Approval Processes.
- Managed project source code using Git and GitHub.

## Future Enhancements

- Add automated email notifications for travel approvals.
- Improve expense reporting and analytics.
- Add automated test coverage for Apex classes and triggers.

---

**Project:** Travel Approval Management System  
**Platform:** Salesforce  
**Developer:** Tanishka Karpe  
**GitHub:** https://github.com/tanishkakarpe/Travel-Approval-App
# Travel Approval Management System

A Salesforce-based Travel Approval Management System designed to manage employee travel requests, approval workflows, and travel expenses. The application also integrates an external currency exchange API to automatically convert expenses into Indian Rupees (INR).

## Project Overview

The application helps organizations manage the complete travel approval process, from submitting travel requests to tracking approval status and recording expenses.

It combines Salesforce Administration, Apex Development, and REST API Integration.

## Key Features

### 1. Travel Request Management
- Create and manage employee travel requests.
- Maintain travel purpose, department, destination, and trip dates.
- Track travel request status.

### 2. Automated Travel Approval
- Salesforce Approval Process for travel requests.
- Track approval history.
- Manage approval status.

### 3. Expense Management
- Create expense records linked to travel approvals.
- Record expense type, original amount, and currency.
- Maintain exchange rate and conversion date.
- Automatically calculate the equivalent expense amount in INR.

### 4. Currency Exchange API Integration
- Integrated the Frankfurter API using Apex HTTP Callouts.
- Retrieve live exchange rates for supported currencies.
- Convert USD, EUR, and GBP expenses into INR.
- Store the exchange rate, converted amount, and conversion date.
- Used Queueable Apex to perform asynchronous callouts for non-INR expenses.

### 5. Automation and Validation
- Record-triggered Flow to identify out-of-state travel.
- Validation rule to ensure the trip end date is after the start date.
- Apex trigger to handle expense currency conversion.

### 6. Reports and Dashboards
- Travel Requests by Department.
- Travel Requests by Month.
- Dashboard to monitor travel request information.

## Technologies Used

| Category | Technologies |
|---|---|
| CRM Platform | Salesforce |
| Administration | Custom Objects, Fields, Page Layouts, Flow Builder |
| Development | Apex Classes, Apex Triggers |
| Asynchronous Processing | Queueable Apex |
| Query Language | SOQL |
| Integration | REST API, HTTP Callouts, JSON |
| External API | Frankfurter API |
| Version Control | Git and GitHub |
| Development Tools | Salesforce CLI, VS Code |

## Apex Components

| Component | Purpose |
|---|---|
| CurrencyExchangeService | Retrieves exchange rates and performs currency conversion |
| ExpenseCurrencyConversionJob | Performs asynchronous currency conversion and updates expense records |
| ExpenseItemTrigger | Handles expense conversion when expense records are created or updated |

## Currency Conversion Workflow

1. User creates an Expense Item.
2. User enters the original expense amount.
3. User selects the expense currency.
4. The Apex trigger identifies the currency and processes the conversion.
5. For non-INR currencies, Queueable Apex performs an HTTP callout to the Frankfurter API.
6. The exchange rate is retrieved and the amount is converted into INR.
7. The converted amount, exchange rate, and conversion date are saved in Salesforce.

**API Endpoint Example:**

`https://api.frankfurter.dev/v2/rate/usd/inr`

## Project Screenshots

### Travel Approval Dashboard
![Dashboard](Screenshot/DashBoard.png)

### Travel Request Details
![Travel Request Details](Screenshot/Details%20of%20approval%20request.png)

### Add Expense
![Add Expense](Screenshot/Add%20Expense.png)

### Approval History and Expense Items
![Approval History](Screenshot/Approval%20History%20%2Cexpense%20item.png)

### Flow Automation
![Flow](Screenshot/Flow.png)

### List View
![List View](Screenshot/List%20View.png)

### Reports
![Travel Requests by Department](Screenshot/Travel%20Request%20by%20Department.png)

![Travel Requests by Month](Screenshot/Report%20Travel%20request%20by%20month.png)

### Schema Builder
![Schema Builder](Screenshot/Scehma%20builder.png)

### Validation Rule
![Validation Rule](Screenshot/Validation%20Date.png)

## Salesforce Deployment

This project uses Salesforce DX structure.

To retrieve metadata:

```bash
sf project retrieve start --manifest manifest/travel-approval-package.xml --target-org TravelApp
```

To deploy metadata to a connected Salesforce org:

```bash
sf project deploy start --manifest manifest/travel-approval-package.xml --target-org TravelApp
```

## Learning Outcomes

- Hands-on experience with Salesforce Administration.
- Developed Apex classes and triggers.
- Implemented asynchronous processing using Queueable Apex.
- Integrated an external REST API with Salesforce.
- Worked with Salesforce Flows and Approval Processes.
- Managed project source code using Git and GitHub.

## Future Enhancements

- Add automated email notifications for travel approvals.
- Improve expense reporting and analytics.
- Add automated test coverage for Apex classes and triggers.

---

**Project:** Travel Approval Management System  
**Platform:** Salesforce  
**Developer:** Tanishka Karpe  
**GitHub:** https://github.com/tanishkakarpe/Travel-Approval-App
