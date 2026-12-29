# ToolCribV4 – Tool Crib Management System

## Overview

ToolCribV4 is a web-based application designed to streamline and centralize tool crib operations within a manufacturing environment.

The application facilitates the management, distribution, and tracking of consumable materials and returnable assets, providing employees with a platform to request the items necessary to perform their daily activities.

By digitizing the request, approval, dispensing, and return processes, ToolCribV4 aims to improve inventory control, operational efficiency, accountability, and material cost management.

## Objectives

- Centralize tool crib operations.
- Simplify the item request and approval process.
- Improve inventory visibility and control.
- Maintain complete transaction traceability.
- Establish authorization controls based on organizational hierarchy and transaction costs.
- Track the assignment and return of loaned assets.
- Minimize unauthorized material consumption.
- Provide information for operational reporting and management decision-making.

## Item Classification

The application manages two primary categories of items:

### Consumable Items

Materials that are issued to employees and are not expected to be returned.

Examples:

- Office supplies
- Spare parts
- Batteries
- Production consumables
- Cleaning supplies
- Maintenance materials
- Disposable personal protective equipment (PPE)

### Returnable Assets

Items that are temporarily assigned to employees and must be returned according to applicable company policies.

Examples:

- Hand tools
- Power tools
- Measuring instruments
- Testing equipment
- Reusable personal protective equipment (PPE)
- Specialized manufacturing equipment

## Core Functionality

The following sections describe the intended application functionality. Individual features may still be under development.

### Material Requests

Employees can:

- Browse the available item catalog.
- Search for materials, tools, and equipment.
- Create requests containing one or multiple items.
- Specify requested quantities.
- Provide a justification or intended use.
- Monitor request status.
- Review their transaction history.

### Request Approval Management

All material requests must undergo an authorization process before being fulfilled.

The approval process considers:

- The requesting employee's organizational hierarchy.
- The employee's direct supervisor or manager.
- The total monetary value of the request.
- The authorized spending limits of each approver.
- Item-specific authorization requirements, where applicable.

When the total cost exceeds an approver's authorization limit, the request is escalated to an appropriate higher-level approver. Fulfillment is permitted only after all required approvals have been obtained.

### Tool Crib Operations

Authorized tool crib personnel can:

- Review approved material requests.
- Validate inventory availability.
- Prepare requested items.
- Process and fulfill requests.
- Register item deliveries.
- Process the return of loaned assets.
- Review pending and completed transactions.

### Inventory Management

- Item catalog management.
- Inventory quantity tracking.
- Minimum and maximum inventory levels.
- Inventory movements.
- Stock replenishment monitoring.
- Item cost management and cost history.
- Serialized asset tracking.
- Storage locations.
- Inventory adjustments.

### Returnable Asset Management

- Asset assignment to employees.
- Loan date registration.
- Expected return dates.
- Asset return processing.
- Asset condition tracking.
- Outstanding and overdue loan monitoring.
- Individual asset transaction history.

### Transaction Traceability

The system maintains a detailed history of each transaction, including:

- Requesting employee.
- Requested items and quantities.
- Request date and time.
- Applicable approvals.
- Approving personnel.
- Approval dates and times.
- Personnel responsible for processing the request.
- Personnel responsible for delivering the items.
- Employee receiving the items.
- Delivery date and time.
- Transaction costs.
- Return information, when applicable.

### Reporting and Analytics

The application aims to provide operational and management reports, including:

- Inventory availability.
- Material consumption by department.
- Material consumption by employee.
- Material consumption costs.
- Pending material requests.
- Approval processing times.
- Request fulfillment times.
- Outstanding asset loans.
- Overdue asset returns.
- Transaction history.
- Inventory movement history.

## User Roles

| Role | Responsibilities |
|---|---|
| Employee | Submit requests, track request status, and review personal transaction history. |
| Supervisor | Review and approve requests within assigned authorization limits. |
| Manager | Approve escalated requests and higher-value transactions. |
| Tool Crib Operator | Prepare, process, deliver, and receive items. |
| Inventory Administrator | Manage inventory, item information, costs, and stock adjustments. |
| System Administrator | Manage users, permissions, application configuration, and authorization rules. |

## Request Lifecycle

1. An employee creates a material request.
2. The request is submitted for approval.
3. The designated supervisor or manager reviews the request.
4. Additional approval is requested if authorization limits are exceeded.
5. Once all required approvals are obtained, the request becomes available to tool crib personnel.
6. Tool crib personnel prepare and process the requested items.
7. The items are delivered to the requesting employee.
8. Consumable item transactions are completed.
9. Returnable assets remain assigned to the employee until they are returned and registered in the system.

