-- 智能电表全生命周期管理系统 - 测试数据

-- 插入测试用户
INSERT INTO users (username, password_hash, email, full_name, role, department) VALUES
('admin', '$2a$10$rqYqKxZ5Z5Z5Z5Z5Z5Z5ZeJ5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z', 'admin@smartmeter.com', '系统管理员', 'admin', '技术部'),
('operator', '$2a$10$rqYqKxZ5Z5Z5Z5Z5Z5Z5ZeJ5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z', 'operator@smartmeter.com', '运维人员', 'operator', '运维部'),
('technician', '$2a$10$rqYqKxZ5Z5Z5Z5Z5Z5Z5ZeJ5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z', 'tech@smartmeter.com', '检修技师', 'technician', '检修部'),
('viewer', '$2a$10$rqYqKxZ5Z5Z5Z5Z5Z5Z5ZeJ5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z', 'viewer@smartmeter.com', '查看用户', 'viewer', '管理部')
ON CONFLICT (username) DO NOTHING;

-- 插入电表数字孪生档案（模拟不同健康状态）
INSERT INTO meter_digital_twin (
    meter_id, manufacturer, model, serial_number, production_date, 
    component_batch, factory_calibration_error, design_lifetime,
    rated_voltage, rated_current, accuracy_class,
    installation_date, installation_location, environment_type,
    status, health_score, current_error, predicted_rul, predicted_failure_date,
    communication_protocol
) VALUES
-- 健康电表
('DT-2024-001', 'Landis+Gyr', 'E650', 'LG-E650-2024-001', '2024-01-10', 
 'BATCH-2024-A', 0.0015, 10, 220.0, 100.0, '0.2S',
 '2024-02-01', '北京市朝阳区建国路88号', '室内',
 'active', 98.5, 0.0018, 3285, '2033-01-15', 'DLMS/COSEM'),

('DT-2024-002', 'Itron', 'OpenWay Riva', 'IT-OWR-2024-002', '2024-01-15',
 'BATCH-2024-A', 0.0012, 10, 220.0, 100.0, '0.2S',
 '2024-02-05', '北京市海淀区中关村大街1号', '室内',
 'active', 97.2, 0.0021, 3250, '2033-01-20', 'ANSI C12.22'),

-- 需要关注的电表
('DT-2023-015', 'Siemens', 'S650', 'SI-S650-2023-015', '2023-03-20',
 'BATCH-2023-B', 0.0018, 10, 220.0, 100.0, '0.5S',
 '2023-04-10', '上海市浦东新区陆家嘴环路1000号', '室外',
 'warning', 75.3, 0.0145, 520, '2025-08-15', 'IEC 62056'),

('DT-2022-088', 'Schneider', 'PowerLogic ION', 'SE-ION-2022-088', '2022-06-15',
 'BATCH-2022-C', 0.0020, 10, 220.0, 100.0, '0.5S',
 '2022-07-01', '广州市天河区珠江新城花城大道68号', '工业环境',
 'warning', 68.9, 0.0178, 365, '2025-02-28', 'Modbus'),

-- 严重退化电表
('DT-2021-156', 'ABB', 'B23', 'ABB-B23-2021-156', '2021-08-10',
 'BATCH-2021-D', 0.0016, 10, 220.0, 100.0, '1.0',
 '2021-09-01', '深圳市南山区科技园南区深南大道9988号', '室外',
 'critical', 52.1, 0.0235, 120, '2025-06-15', 'M-Bus'),

('DT-2020-234', 'Holley', 'DTZY545', 'HL-DTZY-2020-234', '2020-05-20',
 'BATCH-2020-E', 0.0019, 10, 220.0, 100.0, '1.0',
 '2020-06-15', '杭州市西湖区文三路90号', '室内',
 'critical', 48.7, 0.0268, 75, '2025-05-01', 'RS485'),

-- 超期服役但状态良好的电表
('DT-2014-567', 'Elster', 'A1800', 'EL-A1800-2014-567', '2014-03-15',
 'BATCH-2014-F', 0.0014, 10, 220.0, 100.0, '0.5S',
 '2014-04-01', '成都市武侯区天府大道中段666号', '室内',
 'active', 82.5, 0.0095, 1825, '2029-12-31', 'DLMS/COSEM'),

-- 新安装电表
('DT-2025-003', 'Wasion', 'DTSD341', 'WS-DTSD-2025-003', '2025-01-05',
 'BATCH-2025-A', 0.0011, 10, 220.0, 100.0, '0.2S',
 '2025-01-20', '重庆市渝中区解放碑步行街88号', '室内',
 'active', 99.8, 0.0012, 3650, '2035-01-20', 'LoRaWAN')
ON CONFLICT (meter_id) DO NOTHING;

-- 插入运行数据（最近24小时，每小时一条）
INSERT INTO meter_runtime_data (meter_id, timestamp, voltage_a, voltage_b, voltage_c, 
    current_a, current_b, current_c, active_power, reactive_power, power_factor, 
    frequency, total_energy, temperature, humidity, load_rate, daily_energy)
