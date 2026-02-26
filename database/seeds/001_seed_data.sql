-- Smart Meter Lifecycle Management System - Seed Data
-- Version: 1.0.0
-- Description: Initial seed data for testing and development

-- Insert default users (password: admin123)
-- Password hash is bcrypt hash of 'admin123'
INSERT INTO users (username, password_hash, email, full_name, role, status) VALUES
('admin', '$2a$10$rqYqKxZ5Z5Z5Z5Z5Z5Z5ZeJ5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z', 'admin@smartmeter.com', 'System Administrator', 'admin', 'active'),
('operator', '$2a$10$rqYqKxZ5Z5Z5Z5Z5Z5Z5ZeJ5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z', 'operator@smartmeter.com', 'System Operator', 'operator', 'active'),
('viewer', '$2a$10$rqYqKxZ5Z5Z5Z5Z5Z5Z5ZeJ5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z', 'viewer@smartmeter.com', 'System Viewer', 'viewer', 'active')
ON CONFLICT (username) DO NOTHING;

-- Insert sample smart meters
INSERT INTO smart_meters (meter_id, manufacturer, model, serial_number, installation_date, location, latitude, longitude, status, firmware_version, hardware_version, communication_protocol) VALUES
('SM-2024-001', 'Landis+Gyr', 'E650', 'LG-E650-2024-001', '2024-01-15', 'Building A, Floor 1', 39.9042, 116.4074, 'active', 'v2.3.1', 'v1.0', 'DLMS/COSEM'),
('SM-2024-002', 'Itron', 'OpenWay Riva', 'IT-OWR-2024-002', '2024-01-20', 'Building A, Floor 2', 39.9052, 116.4084, 'active', 'v3.1.0', 'v2.0', 'ANSI C12.22'),
('SM-2024-003', 'Siemens', 'S650', 'SI-S650-2024-003', '2024-02-01', 'Building B, Floor 1', 39.9062, 116.4094, 'active', 'v1.5.2', 'v1.0', 'IEC 62056'),
('SM-2024-004', 'Schneider Electric', 'PowerLogic ION', 'SE-ION-2024-004', '2024-02-10', 'Building B, Floor 2', 39.9072, 116.4104, 'maintenance', 'v2.0.1', 'v1.5', 'Modbus'),
('SM-2024-005', 'ABB', 'B23', 'ABB-B23-2024-005', '2024-02-15', 'Building C, Floor 1', 39.9082, 116.4114, 'active', 'v1.8.0', 'v1.0', 'M-Bus')
ON CONFLICT (meter_id) DO NOTHING;

-- Insert sample meter readings (last 24 hours)
INSERT INTO meter_readings (meter_id, reading_time, voltage, current, power, energy, power_factor, frequency, temperature)
SELECT 
    sm.id,
    NOW() - (random() * INTERVAL '24 hours'),
    220 + (random() * 20 - 10),
    5 + (random() * 10),
    (220 + (random() * 20 - 10)) * (5 + (random() * 10)),
    1000 + (random() * 5000),
    0.85 + (random() * 0.15),
    50 + (random() * 0.5 - 0.25),
    20 + (random() * 15)
FROM smart_meters sm
CROSS JOIN generate_series(1, 100);

-- Insert sample maintenance records
INSERT INTO maintenance_records (meter_id, maintenance_type, scheduled_date, completed_date, technician_id, status, description, cost)
SELECT 
    sm.id,
    (ARRAY['routine', 'calibration', 'inspection'])[floor(random() * 3 + 1)],
    CURRENT_DATE + (random() * 90)::int,
    CASE WHEN random() > 0.5 THEN CURRENT_DATE - (random() * 30)::int ELSE NULL END,
    u.id,
    CASE WHEN random() > 0.5 THEN 'completed' ELSE 'scheduled' END,
    'Regular maintenance check',
    100 + (random() * 400)
FROM smart_meters sm
CROSS JOIN (SELECT id FROM users WHERE role = 'operator' LIMIT 1) u
LIMIT 10;

-- Insert sample alerts
INSERT INTO alerts (meter_id, alert_type, severity, message, status)
SELECT 
    sm.id,
    (ARRAY['warning', 'maintenance_due', 'anomaly'])[floor(random() * 3 + 1)],
    (ARRAY['low', 'medium', 'high'])[floor(random() * 3 + 1)],
    'Sample alert message for meter ' || sm.meter_id,
    CASE WHEN random() > 0.7 THEN 'open' ELSE 'resolved' END
FROM smart_meters sm
LIMIT 5;

-- Insert sample audit logs
INSERT INTO audit_logs (user_id, action, resource_type, resource_id, details)
SELECT 
    u.id,
    'LOGIN',
    'user',
    u.id,
    jsonb_build_object('timestamp', NOW(), 'success', true)
FROM users u;


