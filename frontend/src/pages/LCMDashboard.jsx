import React, { useEffect, useState } from 'react'
import { Row, Col, Card, Statistic, Progress, Table, Tag, Badge } from 'antd'
import { 
  ThunderboltOutlined, 
  WarningOutlined, 
  CheckCircleOutlined,
  ClockCircleOutlined,
  AlertOutlined
} from '@ant-design/icons'
import axios from '../services/axios'

const LCMDashboard = () => {
  const [stats, setStats] = useState({
    totalMeters: 0,
    activeMeters: 0,
    warningMeters: 0,
    criticalMeters: 0,
    avgHealthScore: 0,
    avgRUL: 0,
    totalAlerts: 0,
    criticalAlerts: 0
  })
  
  const [criticalMeters, setCriticalMeters] = useState([])
  const [loading, setLoading] = useState(false)

  useEffect(() => {
    fetchDashboardData()
  }, [])

  const fetchDashboardData = async () => {
    setLoading(true)
    try {
      const [overviewRes, metersRes] = await Promise.all([
        axios.get('/api/v1/dashboard/overview'),
        axios.get('/api/v1/meters?status=critical&pageSize=5')
      ])
      
      setStats(overviewRes.data)
      setCriticalMeters(metersRes.data.data || [])
    } catch (error) {
      console.error('Failed to fetch dashboard data:', error)
    } finally {
      setLoading(false)
    }
  }

  const columns = [
    {
      title: '电表编号',
      dataIndex: 'meterId',
      key: 'meterId',
    },
    {
      title: '位置',
      dataIndex: 'location',
      key: 'location',
      ellipsis: true,
    },
    {
      title: '健康度',
      dataIndex: 'healthScore',
      key: 'healthScore',
      render: (score) => (
        <Progress 
          percent={score} 
          size="small"
          status={score < 50 ? 'exception' : score < 70 ? 'normal' : 'success'}
          format={percent => `${percent.toFixed(1)}%`}
        />
      ),
    },
    {
      title: '预测RUL',
      dataIndex: 'predictedRul',
      key: 'predictedRul',
      render: (rul) => (
        <Tag color={rul < 90 ? 'red' : rul < 180 ? 'orange' : 'green'}>
          {rul} 天
        </Tag>
      ),
    },
    {
      title: '当前误差',
      dataIndex: 'currentError',
      key: 'currentError',
      render: (error) => (
        <span style={{ color: error > 0.02 ? '#ff4d4f' : '#52c41a' }}>
          {(error * 100).toFixed(3)}%
        </span>
      ),
    },
  ]

  return (
    <div>
      <h2 style={{ marginBottom: 24 }}>智能电表全生命周期管理</h2>
      
      {/* 统计卡片 */}
      <Row gutter={16} style={{ marginBottom: 24 }}>
        <Col span={6}>
          <Card>
            <Statistic
              title="电表总数"
              value={stats.totalMeters}
              prefix={<ThunderboltOutlined />}
              valueStyle={{ color: '#1890ff' }}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="正常运行"
              value={stats.activeMeters}
              prefix={<CheckCircleOutlined />}
              valueStyle={{ color: '#52c41a' }}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="需要关注"
              value={stats.warningMeters}
              prefix={<WarningOutlined />}
              valueStyle={{ color: '#faad14' }}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="严重退化"
              value={stats.criticalMeters}
              prefix={<AlertOutlined />}
              valueStyle={{ color: '#ff4d4f' }}
            />
          </Card>
        </Col>
      </Row>

      {/* 健康度和RUL */}
      <Row gutter={16} style={{ marginBottom: 24 }}>
        <Col span={12}>
          <Card title="平均健康度">
            <div style={{ textAlign: 'center' }}>
              <Progress
                type="circle"
                percent={stats.avgHealthScore}
                format={percent => `${percent.toFixed(1)}%`}
                strokeColor={{
                  '0%': '#ff4d4f',
                  '50%': '#faad14',
                  '100%': '#52c41a',
                }}
                width={200}
              />
              <p style={{ marginTop: 16, fontSize: 16 }}>
                系统整体健康度
              </p>
            </div>
          </Card>
        </Col>
        <Col span={12}>
          <Card title="平均剩余寿命">
            <div style={{ textAlign: 'center' }}>
              <div style={{ fontSize: 48, fontWeight: 'bold', color: '#1890ff' }}>
                {Math.round(stats.avgRUL)}
              </div>
              <div style={{ fontSize: 24, color: '#666', marginTop: 8 }}>
                天
              </div>
              <p style={{ marginTop: 16, fontSize: 16 }}>
                <ClockCircleOutlined /> 预测平均剩余使用寿命
              </p>
            </div>
          </Card>
        </Col>
      </Row>

      {/* 告警统计 */}
      <Row gutter={16} style={{ marginBottom: 24 }}>
        <Col span={24}>
          <Card title="告警统计">
            <Row gutter={16}>
              <Col span={12}>
                <Statistic
                  title="待处理告警"
                  value={stats.totalAlerts}
                  prefix={<Badge status="processing" />}
                />
              </Col>
              <Col span={12}>
                <Statistic
                  title="严重告警"
                  value={stats.criticalAlerts}
                  prefix={<Badge status="error" />}
                  valueStyle={{ color: '#ff4d4f' }}
                />
              </Col>
            </Row>
          </Card>
        </Col>
      </Row>

      {/* 严重退化电表列表 */}
      <Card title="严重退化电表（优先处理）" extra={<a href="/meters?status=critical">查看全部</a>}>
        <Table
          columns={columns}
          dataSource={criticalMeters}
          loading={loading}
          rowKey="id"
          pagination={false}
        />
      </Card>
    </div>
  )
}

export default LCMDashboard


