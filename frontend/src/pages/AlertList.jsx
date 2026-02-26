import React, { useEffect, useState } from 'react'
import { Table, Tag, Button, Space, Card, Badge, Statistic, Row, Col } from 'antd'
import { WarningOutlined, CheckCircleOutlined, ClockCircleOutlined } from '@ant-design/icons'
import axios from '../services/axios'

const AlertList = () => {
  const [alerts, setAlerts] = useState([])
  const [loading, setLoading] = useState(false)
  const [stats, setStats] = useState({
    total: 0,
    critical: 0,
    high: 0,
    medium: 0
  })

  useEffect(() => {
    fetchAlerts()
  }, [])

  const fetchAlerts = async () => {
    setLoading(true)
    try {
      const response = await axios.get('/api/v1/alerts')
      setAlerts(response.data.data || [])
      
      // 计算统计
      const data = response.data.data || []
      setStats({
        total: data.length,
        critical: data.filter(a => a.severity === 'critical').length,
        high: data.filter(a => a.severity === 'high').length,
        medium: data.filter(a => a.severity === 'medium').length
      })
    } catch (error) {
      console.error('Failed to fetch alerts:', error)
    } finally {
      setLoading(false)
    }
  }

  const getSeverityColor = (severity) => {
    const colors = {
      critical: 'red',
      high: 'orange',
      medium: 'gold',
      low: 'blue'
    }
    return colors[severity] || 'default'
  }

  const getSeverityText = (severity) => {
    const texts = {
      critical: '严重',
      high: '高',
      medium: '中',
      low: '低'
    }
    return texts[severity] || severity
  }

  const getStatusColor = (status) => {
    const colors = {
      open: 'red',
      acknowledged: 'orange',
      in_progress: 'blue',
      resolved: 'green',
      closed: 'default'
    }
    return colors[status] || 'default'
  }

  const getStatusText = (status) => {
    const texts = {
      open: '待处理',
      acknowledged: '已确认',
      in_progress: '处理中',
      resolved: '已解决',
      closed: '已关闭'
    }
    return texts[status] || status
  }

  const columns = [
    {
      title: '告警类型',
      dataIndex: 'alertType',
      key: 'alertType',
      width: 150,
      render: (type) => {
        const types = {
          rul_warning: 'RUL预警',
          error_exceed: '误差超标',
          degradation_rapid: '快速退化',
          environment_abnormal: '环境异常'
        }
        return types[type] || type
      }
    },
    {
      title: '严重程度',
      dataIndex: 'severity',
      key: 'severity',
      width: 100,
      render: (severity) => (
        <Tag color={getSeverityColor(severity)} icon={<WarningOutlined />}>
          {getSeverityText(severity)}
        </Tag>
      )
    },
    {
      title: '电表编号',
      dataIndex: 'meterId',
      key: 'meterId',
      width: 150,
    },
    {
      title: '告警标题',
      dataIndex: 'title',
      key: 'title',
      ellipsis: true,
    },
    {
      title: '预测RUL',
      dataIndex: 'predictedRul',
      key: 'predictedRul',
      width: 100,
      render: (rul) => rul ? `${rul}天` : '-'
    },
    {
      title: '优先级',
      dataIndex: 'priorityScore',
      key: 'priorityScore',
      width: 100,
      sorter: (a, b) => b.priorityScore - a.priorityScore,
      render: (score) => (
        <span style={{ 
          fontWeight: 'bold',
          color: score > 80 ? '#ff4d4f' : score > 60 ? '#faad14' : '#52c41a'
        }}>
          {score}
        </span>
      )
    },
    {
      title: '建议操作',
      dataIndex: 'recommendedAction',
      key: 'recommendedAction',
      width: 120,
      render: (action) => {
        const actions = {
          urgent_replacement: '紧急更换',
          schedule_maintenance: '计划维护',
          monitor: '加强监控'
        }
        return actions[action] || action
      }
    },
    {
      title: '状态',
      dataIndex: 'status',
      key: 'status',
      width: 100,
      render: (status) => (
        <Tag color={getStatusColor(status)}>
          {getStatusText(status)}
        </Tag>
      )
    },
    {
      title: '操作',
      key: 'action',
      fixed: 'right',
      width: 150,
      render: (_, record) => (
        <Space size="small">
          {record.status === 'open' && (
            <Button type="link" size="small">
              确认
            </Button>
          )}
          <Button type="link" size="small">
            详情
          </Button>
        </Space>
      )
    }
  ]

  return (
    <div>
      <h2 style={{ marginBottom: 24 }}>RUL预警管理</h2>

      {/* 统计卡片 */}
      <Row gutter={16} style={{ marginBottom: 24 }}>
        <Col span={6}>
          <Card>
            <Statistic
              title="待处理告警"
              value={stats.total}
              prefix={<Badge status="processing" />}
              valueStyle={{ color: '#1890ff' }}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="严重告警"
              value={stats.critical}
              prefix={<WarningOutlined />}
              valueStyle={{ color: '#ff4d4f' }}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="高优先级"
              value={stats.high}
              prefix={<ClockCircleOutlined />}
              valueStyle={{ color: '#faad14' }}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="中优先级"
              value={stats.medium}
              prefix={<CheckCircleOutlined />}
              valueStyle={{ color: '#52c41a' }}
            />
          </Card>
        </Col>
      </Row>

      {/* 告警列表 */}
      <Card>
        <Table
          columns={columns}
          dataSource={alerts}
          loading={loading}
          rowKey="id"
          pagination={{
            pageSize: 20,
            showTotal: (total) => `共 ${total} 条告警`
          }}
          scroll={{ x: 1200 }}
        />
      </Card>
    </div>
  )
}

export default AlertList
