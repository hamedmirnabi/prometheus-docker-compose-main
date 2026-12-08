-- ============================================================================
-- Sample Database Schema & Seed Data for Grafana Table Visualization
-- ============================================================================

CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    city VARCHAR(60) NOT NULL,
    plan_tier VARCHAR(30) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(30) UNIQUE NOT NULL,
    name VARCHAR(120) NOT NULL,
    category VARCHAR(60) NOT NULL,
    price_usd NUMERIC(10, 2) NOT NULL,
    stock_qty INT NOT NULL,
    rating NUMERIC(3, 2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS orders (
    id SERIAL PRIMARY KEY,
    order_code VARCHAR(30) UNIQUE NOT NULL,
    user_id INT NOT NULL REFERENCES users(id),
    product_id INT NOT NULL REFERENCES products(id),
    quantity INT NOT NULL,
    total_amount NUMERIC(10, 2) NOT NULL,
    payment_status VARCHAR(30) NOT NULL,
    payment_method VARCHAR(40) NOT NULL,
    ordered_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS service_incidents (
    id SERIAL PRIMARY KEY,
    service_name VARCHAR(80) NOT NULL,
    severity VARCHAR(20) NOT NULL,
    endpoint VARCHAR(120) NOT NULL,
    status_code INT NOT NULL,
    latency_ms INT NOT NULL,
    resolved BOOLEAN DEFAULT TRUE,
    logged_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

INSERT INTO users (username, full_name, email, city, plan_tier, is_active, created_at) VALUES
('hamed_m', 'Hamed Mirnabi', 'hamed@example.com', 'Tehran', 'Enterprise', TRUE, NOW() - INTERVAL '45 days'),
('sara_k', 'Sara Karimi', 'sara.karimi@example.com', 'Shiraz', 'Pro', TRUE, NOW() - INTERVAL '38 days'),
('ali_rezaei', 'Ali Rezaei', 'ali.r@example.com', 'Isfahan', 'Pro', TRUE, NOW() - INTERVAL '31 days'),
('mina_n', 'Mina Nouri', 'mina.nouri@example.com', 'Tabriz', 'Starter', TRUE, NOW() - INTERVAL '27 days'),
('omid_t', 'Omid Tavakoli', 'omid.t@example.com', 'Mashhad', 'Enterprise', TRUE, NOW() - INTERVAL '22 days'),
('nazanin_a', 'Nazanin Ahmadi', 'nazanin@example.com', 'Tehran', 'Pro', TRUE, NOW() - INTERVAL '19 days'),
('kaveh_s', 'Kaveh Sadeghi', 'kaveh.s@example.com', 'Karaj', 'Starter', FALSE, NOW() - INTERVAL '15 days'),
('parisa_m', 'Parisa Moradi', 'parisa.m@example.com', 'Rasht', 'Pro', TRUE, NOW() - INTERVAL '11 days'),
('reza_h', 'Reza Hosseini', 'reza.h@example.com', 'Ahvaz', 'Enterprise', TRUE, NOW() - INTERVAL '7 days'),
('elham_j', 'Elham Jafari', 'elham.j@example.com', 'Kerman', 'Starter', TRUE, NOW() - INTERVAL '4 days'),
('arman_p', 'Arman Parsa', 'arman.p@example.com', 'Tehran', 'Pro', TRUE, NOW() - INTERVAL '2 days'),
('darya_f', 'Darya Farhadi', 'darya.f@example.com', 'Sari', 'Enterprise', TRUE, NOW() - INTERVAL '8 hours')
ON CONFLICT DO NOTHING;

INSERT INTO products (sku, name, category, price_usd, stock_qty, rating, created_at) VALUES
('CLD-VPS-01', 'Cloud VPS NVMe 4GB', 'Infrastructure', 14.90, 120, 4.90, NOW() - INTERVAL '60 days'),
('CLD-VPS-02', 'Cloud VPS NVMe 8GB', 'Infrastructure', 27.50, 85, 4.95, NOW() - INTERVAL '60 days'),
('DNS-PRO-1M', 'SmartDNS Pro Gamer (1 Month)', 'Networking', 4.50, 999, 4.85, NOW() - INTERVAL '50 days'),
('DNS-VIP-3M', 'SmartDNS Ultra VIP (3 Months)', 'Networking', 11.90, 999, 4.92, NOW() - INTERVAL '50 days'),
('MON-ENT-01', 'Prometheus & Grafana Managed Stack', 'Monitoring', 39.00, 45, 4.88, NOW() - INTERVAL '40 days'),
('DB-PG-HA', 'Managed PostgreSQL HA Cluster', 'Database', 49.00, 30, 4.94, NOW() - INTERVAL '35 days'),
('SSL-WLD-1Y', 'Wildcard TLS Certificate (1 Year)', 'Security', 59.00, 200, 4.75, NOW() - INTERVAL '30 days'),
('CDN-EDG-1T', 'Edge CDN Bandwidth Pack 1TB', 'Networking', 19.00, 150, 4.80, NOW() - INTERVAL '25 days'),
('BKP-S3-500', 'Object Storage Backup 500GB', 'Storage', 9.50, 310, 4.82, NOW() - INTERVAL '20 days'),
('WAF-SHD-01', 'DDoS & WAF Enterprise Shield', 'Security', 69.00, 25, 4.97, NOW() - INTERVAL '15 days')
ON CONFLICT DO NOTHING;

INSERT INTO orders (order_code, user_id, product_id, quantity, total_amount, payment_status, payment_method, ordered_at) VALUES
('ORD-2026-1001', 1, 5, 1, 39.00, 'PAID', 'Crypto (USDT)', NOW() - INTERVAL '6 days 4 hours'),
('ORD-2026-1002', 2, 3, 2, 9.00, 'PAID', 'Card', NOW() - INTERVAL '5 days 18 hours'),
('ORD-2026-1003', 3, 1, 1, 14.90, 'PAID', 'Card', NOW() - INTERVAL '5 days 9 hours'),
('ORD-2026-1004', 5, 6, 1, 49.00, 'PAID', 'Crypto (USDT)', NOW() - INTERVAL '4 days 21 hours'),
('ORD-2026-1005', 4, 9, 1, 9.50, 'PENDING', 'Bank Transfer', NOW() - INTERVAL '4 days 11 hours'),
('ORD-2026-1006', 6, 4, 1, 11.90, 'PAID', 'Card', NOW() - INTERVAL '3 days 20 hours'),
('ORD-2026-1007', 9, 10, 1, 69.00, 'PAID', 'Crypto (BTC)', NOW() - INTERVAL '3 days 14 hours'),
('ORD-2026-1008', 7, 3, 1, 4.50, 'FAILED', 'Card', NOW() - INTERVAL '3 days 2 hours'),
('ORD-2026-1009', 8, 2, 2, 55.00, 'PAID', 'Crypto (USDT)', NOW() - INTERVAL '2 days 19 hours'),
('ORD-2026-1010', 1, 6, 2, 98.00, 'PAID', 'Crypto (USDT)', NOW() - INTERVAL '2 days 8 hours'),
('ORD-2026-1011', 10, 3, 1, 4.50, 'PAID', 'Card', NOW() - INTERVAL '1 day 22 hours'),
('ORD-2026-1012', 11, 8, 1, 19.00, 'PAID', 'Card', NOW() - INTERVAL '1 day 15 hours'),
('ORD-2026-1013', 2, 7, 1, 59.00, 'PAID', 'Bank Transfer', NOW() - INTERVAL '1 day 6 hours'),
('ORD-2026-1014', 12, 5, 1, 39.00, 'PAID', 'Crypto (USDT)', NOW() - INTERVAL '18 hours'),
('ORD-2026-1015', 5, 2, 3, 82.50, 'PAID', 'Crypto (USDT)', NOW() - INTERVAL '11 hours'),
('ORD-2026-1016', 6, 9, 2, 19.00, 'PENDING', 'Card', NOW() - INTERVAL '5 hours'),
('ORD-2026-1017', 9, 4, 2, 23.80, 'PAID', 'Card', NOW() - INTERVAL '2 hours'),
('ORD-2026-1018', 11, 1, 1, 14.90, 'PAID', 'Crypto (USDT)', NOW() - INTERVAL '35 minutes')
ON CONFLICT DO NOTHING;

INSERT INTO service_incidents (service_name, severity, endpoint, status_code, latency_ms, resolved, logged_at) VALUES
('fastapi-app', 'INFO', 'GET /', 200, 8, TRUE, NOW() - INTERVAL '5 days'),
('fastapi-app', 'INFO', 'POST /items', 200, 14, TRUE, NOW() - INTERVAL '4 days 6 hours'),
('fastapi-app', 'WARNING', 'GET /items/999', 404, 11, TRUE, NOW() - INTERVAL '3 days 12 hours'),
('auth-gateway', 'WARNING', 'POST /api/login', 429, 45, TRUE, NOW() - INTERVAL '2 days 18 hours'),
('payment-worker', 'ERROR', 'POST /webhook/ipn', 502, 1840, TRUE, NOW() - INTERVAL '2 days 3 hours'),
('fastapi-app', 'INFO', 'PUT /items/1', 200, 12, TRUE, NOW() - INTERVAL '1 day 16 hours'),
('cdn-edge', 'WARNING', 'GET /static/bundle.js', 499, 620, TRUE, NOW() - INTERVAL '20 hours'),
('postgres-db', 'INFO', 'SELECT orders_summary', 200, 4, TRUE, NOW() - INTERVAL '9 hours'),
('fastapi-app', 'WARNING', 'DELETE /items/42', 404, 9, FALSE, NOW() - INTERVAL '3 hours'),
('fastapi-app', 'INFO', 'GET /metrics', 200, 6, TRUE, NOW() - INTERVAL '15 minutes')
ON CONFLICT DO NOTHING;
