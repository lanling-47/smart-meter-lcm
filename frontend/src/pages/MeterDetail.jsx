import React, { useEffect, useState } from 'react'
import { useParams, useNavigate } from 'react-router-dom'
import { Card, Descriptions, Row, Col, Statistic, Progress, Tag, Button, Space, Tabs, Table, Timeline, message } from 'antd'
import { ArrowLeftOutlined, EditOutlined, DeleteOutlined, WarningOutlined, CheckCircleOutlined } from '@ant-design/icons'
import axios from '../services/axios'

const MeterDetail = () => {
  const { id } = useParams()
  const navigate = useNavigate()
  const [meter, setMeter] = useState(null)
  const [loading, setLoading] = useState(true)
  const [runtimeData, setRuntimeData] = useState([])
  const [healthHistory, setHealthHistory] = useState([])
  const [maintenanceRecords, setMaintenanceRecords] = useState([])

  useEffect(() => {
    fetchMeterDetail()
    fetchRuntimeData()
    fetchHealthHistory()
    fetchMaintenanceRecords()
  }, [id])

  const fetchMeterDetail = async () => {
    try {
      const response = await axios.get(`/api/v1/meters/${id}`)
      setMeter(response.data.data)
    } catch (error) {
      message.error('获取电表详情失败')
      console.error('Failed to fetch meter detail:', error)
    } finally {
      setLoading(false)
    }
  }

  const fetchRuntimeData = async () => {
    try {
      const response = await axios.get(`/api/v1/meters/${id}/runtime`)
      setRuntimeData(response.data.data || [])
    } catch (error) {
      console.error('Failed to fetch runtime data:', error)
    }
  }

  const fetchHealthHistory = async () => {
    try {
      const response = await axios.get(`/api/v1/meters/${id}/health`)
      setHealthHistory(response.data.data || [])
    } catch (error) {
      console.error('Failed to fetch health history:', error)
    }
  }

  const fetchMaintenanceRecords = async () => {
    try {
      const response = await axios.get(`/api/v1/maintenance?meterId=${id}`)
      setMaintenanceRecords(response.data.data || [])
    } catch (error) {
      console.error('Failed to fetch maintenance records:', error)
    }
  }

  const handleDelete = async () => {
    if (window.confirm('确定要删除这个电表吗？此操作不可恢复！')) {
      try {
        await axios.delete(`/api/v1/meters/${id}`)
        message.success('删除成功')
        navigate('/meters')
      } catch (error) {
        message.error('删除失败')
        console.error('Failed to delete meter:', error)
      }
    }
  }

  const getStatusColor = (status) => {
    const colors = {
      active: 'green',
      warning: 'orange',
      critical: 'red',
      retired: 'gray'
    }
    return colors[status] || 'default'
  }

  const getStatusText = (status) => {
    const texts = {
      active: '正常运行',
      warning: '需要关注',
      critical: '严重退化',
      retired: '已退役'
    }
    return texts[status] || status
  }

  const runtimeColumns = [
    {
      title: '记录时间',
      dataIndex: 'recordedAt',
      key: 'recordedAt',
    },
    {
      title: '电压 (V)',
      dataIndex: 'voltage',
      key: 'voltage',
      render: (val) => val?.toFixed(2)
    },
    {
      title: '电流 (A)',
      dataIndex: 'current',
      key: 'current',
      render: (val) => val?.toFixed(2)
    },
    {
      title: '功率 (W)',
      dataIndex: 'power',
      key: 'power',
      render: (val) => val?.toFixed(2)
    },
    {
      title: '温度 (°C)',
      dataIndex: 'temperature',
      key: 'temperature',
      render: (val) => val?.toFixed(1)
    },
    {
      title: '误差率 (%)',
      dataIndex: 'errorRate',
      key: 'errorRate',
      render: (val) => {
        const isHigh = val > 2
        return (
          <span style={{ color: isHigh ? '#ff4d4f' : '#52c41a' }}>
            {val?.toFixed(3)}%
            {isHigh && <WarningOutlined style={{ marginLeft: 4 }} />}
          </span>
        )
      }
    },
  ]

  const healthColumns = [
    {
      title: '评估时间',
      dataIndex: 'assessmentDate',
      key: 'assessmentDate',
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
      )
    },
    {
      title: '预测RUL (天)',
      dataIndex: 'predictedRul',
      key: 'predictedRul',
    },
    {
      title: '置信度',
      dataIndex: 'confidence',
      key: 'confidence',
      render: (val) => `${(val * 100).toFixed(1)}%`
    },
  ]

  if (loading) {
    return <Card loading={loading} />
  }

  if (!meter) {
    return (
      <Card>
        <div style={{ textAlign: 'center', padding: '40px 0' }}>
          <WarningOutlined style={{ fontSize: 48, color: '#faad14' }} />
          <p style={{ marginTop: 16, fontSize: 16 }}>未找到电表信息</p>
          <Button type="primary" onClick={() => navigate('/meters')}>
            返回列表
          </Button>
        </div>
      </Card>
    )
  }

  return (
    <div>
      <Card style={{ marginBottom: 16 }}>
        <Space>
          <Button icon={<ArrowLeftOutlined />} onClick={() => navigate('/meters')}>
            返回
          </Button>
          <Button icon={<EditOutlined />} type="primary" onClick={() => navigate(`/meters/${id}/edit`)}>
            编辑
          </Button>
          <Button icon={<DeleteOutlined />} danger onClick={handleDelete}>
            删除
          </Button>
        </Space>
      </Card>

      <Row gutter={16} style={{ marginBottom: 16 }}>
        <Col span={6}>
          <Card>
            <Statistic
              title="健康度"
              value={meter.healthScore}
              precision={1}
              suffix="%"
              valueStyle={{ 
                color: meter.healthScore < 50 ? '#cf1322' : meter.healthScore < 70 ? '#faad14' : '#3f8600' 
              }}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="预测RUL"
              value={meter.predictedRul}
              suffix="天"
              valueStyle={{ 
                color: meter.predictedRul < 90 ? '#cf1322' : meter.predictedRul < 180 ? '#faad14' : '#3f8600' 
              }}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="当前误差"
              value={meter.currentError * 100}
              precision={3}
              suffix="%"
              valueStyle={{ 
                color: meter.currentError > 0.02 ? '#cf1322' : '#3f8600' 
              }}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="运行天数"
              value={meter.operatingDays || 0}
              suffix="天"
            />
          </Card>
        </Col>
      </Row>

      <Card style={{ marginBottom: 16 }}>
        <Descriptions title="基本信息" bordered column={2}>
          <Descriptions.Item label="电表编号">{meter.meterId}</Descriptions.Item>
          <Descriptions.Item label="状态">
            <Tag color={getStatusColor(meter.status)}>
              {getStatusText(meter.status)}
            </Tag>
          </Descriptions.Item>
          <Descriptions.Item label="制造商">{meter.manufacturer}</Descriptions.Item>
          <Descriptions.Item label="型号">{meter.model}</Descriptions.Item>
          <Descriptions.Item label="安装位置" span={2}>{meter.location}</Descriptions.Item>
          <Descriptions.Item label="安装日期">{meter.installationDate}</Descriptions.Item>
          <Descriptions.Item label="预计失效日期">{meter.predictedFailureDate}</Descriptions.Item>
          <Descriptions.Item label="额定电压">{meter.ratedVoltage} V</Descriptions.Item>
          <Descriptions.Item label="额定电流">{meter.ratedCurrent} A</Descriptions.Item>
          <Descriptions.Item label="精度等级">{meter.accuracyClass}</Descriptions.Item>
          <Descriptions.Item label="通信协议">{meter.communicationProtocol}</Descriptions.Item>
        </Descriptions>
      </Card>

      <Card>
        <Tabs
          items={[
            {
              key: 'runtime',
              label: '运行数据',
              children: (
                <Table
                  columns={runtimeColumns}
                  dataSource={runtimeData}
                  rowKey="id"
                  pagination={{ pageSize: 10 }}
                />
              )
            },
            {
              key: 'health',
              label: '健康度历史',
              children: (
                <Table
                  columns={healthColumns}
                  dataSource={healthHistory}
                  rowKey="id"
                  pagination={{ pageSize: 10 }}
                />
              )
            },
            {
              key: 'maintenance',
              label: '维护记录',
              children: (
                <Timeline
                  items={maintenanceRecords.map(record => ({
                    color: record.status === 'completed' ? 'green' : 'blue',
                    children: (
                      <div>
                        <p><strong>{record.maintenanceType}</strong> - {record.scheduledDate}</p>
                        <p>{record.description}</p>
                        {record.result && <p style={{ color: '#52c41a' }}>结果: {record.result}</p>}
                      </div>
                    )
                  }))}
                />
              )
            }
          ]}
        />
      </Card>
    </div>
  )
}

export default MeterDetail

