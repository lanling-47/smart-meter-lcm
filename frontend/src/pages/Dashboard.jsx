import React, { useEffect, useState } from 'react'
import { Row, Col, Card, Statistic } from 'antd'
import { ThunderboltOutlined, ToolOutlined, BellOutlined, CheckCircleOutlined } from '@ant-design/icons'
import axios from '../services/axios'

const Dashboard = () => {
  const [stats, setStats] = useState({
    total_meters: 0,
    active_meters: 0,
    maintenance_due: 0,
    critical_alerts: 0
  })

  useEffect(() => {
    fetchStats()
  }, [])

  const fetchStats = async () => {
    try {
      const response = await axios.get('/api/v1/dashboard/stats')
      setStats(response.data)
    } catch (error) {
      console.error('Failed to fetch stats:', error)
    }
  }

  return (
    <div>
      <Row gutter={16} style={{ marginBottom: 24 }}>
        <Col span={6}>
          <Card>
            <Statistic
              title="电表总数"
              value={stats.total_meters}
              prefix={<ThunderboltOutlined />}
              valueStyle={{ color: '#3f8600' }}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="在线电表"
              value={stats.active_meters}
              prefix={<CheckCircleOutlined />}
              valueStyle={{ color: '#1890ff' }}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="待维护"
              value={stats.maintenance_due}
              prefix={<ToolOutlined />}
              valueStyle={{ color: '#faad14' }}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="严重告警"
              value={stats.critical_alerts}
              prefix={<BellOutlined />}
              valueStyle={{ color: '#cf1322' }}
            />
          </Card>
        </Col>
      </Row>

      <Row gutter={16}>
        <Col span={24}>
          <Card title="系统概览">
            <p>欢迎使用智能电表全生命周期管理系统</p>
            <p>图表功能开发中...</p>
          </Card>
        </Col>
      </Row>
    </div>
  )
}

export default Dashboard