### Request Workflow

```mermaid
flowchart TD
    A[Employee creates request] --> B[Submit for approval]
    B --> C[Supervisor or manager reviews request]
    C --> D{Approved?}
    D -->|No| E[Request rejected]
    D -->|Yes| F{All required approvals obtained?}
    F -->|No| G[Escalate to higher-level approver]
    G --> C
    F -->|Yes| H[Approved request]
    H --> I[Tool crib prepares and processes items]
    I --> J[Items delivered to employee]
    J --> K{Any returnable items?}
    K -->|No| L[Transaction completed]
    K -->|Yes| M[Returnable assets assigned to employee]
    M --> N[Employee returns assets]
    N --> O[Register asset returns]
    O --> P{All required returns registered?}
    P -->|No| N
    P -->|Yes| L
```

## Request and Serialized Tool Models

The models for `REQUEST`, `REQUEST_LINE`, `REQUEST_STATUS`, `REQUEST_STATUS_HISTORY`, and `SERIALIZED_TOOL` describe the corresponding stored procedures; they are distinct from the existing `MATERIAL_REQUEST` models. Select requests use the primary-key filter in preference to all other filters when it is supplied. Update requests represent full assignments, including nullable values, rather than patches; the procedures also enforce their own concurrency and submitted-request restrictions.

The `STOCK_THRESHOLD`, `TOOL_CONDITION_ATTACHMENT`, and `TOOL_CONDITION_HISTORY` select models likewise use the primary-key filter in preference to other filters. The stock threshold and tool condition attachment updates are full assignments, not patches.

The `VENDOR_ADDRESS` select procedure ignores all other filters when `AddressID` is supplied. Its update is a full assignment: null optional address fields clear the stored values. The `USER_ROLE` select applies both supplied filters, and its update identifies the existing row by `UserID` and `RoleID` and assigns `NewRoleID`.

The models use PascalCase while the procedures use snake_case. A future Dapper integration must explicitly map request properties to the actual SQL parameter names (for example, `RequestID` to `@request_id`); passing a request object directly does not perform that mapping. For result columns, enable Dapper's `DefaultTypeMap.MatchNamesWithUnderscores` or supply equivalent explicit mappings. Configure output parameters separately, including their SQL types, sizes, and directions.

The `REQUEST` and `SERIALIZED_TOOL` history triggers require an active `actor_user_id` in SQL session context for inserts and for changes to status or condition, respectively. A future data-access layer must set it on the same connection; the optional history context values are defined by the triggers. The models do not establish this context.

## Security and Access Control

ToolCribV4 is designed to implement role-based access control to ensure that users can only access functionality and information corresponding to their assigned responsibilities.

Security considerations include:

- User authentication.
- Role-based authorization.
- Configurable approval limits.
- Organizational hierarchy validation.
- Transaction audit trails.
- Protection of sensitive information.
- Controlled inventory adjustments.
- Separation of requesting, approving, and fulfillment responsibilities.

## Expected Business Benefits

- Improved inventory accuracy.
- Greater accountability for material consumption.
- Reduced reliance on manual paperwork.
- Improved visibility of material expenditures.
- Standardized approval processes.
- Reduced risk of unauthorized inventory movements.
- Improved control of company-owned tools and equipment.
- Better operational and management reporting.

## Project Status

**Status:** Under development.

ToolCribV4 is being developed as a comprehensive solution for managing tool crib operations in a manufacturing environment. Additional functionality will be incorporated as business requirements evolve.

## Technical Documentation Roadmap

The following documentation should be completed as the technical implementation progresses:

| Section | Description |
|---|---|
| Technology Stack | Frameworks, database, libraries, and dependencies. |
| System Architecture | Frontend, backend API, business logic, and database architecture. |
| Project Structure | Solution, projects, and responsibilities. |
| Prerequisites | Required software and development environment. |
| Installation | Instructions for configuring and running the application. |
| Database Configuration | Database schema, stored procedures, and connection settings. |
| API Documentation | Endpoints, authentication, and request/response examples. |
| Deployment | Production environment and deployment instructions. |
| Testing | Unit, integration, and API validation testing. |
| Roadmap | Planned features and development milestones. |
| Changelog | Version history and application improvements. |
