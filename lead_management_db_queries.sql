-- Queries:

-- Retrieve all leads:
SELECT * FROM leads;

-- Add a new lead:
-- INSERT INTO leads (name, email, phone, source) VALUES ('John Doe', 'john_doe@example.com', '123-456-7890', 'Web');

-- Update lead information:
-- UPDATE leads SET email = 'newemail@example.com' WHERE lead_id = 1;

-- List clients and their needed services:
SELECT clients.client_id, leads.name, services.service_name
FROM clients
JOIN leads ON clients.lead_id = leads.lead_id
JOIN conversions ON leads.lead_id = conversions.lead_id
JOIN services ON conversions.service_id = services.service_id;

-- Assign a sales representative to a lead:
-- UPDATE conversions SET lead_id = 1
-- WHERE lead_id = (SELECT lead_id FROM leads WHERE name = 'John Doe');

-- Join leads and Conversions:
SELECT leads.name, conversions.status
FROM leads
JOIN conversions ON leads.lead_id = conversions.lead_id;

-- Join services and conversions:
SELECT services.service_name, conversions.status
FROM services
JOIN conversions ON services.service_id = conversions.service_id;

-- Multiple joins for detailed conversion data:
SELECT leads.name, services.service_name, conversions.conversion_date, sales_representatives.name
FROM conversions
JOIN leads ON conversions.lead_id = leads.lead_id
JOIN services ON conversions.service_id = services.service_id
JOIN sales_representatives ON conversions.lead_id = sales_representatives.sales_representative_id;

-- Join to track client conversions:
SELECT leads.name, clients.registration_date
FROM leads
JOIN clients ON leads.lead_id = clients.lead_id;
