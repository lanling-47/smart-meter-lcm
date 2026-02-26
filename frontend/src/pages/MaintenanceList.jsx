import React, { useEffect, useState } from 'react'
import { Table, Tag, Button, Space, Card, Progress } from 'antd'
import { CheckCircleOutlined, ClockCircleOutlined, ToolOutlined } from '@ant-design/icons'
import axios from '../services/axios'

const MaintenanceList = () => {
  const [records, setRecords] = useState([])
  const [loading, setLoading] = useState(false)

  useEffect(() => {
    fetchMaintenanceRecords()
  }, [])

  const fetchMaintenanceRecords = async () => {
    setLoading(true)
    try {
      const response = await axios.get('/api/v1/maintenance')
      setRecords(response.data.data || [])
    } catch (error) {
      console.error('Failed to fetch maintenance records:', error)
    } finally {
      setLoading(false)
    }
  }

  const getTypeColor = (type) => {
    const colors = {
      routine: 'blue',
      calibration: 'green',
      repair: 'orange',
      replacement: 'red',
      retirement: 'default'
    }
    return colors[type] || 'default'
  }

  const getTypeText = (type) => {
    const texts = {
      routine: '例行维护',
      calibration: '校准',
      repair: '维修',
      replacement: '更换',
      retirement: '退役'
    }
    return texts[type] || type
  }

  const columns = [
    {
      title: '电表编号',
      dataIndex: 'meterId',
      key: 'meterId',
      width: 150,
    },
    {
      title: '维护类型',
      dataIndex: 'maintenanceType',
      key: 'maintenanceType',
      width: 120,
      render: (type) => (
        <Tag color={getTypeColor(type)} icon={<ToolOutlined />}>
          {getTypeText(type)}
        </Tag>
      )
    },
    {
      title: '计划日期',
      dataIndex: 'scheduledDate',
      key: 'scheduledDate',
      width: 120,
    },
    {
      title: '完成日期',
      dataIndex: 'completedDate',
      key: 'completedDate',
      width: 120,
      render: (date) => date || '-'
    },
    {
      title: '校准前误差',
      dataIndex: 'preCalibrationError',
      key: 'preCalibrationError',
      width: 120,
      render: (error) => error ? `${(error * 100).toFixed(3)}%` : '-'
    },
    {
      title: '校准后误差',
      dataIndex: 'postCalibrationError',
      key: 'postCalibrationError',
      width: 120,
      render: (error) => error ? `${(error * 100).toFixed(3)}%` : '-'
    },
    {
      title: '校准结果',
      dataIndex: 'calibrationResult',
      key: 'calibrationResult',
      width: 100,
      render: (result) => {
        if (!result) return '-'
        return (
          <Tag color={result === 'pass' ? 'green' : 'red'} 
               icon={result === 'pass' ? <CheckCircleOutlined /> : <ClockCircleOutlined />}>
            {result === 'pass' ? '通过' : '失败'}
          </Tag>
        )
      }
    },
    {
      title: '决策依据',
      dataIndex: 'decisionBasis',
      key: 'decisionBasis',
      width: 120,
      render: (basis) => {
        const bases = {
          scheduled: '定期维护',
          rul_prediction: 'RUL预测',
          failure: '故障'
        }
        return bases[basis] || basis
      }
    },
    {
      title: '预测准确度',
      dataIndex: 'predictionAccuracy',
      key: 'predictionAccuracy',
      width: 150,
      render: (accuracy) => {
        if (!accuracy) return '-'
        return (
          <Progress 
            percent={accuracy} 
            size="small"
            status={accuracy > 90 ? 'success' : accuracy > 70 ? 'normal' : 'exception'}
          />
        )
      }
    },
    {
      title: '成本',
      dataIndex: 'cost',
      key: 'cost',
      width: 100,
      render: (cost) => cost ? `¥${cost.toFixed(2)}` : '-'
    },
    {
      title: '操作',
      key: 'action',
      fixed: 'right',
      width: 100,
      render: (_, record) => (
        <Space size="small">
          <Button type="link" size="small">
            详情
          </Button>
        </Space>
      )
    }
  ]

  return (
    <div>
      <h2 style={{ marginBottom: 24 }}>维护决策支持</h2>

      <Card>
        <Table
          columns={columns}
          dataSource={records}
          loading={loading}
          rowKey="id"
          pagination={{
            pageSize: 20,
            showTotal: (total) => `共 ${total} 条维护记录`
          }}
          scroll={{ x: 1500 }}
        />
      </Card>
    </div>
  )
}

export default MaintenanceList
