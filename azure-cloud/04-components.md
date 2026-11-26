## Components in Azure Data Factory

1. Pipeline
   - A Data factory can have more than one pipelines. A pipeline is a logical grouping of activities that performs a unit of work
   - Sequence of activities (what tasks to perform and in what order)
   - Automate - Schedule - Monitor - Resuse
2. Activity - what kind of activity we're going to perform copy activity, delete activity etc
3. Integration Run Time (first 2 types are mostly used)
   - If we want to connect to data source from ADF, then we need a compute power that is offered by IR, then we need a connection details (that is provided by Linked Services)
   - Auto Resolve Integration Run Time | Azure Integration Run Time- source and target data is available in the Azure Cloud
   - Self-Hosted Integration Run Time - source at on-premise(or private network) and target at Azure Cloud
   - Azure-SSIS
   - Airflow
4. Linked Services
   - Mostly like connection strings such as username, password
   - you need an IR to create a linked service
   - More than 85 in-built linked service connectors are available in ADF
5. Datasets
   - Structure or format of the data
   - You need a linked service so that you can create a dataset
6. Triggers
   - When a pipelines needed to be kicked off. There are many different types of triggers also.
   - Either manually or schedule a job

## Example - Copy Activity from Azure Data Lake Source to Azure Data Lake Destination

- First we need to connect Azure Data Lake (Source) to the ADF so we need the followings
  - Integration Runtime
  - Linked Service
  - Datasets



## To create a pipeple

- Name
- Version
- Subscription
  - Resource Group
- Location
- Enable Git (checkbox)
- Git URL
- Repository / Repo name

--- 

# Home

## Author - Important Tab (Most of the ETL work would be done here) (Development Tab)
1. Pipeline
2. Change Data Capture (Preview)
3. Datasets
4. Dataflows (UI based Data Transformation Business Logic can be created easily)
5. Power Query
6. Templates

## Monitor - To monitor all the pipelines
1. Runs
   1. Pipeline Runs
   2. Trigger Runs
   3. Change Data Capture Preview
2. Runtime Sessions
   1. Integration Runtimes
   2. Data Flow Debug
3. Notifications
   1. Alert and Metrics (configure settings for notification - Examaple Email Configuration if pipeline fails)

## Manage