
![Travel Approval Dashboard](Screenshot/DashBoard.png)

# Salesforce Travel Approval Application

A Salesforce-based Travel Approval Application designed to simplify employee travel requests, expense tracking, and manager approval workflows.

This project demonstrates Salesforce administration, declarative automation, custom object relationships, approval processes, and reporting capabilities.

## Project Overview

The Travel Approval Application helps organizations manage employee travel requests in a structured way. Employees can submit travel requests with trip details and expenses, while managers can review and approve or reject requests through an approval process.

## Key Features

- **Travel Request Management:** Create and manage employee travel requests.
- **Custom Objects:** Custom objects for Travel Approval, Department, and Expense Item.
- **Record-Triggered Flow:** Automatically identifies whether a trip is out of state.
- **Approval Process:** Supports manager approval and rejection of travel requests.
- **Validation Rules:** Prevents invalid travel dates, such as an end date earlier than the start date.
- **Expense Tracking:** Maintains expense details associated with travel requests.
- **Custom Reports:** Generates travel request reports by department and month.
- **Dashboards:** Provides a visual summary of travel-related information.
- **Lightning App:** User-friendly interface for managing travel approvals.

## Salesforce Components Used

| Component | Purpose |
|---|---|
| Custom Objects | Store travel, department, and expense data |
| Custom Fields | Capture travel and expense details |
| Record-Triggered Flow | Automate out-of-state identification |
| Approval Process | Manage approval workflows |
| Validation Rules | Maintain data accuracy |
| Page Layouts | Organize record details |
| Lightning Record Pages | Customize the user interface |
| Reports | Analyze travel requests |
| Dashboards | Visualize travel information |

## Technologies Used

- Salesforce Platform
- Salesforce Lightning Experience
- Salesforce Flow Builder
- Salesforce Approval Processes
- Salesforce Object Manager
- Salesforce Reports and Dashboards
- Salesforce CLI
- Visual Studio Code
- Git and GitHub
- XML Metadata

## Custom Objects

1. **Travel Approval (`Travel_Approval__c`)** – Stores employee travel request details.
2. **Department (`Department__c`)** – Maintains department information.
3. **Expense Item (`Expense_Item__c`)** – Stores expenses related to travel requests.

## Project Screenshots

### Dashboard
![Travel Approval Dashboard](Screenshot/DashBoard.png)

### Travel Request Details
![Travel Request Details](Screenshot/Details%20of%20approval%20request.png)

### Add Expense
![Add Expense](Screenshot/Add%20expense.png)

### Approval History and Expense Items
![Approval History and Expense Items](Screenshot/Approval%20History%20%2Cexpense%20item.png)

### Flow Automation
![Out of State Travel Flow](Screenshot/Flow.png)

### List View
![Travel Approval List View](Screenshot/List%20View.png)

### Reports
**Travel Requests by Month**

![Travel Requests by Month](Screenshot/Report%20Travel%20request%20by%20month.png)

**Travel Requests by Department**

![Travel Requests by Department](Screenshot/Travel%20Request%20by%20Department.png)

### Schema Builder
![Schema Builder](Screenshot/Scehma%20builder.png)

### Validation Rule
![Date Validation Rule](Screenshot/Validation%20Date.png)

## Project Setup and Deployment

### Prerequisites
- Salesforce Developer Edition Org
- Salesforce CLI
- Visual Studio Code
- Git

### Steps

**1. Clone the repository**

```bash
git clone https://github.com/tanishkakarpe/Travel-Approval-App.git
```

**2. Navigate to the project folder**

```bash
cd Travel-Approval-App
```

**3. Authenticate your Salesforce org**

```bash
sf org login web --instance-url https://login.salesforce.com --alias TravelApp
```

**4. Retrieve metadata from Salesforce**

```bash
sf project retrieve start --manifest manifest/travel-approval-package.xml --target-org TravelApp
```

**5. Deploy metadata to your Salesforce org**

```bash
sf project deploy start --manifest manifest/travel-approval-package.xml --target-org TravelApp
```

## What I Learned

Through this project, I gained practical experience in:

- Salesforce custom object and field creation.
- Establishing relationships between custom objects.
- Building record-triggered flows.
- Configuring approval processes.
- Creating validation rules.
- Designing page layouts and Lightning record pages.
- Developing reports and dashboards.
- Using Salesforce CLI for metadata retrieval and deployment.
- Managing project versions using Git and GitHub.

## Future Enhancements

- Implement Apex triggers for additional business logic.
- Add automated email notifications for approval and rejection.
- Integrate with an external expense management system.
- Enhance reporting with additional analytics.

## Author

**Tanishka Karpe**

GitHub: [tanishkakarpe](https://github.com/tanishkakarpe)

---

⭐ If you find this project useful, feel free to explore the repository and share your feedback.
