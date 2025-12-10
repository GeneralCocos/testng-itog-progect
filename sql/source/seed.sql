INSERT INTO customer (first_name, last_name, birth_date, email, phone)
VALUES
  ('Anna', 'Ivanova', '1995-03-12', 'anna@example.com', '+7-900-111-22-33'),
  ('Petr', 'Sidorov', '1990-07-01', 'petr@example.com', '+7-900-222-33-44');

INSERT INTO account (customer_id, account_number, currency_code, balance)
VALUES
  (1, '40817810000000000001', 'RUB', 100000),
  (2, '40817810000000000002', 'RUB', 50000);

INSERT INTO cards (account_id, pan_last4, brand, card_type, expires_at)
VALUES
  (1, '1234', 'VISA', 'DEBIT', '2028-12-31'),
  (2, '5678', 'MASTERCARD', 'CREDIT', '2027-06-30');

INSERT INTO geo_pos (latitude, longitude, country, city, address)
VALUES
  (55.751244, 37.618423, 'Russia', 'Moscow', 'Red Square, 1');

INSERT INTO transactions (account_id, card_id, amount, currency_code, direction, category, merchant, geo_pos_id, channel)
VALUES
  (1, 1, 1500.00, 'RUB', 'DEBIT', 'FOOD', 'Cafe "Example"', 1, 'POS'),
  (2, 2, 2500.00, 'RUB', 'DEBIT', 'ONLINE', 'Shop "Example"', 1, 'WEB');

INSERT INTO web_device (customer_id, device_id, device_type, user_agent, ip_address, event_type)
VALUES
  (1, 'device-001', 'MOBILE', 'Mozilla/5.0 (Android)', '192.168.0.10', 'LOGIN'),
  (2, 'device-002', 'WEB', 'Mozilla/5.0 (Windows NT 10.0)', '192.168.0.11', 'LOGIN');
