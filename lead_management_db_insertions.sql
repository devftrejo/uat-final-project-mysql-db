-- Insertions:
INSERT INTO leads (name, email, phone, source) VALUES
('Alice Johnson', 'alice.johnson@example.com', '123-456-7890', 'Online Marketing'),
('Bob Smith', 'bob.smith@example.com', '234-567-8901', 'Referral'),
('Cathy Green', 'cathy.green@example.com', '345-678-9012', 'Social Media'),
('David Lee', 'david.lee@example.com', '456-789-0123', 'Event'),
('Emma White', 'emma.white@example.com', '567-890-1234', 'Direct Mail');

INSERT INTO clients (lead_id, registration_date) VALUES
(1, '2023-01-10'),
(2, '2023-02-15'),
(4, '2023-03-20');

INSERT INTO services (service_name, description) VALUES
('Web Design', 'Comprehensive web design services including UI/UX.'),
('SEO Optimization', 'Search Engine Optimization to improve website visibility.'),
('Social Media Management', 'Managing social media accounts to increase engagement.'),
('E-commerce Solutions', 'Development of e-commerce platforms.'),
('Web Hosting', 'Providing web hosting services with high uptime.');

INSERT INTO conversions (lead_id, service_id, conversion_date, status) VALUES
(1, 1, '2023-01-15', 'Completed'),
(2, 2, '2023-02-20', 'In Progress'),
(3, 3, '2023-03-25', 'Pending'),
(4, 4, '2023-04-10', 'Completed'),
(5, 5, '2023-04-15', 'Cancelled');

INSERT INTO sales_representatives (name, email) VALUES
('John Doe', 'john.doe@example.com'),
('Sarah Brown', 'sarah.brown@example.com'),
('Mike Davis', 'mike.davis@example.com'),
('Laura Wilson', 'laura.wilson@example.com'),
('James Miller', 'james.miller@example.com');
