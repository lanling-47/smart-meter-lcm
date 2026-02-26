-- 智能电表全生命周期管理系统 - 数据库架构
-- 基于数字孪生理念，支持RUL预测

-- ============================================
-- 第一阶段：底层数据架构与数字档案
-- ============================================

-- 1. 电表静态档案表（数字孪生基础信息）
CREATE TABLE IF NOT EXISTS meter_digital_twin (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    meter_id VARCHAR(50) UNIQUE NOT NULL,
    
    -- 生产阶段信息
    manufacturer VARCHAR(100),
    model VARCHAR(100),
    serial_number VARCHAR(100) UNIQUE NOT NULL,
    production_date DATE,
    component_batch VARCHAR(50),
    factory_calibration_error DECIMAL(10, 6),
    accelerated_test_data JSONB,
    
    -- 设计参数
    design_lifetime INTEGER DEFAULT 10, -- 设计寿命（年）
    rated_voltage DECIMAL(10, 2),
    rated_current DECIMAL(10, 2),
    accuracy_class VARCHAR(10),
    
    -- 安装信息
    installation_date DATE,
    installation_location VARCHAR(255),
    latitude DECIMAL(10, 8),
    longitude DECIMAL(11, 8),
    environment_type VARCHAR(50), -- 室内/室外/工业环境
    
    -- 当前状态
    status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active', 'warning', 'critical', 'retired')),
    health_score DECIMAL(5, 2) DEFAULT 100.00, -- 健康度评分 0-100
    current_error DECIMAL(10, 6), -- 当前测量误差
    predicted_rul INTEGER, -- 预测剩余使用寿命（天）
    predicted_failure_date DATE, -- 预计失效日期
    
    -- 通信协议
    communication_protocol VARCHAR(50),
    device_address VARCHAR(100),
    
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. 动态运行数据表（高频实时数据）
CREATE TABLE IF NOT EXISTS meter_runtime_data (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    meter_id UUID REFERENCES meter_digital_twin(id) ON DELETE CASCADE,
    timestamp TIMESTAMP NOT NULL,
    
    -- 电气参数
    voltage_a DECIMAL(10, 2),
    voltage_b DECIMAL(10, 2),
    voltage_c DECIMAL(10, 2),
    current_a DECIMAL(10, 2),
    current_b DECIMAL(10, 2),
    current_c DECIMAL(10, 2),
    active_power DECIMAL(15, 2),
    reactive_power DECIMAL(15, 2),
    power_factor DECIMAL(5, 4),
    frequency DECIMAL(6, 2),
    total_energy DECIMAL(20, 2),
    
    -- 环境应力
    temperature DECIMAL(5, 2),
    humidity DECIMAL(5, 2),
    
    -- 负荷特征
    load_rate DECIMAL(5, 2), -- 负荷率 %
    daily_energy DECIMAL(15, 2),
    
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 创建时序数据超表（如果使用TimescaleDB）
-- SELECT create_hypertable('meter_runtime_data', 'timestamp', if_not_exists => TRUE);

-- 3. 状态评估表（RUL预测结果）
CREATE TABLE IF NOT EXISTS meter_health_assessment (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    meter_id UUID REFERENCES meter_digital_twin(id) ON DELETE CASCADE,
    assessment_time TIMESTAMP NOT NULL,
    
    -- 误差预测
    predicted_error DECIMAL(10, 6),
    error_trend VARCHAR(20), -- increasing/stable/decreasing
    error_sequence JSONB, -- 误差演变序列
    
    -- RUL预测
    rul_days INTEGER,
    confidence_level DECIMAL(5, 2),
    failure_probability DECIMAL(5, 4),
    
    -- 健康度评估
    health_score DECIMAL(5, 2),
    degradation_rate DECIMAL(10, 6), -- 退化速率
    
    -- 环境加速因子
    temperature_factor DECIMAL(5, 2),
    humidity_factor DECIMAL(5, 2),
    load_factor DECIMAL(5, 2),
    acceleration_factor DECIMAL(5, 2), -- 综合加速因子
    
    -- 特征向量（用于模型输入）
    feature_vector JSONB,
    
    -- 预警级别
    alert_level VARCHAR(20) CHECK (alert_level IN ('normal', 'attention', 'warning', 'critical')),
    
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 4. 维护与更换记录表
CREATE TABLE IF NOT EXISTS meter_maintenance_history (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    meter_id UUID REFERENCES meter_digital_twin(id) ON DELETE CASCADE,
    
    -- 维护类型
    maintenance_type VARCHAR(50) CHECK (maintenance_type IN ('routine', 'calibration', 'repair', 'replacement', 'retirement')),
    scheduled_date DATE,
    completed_date DATE,
    
    -- 检定数据
    pre_calibration_error DECIMAL(10, 6),
    post_calibration_error DECIMAL(10, 6),
    calibration_result VARCHAR(20), -- pass/fail
    
    -- 决策依据
    decision_basis VARCHAR(50), -- scheduled/rul_prediction/failure
    predicted_rul_at_decision INTEGER,
    actual_condition TEXT,
    
    -- 执行信息
    technician_id UUID,
    cost DECIMAL(10, 2),
    notes TEXT,
    
    -- 反馈闭环
    prediction_accuracy DECIMAL(5, 2), -- 预测准确度
    feedback_status VARCHAR(20), -- pending/confirmed/disputed
    
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 5. 预警与决策支持表
CREATE TABLE IF NOT EXISTS meter_alerts (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    meter_id UUID REFERENCES meter_digital_twin(id) ON DELETE CASCADE,
    
    alert_type VARCHAR(50) CHECK (alert_type IN ('rul_warning', 'error_exceed', 'degradation_rapid', 'environment_abnormal')),
    severity VARCHAR(20) CHECK (severity IN ('low', 'medium', 'high', 'critical')),
    
    -- 预警内容
    title VARCHAR(200),
    message TEXT,
    predicted_rul INTEGER,
    current_error DECIMAL(10, 6),
    threshold_value DECIMAL(10, 6),
    
    -- 决策建议
    recommended_action VARCHAR(50), -- monitor/schedule_maintenance/urgent_replacement
    priority_score INTEGER, -- 优先级评分 1-100
    estimated_cost DECIMAL(10, 2),
    
    -- 处理状态
    status VARCHAR(20) DEFAULT 'open' CHECK (status IN ('open', 'acknowledged', 'in_progress', 'resolved', 'closed')),
    acknowledged_by UUID,
    acknowledged_at TIMESTAMP,
    resolved_at TIMESTAMP,
    resolution_notes TEXT,
    
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 6. 用户与权限表
CREATE TABLE IF NOT EXISTS users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(100),
    role VARCHAR(20) NOT NULL CHECK (role IN ('admin', 'operator', 'technician', 'viewer')),
    department VARCHAR(100),
    status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

-- 7. 系统配置表
CREATE TABLE IF NOT EXISTS system_config (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    config_key VARCHAR(100) UNIQUE NOT NULL,
    config_value TEXT,
    description TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- 索引优化
-- ============================================

CREATE INDEX idx_meter_twin_meter_id ON meter_digital_twin(meter_id);
CREATE INDEX idx_meter_twin_status ON meter_digital_twin(status);
CREATE INDEX idx_meter_twin_health_score ON meter_digital_twin(health_score);
CREATE INDEX idx_meter_twin_predicted_rul ON meter_digital_twin(predicted_rul);

CREATE INDEX idx_runtime_meter_id ON meter_runtime_data(meter_id);
CREATE INDEX idx_runtime_timestamp ON meter_runtime_data(timestamp DESC);

CREATE INDEX idx_assessment_meter_id ON meter_health_assessment(meter_id);
CREATE INDEX idx_assessment_time ON meter_health_assessment(assessment_time DESC);
CREATE INDEX idx_assessment_alert_level ON meter_health_assessment(alert_level);

CREATE INDEX idx_maintenance_meter_id ON meter_maintenance_history(meter_id);
CREATE INDEX idx_maintenance_type ON meter_maintenance_history(maintenance_type);
CREATE INDEX idx_maintenance_date ON meter_maintenance_history(scheduled_date);

CREATE INDEX idx_alerts_meter_id ON meter_alerts(meter_id);
CREATE INDEX idx_alerts_status ON meter_alerts(status);
CREATE INDEX idx_alerts_severity ON meter_alerts(severity);
CREATE INDEX idx_alerts_priority ON meter_alerts(priority_score DESC);

-- ============================================
-- 触发器
-- ============================================

CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_meter_twin_updated_at BEFORE UPDATE ON meter_digital_twin
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON users
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- ============================================
-- 初始化系统配置
-- ============================================

INSERT INTO system_config (config_key, config_value, description) VALUES
('error_threshold', '0.02', '误差超标阈值（2%）'),
('rul_warning_days', '180', 'RUL预警天数（6个月）'),
('health_score_warning', '70', '健康度预警阈值'),
('calibration_interval_days', '730', '校准周期（2年）'),
('model_version', '1.0.0', 'RUL预测模型版本')
ON CONFLICT (config_key) DO NOTHING;


