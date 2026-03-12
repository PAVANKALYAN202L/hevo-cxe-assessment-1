Hevo CXE Assessment I - PostgreSQL to Snowflake Pipeline

Overview

This repo has my solution for the Hevo Data CXE Assessment I. I set up a local PostgreSQL database inside a Docker container, created the required tables and loaded data into them, then connected it to Hevo and pushed the data into Snowflake using Logical Replication. I also applied two transformations, one to derive a username field from the email and another to create an order_events table from the orders status field.

How I Set Up PostgreSQL

I used Docker to run a PostgreSQL 15 instance locally instead of installing it directly on my machine. This made it easier to configure logical replication settings. I ran the container with wal_level set to logical and also set max_replication_slots and max_wal_senders to support Hevo's logical replication requirements.

The database name I used was hevodb and I created a dedicated user called hevouser with replication privileges. I also set REPLICA IDENTITY FULL on all three tables so Hevo could capture full row changes during replication.

How I Connected PostgreSQL to Hevo

Since the PostgreSQL database was running locally on my machine, it was not directly accessible to Hevo's cloud servers. To solve this I used ngrok to create a TCP tunnel that exposed my local port 5432 to a public URL. I then used that ngrok host and port as the database connection details in Hevo. This allowed Hevo to reach my local Docker container without any firewall or VPN configuration.

Tables Created

I created three tables in the hevodb database as per the schema given in the assessment. The customers table holds customer details including a JSON address field. The orders table holds order records linked to customers with a status field stored as VARCHAR. The feedback table holds one feedback record per order with a comment and a rating.

I chose to use VARCHAR for the status column instead of a PostgreSQL ENUM type. This was intentional because ENUM types can sometimes cause issues with logical replication and schema mapping in Hevo. Using VARCHAR kept things simpler and more compatible.

Hevo Pipeline Setup

I signed up for Snowflake using a free trial account and then connected to Hevo through Snowflake Partner Connect. This automatically created a destination in Hevo linked to my Snowflake account.

For the pipeline I selected PostgreSQL as the source and Snowflake Partner Connect as the destination. I set the ingestion mode to Logical Replication as required. The pipeline was named PostgreSQL-Assessment-1 and assigned Pipeline ID 1. All three tables, customers, orders, and feedback, were successfully ingested with 5 rows each and the historical load completed at 100 percent.

Transformations Applied

For the first transformation I added a derived username field to the customers table. I wrote a Python transformation in Hevo that extracted the text before the at sign from the email field and assigned it as the username. For example jane.doe@gmail.com becomes jane.doe.

For the second transformation I created an order_events model using Hevo Models with SQL. The query reads from the orders table and uses a CASE statement on the status field to derive an event_type column. For example an order with status delivered gets event_type as order_delivered, placed becomes order_placed, shipped becomes order_shipped, and cancelled becomes order_cancelled.

Assumptions Made

I used VARCHAR instead of PostgreSQL ENUM for the status column to avoid compatibility issues with logical replication. I used Docker postgres 15 as the source database instead of a native installation because it gave cleaner control over replication settings. The ngrok TCP tunnel was used to expose the local database to Hevo since there was no public IP available. The username field was derived purely from the email by splitting on the at symbol and taking the first part.

Issues and Workarounds

The main challenge was exposing the local Docker PostgreSQL to Hevo's cloud environment. I resolved this using ngrok which created a public TCP forwarding address. One thing to note is that the ngrok URL changes every time the tunnel is restarted, so the Hevo pipeline source configuration would need to be updated if that happens.

Repository Structure

ddl folder contains the SQL scripts for creating the three tables and inserting sample data.
transformations folder contains the Python script used in Hevo for the username transformation.
models folder contains the SQL query used in Hevo Models for the order_events table.
validation folder contains SQL queries to verify row counts, check the username field, and confirm the order_events data in Snowflake.

Validation

After the pipeline completed I ran the following checks in Snowflake. I verified that all three tables had 5 rows each, confirmed that the username column was populated correctly for all customers, and checked that the order_events table had the correct event_type values mapped to each order status.