SELECT 
    mt.id,
    NOW() - (random() * INTERVAL '24 hours'),
    220 + (random() * 10 - 5),
    220 + (random() * 10 - 5),
    220 + (random() * 10 - 5),
    50 + (random() * 30),
    50 + (random() * 30),
    50 + (random() * 30),
    10000 + (random() * 5000),
    2000 + (random() * 1000),
    0.85 + (random() * 0.15),
    50 + (random() * 0.2 - 0.1),
    100000 + (random() * 50000),
    CASE 
        WHEN mt.environment_type = '室外' THEN 15 + (random() * 20)
        WHEN mt.environment_type = '工业环境' THEN 25 + (random() * 15)
        ELSE 20 + (random() * 10)
    END,
    40 + (random() * 40),
    60 + (random() * 30),
    500 + (random() * 300)
FROM meter_digital_twin mt
CROSS JOIN generate_series(1, 24);

-- 插入健康评估记录
INSERT INTO meter_health_assessment (
    meter_id, assessment_time, predicted_error, error_trend, 
    rul_days, confidence_level, failure_probability,
    health_score, degradation_rate, temperature_factor, humidity_factor,
    load_factor, acceleration_factor, alert_level
)
SELECT 
    mt.id,
    NOW() - INTERVAL '1 day',
    mt.current_error,
    CASE 
        WHEN mt.health_score > 90 THEN 'stable'
        WHEN mt.health_score > 70 THEN 'increasing'
        ELSE 'increasing'
    END,
    mt.predicted_rul,
    CASE 
        WHEN mt.health_score > 90 THEN 95.0
        WHEN mt.health_score > 70 THEN 85.0
        ELSE 75.0
    END,
    CASE 
        WHEN mt.health_score > 90 THEN 0.05
        WHEN mt.health_score > 70 THEN 0.15
        ELSE 0.35
    END,
    mt.health_score,
    CASE 
        WHEN mt.health_score > 90 THEN 0.001
        WHEN mt.health_score > 70 THEN 0.005
        ELSE 0.015
    END,
    1.2, 1.1, 1.3, 1.716,
    CASE 
        WHEN mt.health_score > 90 THEN 'normal'
        WHEN mt.health_score > 70 THEN 'attention'
        WHEN mt.health_score > 50 THEN 'warning'
        ELSE 'critical'
    END
FROM meter_digital_twin mt;

-- 插入预警信息
INSERT INTO meter_alerts (
    meter_id, alert_type, severity, title, message,
    predicted_rul, current_error, threshold_value,
    recommended_action, priority_score, estimated_cost, status
)
SELECT 
    mt.id,
    CASE 
        WHEN mt.predicted_rul < 90 THEN 'rul_warning'
        WHEN mt.current_error > 0.02 THEN 'error_exceed'
        ELSE 'degradation_rapid'
    END,
    CASE 
        WHEN mt.health_score < 50 THEN 'critical'
        WHEN mt.health_score < 70 THEN 'high'
        WHEN mt.health_score < 85 THEN 'medium'
        ELSE 'low'
    END,
    '电表 ' || mt.meter_id || ' 需要关注',
    CASE 
        WHEN mt.predicted_rul < 90 THEN '预测剩余寿命不足90天，建议尽快安排更换'
        WHEN mt.current_error > 0.02 THEN '当前测量误差超过阈值，需要校准或更换'
        ELSE '退化速率加快，建议加强监控'
    END,
    mt.predicted_rul,
    mt.current_error,
    0.02,
    CASE 
        WHEN mt.predicted_rul < 90 THEN 'urgent_replacement'
        WHEN mt.current_error > 0.02 THEN 'schedule_maintenance'
        ELSE 'monitor'
    END,
    CASE 
        WHEN mt.health_score < 50 THEN 95
        WHEN mt.health_score < 70 THEN 75
        WHEN mt.health_score < 85 THEN 50
        ELSE 25
    END,
    1500.00,
    'open'
FROM meter_digital_twin mt
WHERE mt.health_score < 85;

-- 插入维护历史记录
INSERT INTO meter_maintenance_history (
    meter_id, maintenance_type, scheduled_date, completed_date,
    pre_calibration_error, post_calibration_error, calibration_result,
    decision_basis, predicted_rul_at_decision, actual_condition,
    cost, notes, prediction_accuracy, feedback_status
)
SELECT 
    mt.id,
    'calibration',
    CURRENT_DATE - INTERVAL '30 days',
    CURRENT_DATE - INTERVAL '28 days',
    0.0180,
    0.0025,
    'pass',
    'scheduled',
    400,
    '电表运行正常，校准后误差恢复正常范围',
    800.00,
    '定期校准维护',
    92.5,
    'confirmed'
FROM meter_digital_twin mt
WHERE mt.meter_id IN ('DT-2023-015', 'DT-2022-088')
LIMIT 2;


